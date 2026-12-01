---
name: Cardinality $\aleph_\omega^{\aleph_0}$
status: lean
lean: TopologyByExample.RudinRealcompactification.cardinality
---
## Statement

The realcompactification has cardinality $\aleph_\omega^{\aleph_0}$, equal to that of the original Rudin space.

## Proof

The [inclusion](dense-inclusion.md) of $X$ gives $|X|\leq|Y|$. Each coordinate interval has cardinality at most $\aleph_\omega$, so $|Y|\leq\aleph_\omega^{\aleph_0}$. The [cardinality of $X$](../../rudin-dowker-space/results/cardinality.md) is exactly $\aleph_\omega^{\aleph_0}$, giving equality. $\blacksquare$
