---
name: Comparison with the power set of the continuum
status: lean
lean: TopologyByExample.RudinDowker.cardinal_le_two_power_continuum_iff
---
## Statement

Rudin’s space has cardinality at most $2^{\mathfrak c}$ if and only if $\aleph_\omega\leq2^{\mathfrak c}$.

## Proof

The [cardinality formula](cardinality.md) gives $\aleph_\omega\leq|X|$. In the other direction, $\aleph_\omega\leq2^{\mathfrak c}$ implies
$$
|X|=\aleph_\omega^{\aleph_0}\leq(2^{\mathfrak c})^{\aleph_0}
=2^{\mathfrak c\cdot\aleph_0}=2^{\mathfrak c}.
$$
$\blacksquare$
