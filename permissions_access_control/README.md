# Permissions and Access Control - TechNova Solutions

## Responsibilities Covered
- Setting permissions using `chmod` (numeric like `750`, `640`, `600`, `000` and symbolic like `o+r`).
- Changing file/directory owner and group using `chown`.
- Changing group ownership using `chgrp`.
- Applying department-level access rules and preventing unauthorized access.
- Testing access behavior and documenting results.

## Key Commands Used
- `chgrp finance_grp /tmp/technova_test/finance/salaries.txt`: Assigns the file to the finance group.
- `chown ali_fin:finance_grp /tmp/technova_test/finance/salaries.txt`: Sets `ali_fin` as owner and `finance_grp` as group.
- `chmod 750 /tmp/technova_test/finance`: Owner full access (`7`), group read/execute (`5`), others no access (`0`).
- `chmod 640 /tmp/technova_test/finance/salaries.txt`: Owner read/write (`6`), group read (`4`), others no access (`0`).
- `ls -ld` / `ls -l`: Verifies owners, groups, and permission bits.
- `cat`: Tests read access and confirms `Permission denied` for unauthorized users.
