package com.example.pgmanagement.repository;

import com.example.pgmanagement.entity.PgDetails;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface PgRepository extends JpaRepository<PgDetails, Long> {

    List<PgDetails> findByLocationContainingIgnoreCase(String location);

    List<PgDetails> findBySharingTypeContainingIgnoreCase(String sharingType);

    List<PgDetails> findByPriceLessThanEqual(Double price);

    List<PgDetails> findByLocationContainingIgnoreCaseAndSharingTypeContainingIgnoreCase(
            String location, String sharingType);
}
