---
name: 'A Lindelöf group containing the ordinal-tail group'
order: 8
status: lean
lean: TopologyByExample.OrdinalTail.ambient_profile
---
## Statement

Adjoin the generator $u=\{\infty\}$ to the generators of $G$
and give the resulting group $E$ the same countable tests.
Then $E$ is Lindelöf and contains $G$ as a subgroup of index
two with its original topology. If $\operatorname{cf} I\le\aleph_0$
then $G$ is clopen in $E$. Otherwise $G$ is dense in $E$.

## Proof

For the generators, any basic neighbourhood of $u$ misses
only tails starting at or below a tested ordinary coordinate.
Those tails are covered by countably many Lindelöf families
of generators from the [level argument](levels.md). Thus the
enlarged set of generators is Lindelöf and the same finite power
argument gives Lindelöfness of its span.

The tests restrict to the original tests on $G$. Every element
of $E$ belongs to $G$ or to $u+G$, and $u$ itself fails the
[eventual constancy condition](levels.md) for membership in $G$.

If $\operatorname{cf} I\le\aleph_0$, both cosets are
[Lindelöf](covers.md) and hence
[closed in the Hausdorff P-space](../../../theorems/p-space-lindelof-subsets-closed.md)
$E$. Otherwise, on any countable test, $u$ agrees with a tail
starting strictly above all tested ordinary coordinates. Adding
any fixed element of $G$ preserves this agreement, giving density. $\blacksquare$
