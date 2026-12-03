---
value: false
status: lean
lean: TopologyByExample.OpenLongRay.not_fullyT4Space
---
Consider the closed ray $C = \{x \in M : x \ge r_0\}$, where $r_0 = (0, 1/2)$.
The subspace $C$ is [countably compact](results/rays-countably-compact.md), yet
it carries the order topology and has no greatest element, so it is
[not compact](../../theorems/no-greatest-element-not-compact.md). If $M$ were
fully T₄, its closed subspace $C$ would also be fully T₄ by
[inheritance by closed subspaces](../../theorems/closed-subspace-fully-t4.md).
However, [countably compact fully T₄ spaces are compact](../../theorems/countably-compact-fully-t4-implies-compact.md),
a contradiction. $\blacksquare$
