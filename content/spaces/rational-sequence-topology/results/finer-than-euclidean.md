---
name: Finer than the Euclidean topology
status: lean
lean: TopologyByExample.RationalSequence.continuous_toReal
order: 1
---
## Statement

Every set that is open in the Euclidean topology of $\mathbb{R}$ is open in the
rational sequence topology. Equivalently, the identity map from the rational
sequence topology to the Euclidean line is continuous.

## Proof

Let $U$ be open in the Euclidean topology and let $x \in U$ be irrational. Since
$s_x(k) \to x$ in the Euclidean topology, all but finitely many terms $s_x(k)$
lie in $U$. So $U$ is open in the rational sequence topology. $\blacksquare$
