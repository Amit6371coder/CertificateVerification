// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CertificateVerification {

    struct Certificate {
        string name;
        string course;
        uint256 timestamp;
    }

    mapping(bytes32 => Certificate) public certificates;

    function storeCertificate(
        bytes32 hash,
        string memory name,
        string memory course
    ) public {

        require(bytes(certificates[hash].name).length == 0, "Certificate already exists");

        certificates[hash] = Certificate(name, course, block.timestamp);
    }

    function verifyCertificate(bytes32 hash)
        public
        view
        returns (string memory, string memory, uint256)
    {
        Certificate memory cert = certificates[hash];

        require(bytes(cert.name).length != 0, "Certificate not found");

        return (cert.name, cert.course, cert.timestamp);
    }
}