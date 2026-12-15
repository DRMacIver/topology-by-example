---
name: A space that is anticompact and ω-Menger is k-Menger
kind: implication
hypotheses:
- anticompact
- omega-menger
conclusion: k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.k13_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_1 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [is ω-Menger](../properties/omega-menger.md), then $X$ [is k-Menger](../properties/k-menger.md).

## Proof

Every finite subset of $X$ is compact, so any sequence of $k$-covers
is a sequence of $\omega$-covers. By the $\omega$-Menger property, choose
finitely many sets from each so that the chosen sets form an
$\omega$-cover. Every compact subset of $X$ is finite by anticompactness,
so it lies in a single chosen set. This gives a $k$-cover. $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is anticompact and is not k-Menger.
* [The empty space](../spaces/empty-space/index.md) is anticompact and is ω-Menger.
* [The space of rational numbers](../spaces/rationals/index.md) is not k-Menger and is ω-Menger.
