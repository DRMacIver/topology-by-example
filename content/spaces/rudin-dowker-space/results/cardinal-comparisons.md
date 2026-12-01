---
name: Comparisons with the continuum
status: lean
lean: TopologyByExample.RudinDowker.cardinal_eq_continuum_iff
---
## Statement

Rudin’s space has cardinality $\mathfrak c$ if and only if $\aleph_\omega\leq\mathfrak c$.

## Proof

The [cardinality formula](cardinality.md) gives $\aleph_\omega\leq |X|$ and $\mathfrak c\leq|X|$. If $\aleph_\omega\leq\mathfrak c$, then $|X|\leq\mathfrak c^{\aleph_0}=\mathfrak c$. Conversely, $|X|=\mathfrak c$ implies $\aleph_\omega\leq\mathfrak c$. $\blacksquare$
