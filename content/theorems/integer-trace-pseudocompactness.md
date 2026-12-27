---
name: 'Pseudocompactness from compact lifts'
kind: general
concerns:
  properties: [pseudocompact, compact-open-basis]
status: lean
lean: TopologyByExample.MooreTraces.Data.pseudocompact_iff_hits
---
## Statement

In an [integer trace extension](../families/moore-trace-extensions/index.md)
$Y=X\sqcup\mathbb N$ over a base of compact open sets, the following
are equivalent.

* $Y$ is [pseudocompact](../properties/pseudocompact.md).
* Every infinite $T\subseteq\mathbb N$ meets some $A_B$ infinitely often.

## Proof

*From the intersection condition.* If $f:Y\to\mathbb R$ is continuous
and unbounded above, the [dense integers](../families/moore-trace-extensions/values/separable.md)
supply $n_k$ with $f(n_k)>k$. Their range is infinite.
Some $A_B$ contains infinitely many of them, so $f$ is unbounded
on the [compact lift](../families/moore-trace-extensions/results/piece.md)
$B^0$, a contradiction. Apply this also to $-f$.

*From pseudocompactness.* If $T$ meets every trace finitely,
each point of $X$ has a basic neighbourhood disjoint from $T$
by a sufficiently large cutoff. Thus $T$ is closed.
As all its points are isolated, the function equal to $n$
on $n\in T$ and zero elsewhere is continuous. It is unbounded
if $T$ is infinite. $\blacksquare$
