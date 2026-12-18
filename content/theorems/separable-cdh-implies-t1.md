---
name: Separable countable dense homogeneous spaces are T₁
kind: implication
hypotheses: [separable, countable-dense-homogeneous]
conclusion: t1
status: lean
lean: TopologyByExample.OpenProblems.Solutions.CdhSeparation.t1_of_separable_cdh
references:
  - source: fitzpatrick-white-zhou-1992
    locator: pp. 143–147
  - source: hevessy-2024-cdh
    locator: Theorem 2.1
---
## Statement

Every [separable](../properties/separable.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space is [T₁](../properties/t1.md).

## Proof

Choose a countable dense set $D$ and number its points by distinct natural
numbers. Let $E$ consist of the first point of $D$ in each nonempty open
set. Then $E$ is dense. For $x\in E$, each $y\in E\cap\overline{\{x\}}$
has number at most that of $x$, since any open set in which $y$ comes
first also contains $x$. So $E\cap\overline{\{x\}}$ is finite.

In fact every singleton in $X$ has finite closure. Otherwise add that
point and countably infinitely many points of its closure to $D$. A
homeomorphism carrying this enlarged dense set onto $E$ would contradict
the preceding finiteness.

Now $F=\bigcup_{x\in D}\overline{\{x\}}$ is countable and dense, and
contains the closure of each of its points. By countable dense homogeneity
every countable dense set has this last property. If $y\ne x$ lay in
$\overline{\{x\}}$, the countable set $(D\setminus\{y\})\cup\{x\}$ would
still be dense, since every open set containing $y$ contains $x$.
It contains $x$ and omits $y$, a contradiction. $\blacksquare$
