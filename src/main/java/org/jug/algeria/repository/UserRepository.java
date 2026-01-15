package org.jug.algeria.repository;

import org.jug.algeria.domain.AppUser;
import org.springframework.data.repository.CrudRepository;
import org.springframework.data.rest.core.annotation.RepositoryRestResource; // <-- Add this import

// Add the annotation here
@RepositoryRestResource(collectionResourceRel = "users", path = "users")
public interface UserRepository extends CrudRepository<AppUser, Long> {
}
