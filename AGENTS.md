# Architecture rules

- Blog subscriber inserts go through the validated subscription server function, with direct anonymous and authenticated database inserts disabled, so visitors cannot bypass validation or choose internal subscription fields.