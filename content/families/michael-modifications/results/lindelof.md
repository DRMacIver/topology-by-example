---
name: A criterion for Lindelöfness
order: 3
status: lean
lean: TopologyByExample.MichaelModification.lindelof_criterion
---
## Statement

The modification $M(D,L)$ is [Lindelöf](../../../properties/lindelof.md)
if and only if $D$ is Lindelöf in its original topology and $L$ is
concentrated on $D$.

## Proof

*Lindelöfness of $D$ and concentration suffice.* From any open
cover of $M(D,L)$ select countably many sets covering $D$. Their
union is an open neighbourhood of $D$, and its complement is
[countable](concentration.md). For each remaining point add a
member of the cover containing it.

*Lindelöfness of the modification gives both conditions.* The
[closed subspace](retained.md) $D$ is Lindelöf. Every open
neighbourhood of $D$ has closed discrete complement, which is
Lindelöf and therefore countable by its cover by singletons.
This is [concentration](concentration.md). $\blacksquare$
