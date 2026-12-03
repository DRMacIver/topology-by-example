---
name: Cardinality $\aleph_\omega^{\aleph_0}$
status: lean
lean: TopologyByExample.RudinRealcompactification.cardinality
---
## Statement

Rudin’s realcompactification $Y$ has cardinality $\aleph_\omega^{\aleph_0}$, equal to that of Rudin’s Dowker space $X$.

## Proof

The [inclusion](dense-inclusion.md) of $X$ into $Y$ gives $|X| \le |Y|$. Each coordinate interval $[0, \omega_n]$ has cardinality $\aleph_n \le \aleph_\omega$, so $|Y| \le \aleph_\omega^{\aleph_0}$. Because the [cardinality of $X$](../../rudin-dowker-space/results/cardinality.md) is $\aleph_\omega^{\aleph_0}$, we obtain $|Y| = \aleph_\omega^{\aleph_0}$. $\blacksquare$
