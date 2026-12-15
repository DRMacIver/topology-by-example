---
value: true
status: lean
lean: TopologyByExample.BabelCube.mk_eq_continuum
---
*At most $\mathfrak{c}$.* The space is a product of countably many finite sets, so it injects
into $\mathbb{N}^{\mathbb{N}}$, which has cardinality $\aleph_0^{\aleph_0} = \mathfrak{c}$.

*At least $\mathfrak{c}$.* Infinitely many factors have at least two points: for every $n \ge 2$
the discrete space with $n$ points is T₀, so it is homeomorphic to a factor. Let $R$ be the countably infinite set of these
factors. Restriction to the coordinates in $R$ maps $\mathcal{B}$ onto $\prod_{X \in R} X$, since
every factor is nonempty, and choosing two points in each $X \in R$ embeds $\{0, 1\}^R$, of
cardinality $2^{\aleph_0} = \mathfrak{c}$, into that product. $\blacksquare$
