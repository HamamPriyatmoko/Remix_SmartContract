// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract InfoBlockchain {
    // Payable itu bisa membuat, 

    address public pengirim;
    address public asalTransaksi;
    uint public waktu;
    uint public nomorBlok;
    uint public sisaGas;
    uint public chainID;
    uint public nilaiEther;


    struct Manager {
        string nama;
        string tanggungJawab;
        string alamat_kota;
        string alamat_prov;
        string alamat_kecamatan;
        int alamat_kodepos;
        string noHp;
        bool isActive; 
    }

    mapping(bytes32 => Manager) private managers;
    mapping(bytes32 => bool) private managersAda;

    mapping(int => string) private mahasiswa;
    mapping(int => bool) private mahasiswaAda;

    function ambilInfo() public payable {
        pengirim = msg.sender;     // alamat pengirim
        asalTransaksi = tx.origin; // pengirim asli
        waktu = block.timestamp;   // waktu blok
        nomorBlok = block.number;  // nomor blok
        sisaGas = gasleft();       // sisa gas transaksi
        chainID = block.chainid;   // id jaringan
        nilaiEther = msg.value;    // nilai ether dikirim
    }

    function getInfo() public view returns (address, address, uint, uint, uint, uint, uint){
        return (pengirim, asalTransaksi, waktu, nomorBlok, sisaGas, chainID, nilaiEther); 
    }

    // function addMahasiswa(int _NIS, string memory _name) public payable returns (string memory) {
    //     bool exist = mahasiswaAda[_NIS];
    //     if(exist){
    //         revert("Data sudah ada"); 
    //     } else {
    //         mahasiswa[_NIS] = _name;
    //         mahasiswaAda[_NIS] = true;
    //         return  "Data berhasil ditambahkan";
    //     }
    // }

    function addMahasiswa(int _NIS, string memory _name) public payable returns (string memory) {
        bool exist = mahasiswaAda[_NIS];
        require(exist == false, "Data sudah ada");

        mahasiswa[_NIS] = _name;
        mahasiswaAda[_NIS] = true;
        return "Data berhasil ditambahkan";
        
    }

    function addManager(
    string memory nama,
    string memory tanggungJawab,
    string memory alamat_kota,
    string memory alamat_prov,
    string memory alamat_kecamatan,
    int alamat_kodepos,
    string memory noHp,
    bool isActive) public payable returns (bytes32) {
        Manager memory _Manager = Manager(nama, tanggungJawab, alamat_kota, alamat_prov, alamat_kecamatan, alamat_kodepos, noHp, isActive);
        bytes32 codeManager = keccak256(abi.encodePacked(nama));
        bool exist = managersAda[codeManager];
        require(
            exist == false, "Data sudah ada"
        );

        managers[codeManager] = _Manager;
        managersAda[codeManager] = true;

        // _codeManager = codeManager;

        return codeManager;
    }

    function getManager(bytes32 codeManager) public view returns (Manager memory){
        return managers[codeManager];
    } 

    function getMahasiswa(int _NIS) public view returns (string memory) {
        return  mahasiswa[_NIS];
    }

}
