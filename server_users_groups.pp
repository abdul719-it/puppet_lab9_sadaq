# Manage Groups
group { 'group01':
  ensure => present,
}

group { 'group02':
  ensure => present,
}

# USER 04
user { 'user04':
  ensure      => present,
  shell       => '/bin/bash',
  password    => '$6$xyz$IMkQpAX7xqOZVF8uAFx0JdNzDQF9KW0c1mtlxr5CVTDREbAHgAcY5YQ00XwgDQV3ivSBi1m6PygsCf67NM4hf1',
  groups      => ['group01'],
  managehome  => true,
}

# USER 05
user { 'user05':
  ensure      => present,
  shell       => '/bin/bash',
  password    => '$6$xyz$9FYuW0RWjThmqTcggAh8/tWJvQrDnq53nTonBfjLb1CL0bbZZgOt1WU5bivRby.ylkjqfi8v3b8liRMv39DZx1',
  groups      => ['group02'],
  managehome  => true,
}

# USER 06
user { 'user06':
  ensure      => present,
  shell       => '/bin/bash',
  password    => '$6$xyz$ziMpZSRnBUKewqL1dwjUZvzBB4NDP3MeM34g44Abxih0/tWbXyJHUgrSBQruc.dsFADKRjI4YTuQ1d/F/8ApP1',
  groups      => ['group01','group02'],
  managehome  => true,
}

# USER 07
user { 'user07':
  ensure      => present,
  shell       => '/bin/bash',
  password    => '$6$xyz$4OJkfR/cNrqvSOJV5zgjcmTLOYVtm7Pv5CuM3PoJlAqT3YOeFGY3an71JiSZM1upPcYLeoEPAzYeQa3QO/Ry80',
  groups      => [],
  managehome  => true,
}
