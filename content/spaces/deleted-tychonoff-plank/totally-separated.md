---
value: true
status: lean
lean: TopologyByExample.DeletedTychonoffPlank.totallySeparatedSpace
---
Both factors of $T$ carry the order topology of a well-order: $[0, \omega]$ by definition, and
$[0, \omega_1]$ because [it is the ordinal space $\omega_1 + 1$](../omega-one-plus-one/results/ordinal-space.md).
So each factor is totally separated, by the theorem that
[a well-ordered set with its order topology is totally separated](../../theorems/well-order-totally-separated.md).

Let $p \ne q$ be points of $D$. They differ in one of their coordinates: let $Y$ be the factor of
that coordinate and $\pi : D \to Y$ the projection, so that $\pi(p) \ne \pi(q)$. As $Y$ is totally
separated, there is a clopen set $U \subseteq Y$ with $\pi(p) \in U$ and $\pi(q) \notin U$. Since
$\pi$ is continuous, $\pi^{-1}(U)$ is clopen in $D$; it contains $p$ and not $q$. So $D$ is
totally separated. $\blacksquare$
