---
value: false
status: lean
lean: TopologyByExample.OpenLongRay.not_metacompactSpace
---
Fix any point $a \in M$ and consider the closed ray $C = \{x \in M : x \ge a\}$.
The subspace $C$ is [countably compact](results/rays-countably-compact.md), yet
carries the order topology and has no greatest element, so it is
[not compact](../../theorems/no-greatest-element-not-compact.md). If $M$ were
metacompact, its closed subspace $C$ would also be metacompact: any open cover
of $C$ extends to an open cover of $M$ by adjoining $M \setminus C$, and a
point-finite open refinement in $M$ restricts to one in $C$. Since
[metacompact countably compact spaces are compact](../../theorems/metacompact-countably-compact-implies-compact.md),
$C$ would be compact, a contradiction. $\blacksquare$
