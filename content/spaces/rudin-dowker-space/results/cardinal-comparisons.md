---
name: Comparisons with the continuum
status: lean
lean: TopologyByExample.RudinDowker.cardinal_eq_continuum_iff
---
## Statement

Rudin’s Dowker space $X$ has cardinality $\mathfrak{c}$ if and only if $\aleph_\omega \le \mathfrak{c}$.

## Proof

By the [cardinality formula](cardinality.md), $|X| = \aleph_\omega^{\aleph_0}$, which is at least both $\aleph_\omega$ and $2^{\aleph_0} = \mathfrak{c}$.

*If $\aleph_\omega \le \mathfrak{c}$.* Then $\mathfrak{c} \le |X| = \aleph_\omega^{\aleph_0} \le \mathfrak{c}^{\aleph_0} = \mathfrak{c}$, so $|X| = \mathfrak{c}$.

*If $|X| = \mathfrak{c}$.* Since $\aleph_\omega \le |X|$, we obtain $\aleph_\omega \le \mathfrak{c}$. $\blacksquare$
