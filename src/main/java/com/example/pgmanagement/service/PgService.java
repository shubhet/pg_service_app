package com.example.pgmanagement.service;

import com.example.pgmanagement.entity.PgDetails;
import com.example.pgmanagement.repository.PgRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class PgService {

    private final PgRepository pgRepository;

    public PgDetails save(PgDetails pgDetails) {
        return pgRepository.save(pgDetails);
    }

    public List<PgDetails> getAll() {
        return pgRepository.findAll();
    }

    public PgDetails getById(Long id) {
        return pgRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("PG not found"));
    }

    public List<PgDetails> filter(String location, String sharingType, Double price) {

        if (location != null && sharingType != null) {
            return pgRepository.findByLocationContainingIgnoreCaseAndSharingTypeContainingIgnoreCase(
                    location, sharingType);
        }

        if (location != null) {
            return pgRepository.findByLocationContainingIgnoreCase(location);
        }

        if (sharingType != null) {
            return pgRepository.findBySharingTypeContainingIgnoreCase(sharingType);
        }

        if (price != null) {
            return pgRepository.findByPriceLessThanEqual(price);
        }

        return pgRepository.findAll();
    }

    public void delete(Long id) {
        pgRepository.deleteById(id);
    }
}
