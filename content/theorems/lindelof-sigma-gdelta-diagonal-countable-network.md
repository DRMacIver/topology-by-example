---
name: A countable network from a $G_\delta$-diagonal in a Lindelöf Σ-space
kind: implication
hypotheses: [lindelof-sigma, gdelta-diagonal]
conclusion: countable-network
status: lean
lean: TopologyByExample.LindelofSigma.countableNetwork_of_gdeltaDiagonal
references:
  - {source: li-lin-lin-2015-charming, locator: "Theorem 3.11", note: "the result for Tychonoff spaces, cited there to V. V. Tkachuk"}
---
## Statement

Every [Lindelöf Σ-space](../properties/lindelof-sigma.md) with a
[$G_\delta$-diagonal](../properties/gdelta-diagonal.md) has a
[countable network](../properties/countable-network.md).

## Proof

Write the diagonal of $X$ as $\bigcap_n W_n$ with each $W_n$ open in
$X^2$. For each $n$ cover $X$ by open sets $V$ with $V\times V\subseteq W_n$.
Such a set around $x$ is obtained by intersecting the factors of an open
rectangle around $(x,x)$ contained in $W_n$. Since $X$ is
[Lindelöf](lindelof-sigma-implies-lindelof.md), take a countable subcover
for each $n$.

The complements of all the chosen sets form a countable family
$\mathcal S$ of [closed sets separating ordered pairs](lindelof-diagonal-closed-separation.md).
Indeed, for $x\ne y$ choose $n$ with $(x,y)\notin W_n$. A chosen $V$ at
this stage containing $y$ must miss $x$, so $X\setminus V$ contains $x$
and its closure misses $y$.

By the [separating family criterion](lindelof-sigma-separating-family.md),
intersecting the members of a countable network modulo a compact cover
with finite intersections of members of $\mathcal S$ gives a network
for $X$. It is countable since $\mathcal S$ has only countably many
finite subfamilies. $\blacksquare$
