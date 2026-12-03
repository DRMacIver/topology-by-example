---
name: Comparison with the power set of the continuum
status: lean
lean: TopologyByExample.RudinDowker.cardinal_le_two_power_continuum_iff
---
## Statement

Rudin’s Dowker space $X$ has cardinality at most $2^{\mathfrak{c}}$ if and only if $\aleph_\omega \le 2^{\mathfrak{c}}$.

## Proof

By the [cardinality formula](cardinality.md), $|X| = \aleph_\omega^{\aleph_0}$.

*If $\aleph_\omega \le 2^{\mathfrak{c}}$.* Then
$$
|X| = \aleph_\omega^{\aleph_0} \le (2^{\mathfrak{c}})^{\aleph_0} = 2^{\mathfrak{c} \cdot \aleph_0} = 2^{\mathfrak{c}}.
$$

*If $|X| \le 2^{\mathfrak{c}}$.* Since $\aleph_\omega \le \aleph_\omega^{\aleph_0} = |X|$, we obtain $\aleph_\omega \le 2^{\mathfrak{c}}$. $\blacksquare$
