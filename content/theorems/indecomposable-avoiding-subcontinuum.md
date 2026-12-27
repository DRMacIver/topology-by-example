---
name: Crossing two open sets while avoiding a proper subcontinuum
kind: general
concerns:
  properties: [compact, connected, second-countable, t2]
status: lean
lean: TopologyByExample.IndecomposableSpace.exists_avoiding_subcontinuum
---
## Statement

Let $X$ be a nondegenerate compact connected second-countable
Hausdorff space which cannot be covered by two proper subcontinua.
Given a proper compact connected subset $F$ and nonempty open sets
$U,V$, there is a subcontinuum of $X$ disjoint from $F$ that
meets both $U$ and $V$.

## Proof

If $F$ is empty use $X$. Otherwise $F$ lies in the composant of
any of its points, since the composant of a point consists of the
points that lie with it in some proper subcontinuum. This composant
has [empty interior](indecomposable-composants-proper.md). Choose
$x\in U$ outside it. The composant of $x$ is
[disjoint](indecomposable-composants-disjoint.md) from the first
composant and [dense](composants-dense.md) in $X$. Hence it contains
a point $y\in V$. Any proper subcontinuum containing $x,y$ lies in
this second composant and has the required properties. $\blacksquare$
