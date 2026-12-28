---
name: Well-filteredness from finiteness of nowhere dense singletons in compact sets
kind: general
concerns: {properties: [compact, well-filtered]}
status: lean
lean: TopologyByExample.wellFiltered_of_finite_nowhereDense_singletons
---
## Statement

Suppose every [compact](../properties/compact.md) subset of $X$
contains only finitely many points whose singletons are nowhere
dense in $X$. Then $X$ is [well-filtered](../properties/well-filtered.md).

## Proof

Let $\mathcal K$ be a nonempty filtered family of compact saturated
sets with intersection contained in an open set $U$. Any finite set
outside $U$ is missed by some member of $\mathcal K$. Indeed, for
each point choose a member missing it and take a common refinement.

Choose $K\in\mathcal K$. The points of $K\setminus U$ whose singletons
are nowhere dense form a finite set. Take $M\in\mathcal K$ contained
in $K$ and missing all these points.

For each $y\in M\setminus U$, the set
$\operatorname{int}\overline{\{y\}}$ is nonempty. Being open and
meeting the closure of $\{y\}$, it contains $y$. Finitely many of
these open sets cover the compact set $M\setminus U$. Take
$P\in\mathcal K$ contained in $M$ and missing all the chosen centres.
Any point of $P\setminus U$ would lie in the closure of one of the
chosen singletons. Every open set containing $P$ would then contain
its centre, so saturation would put that centre in $P$. Thus
$P\subseteq U$. $\blacksquare$
