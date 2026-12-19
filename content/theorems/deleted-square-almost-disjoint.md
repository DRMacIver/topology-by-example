---
name: Deleted squares of compactified almost disjoint families
kind: general
concerns:
  properties: [compact, t2, gdelta-diagonal]
status: lean
lean: TopologyByExample.DeletedSquare.PsiCompact.deleted_square
---
## Statement

Let $\mathcal A$ be a family of countably infinite subsets of an
uncountable set $D$, with distinct members meeting in finite sets.
Assume that every uncountable matching of points of $D$ meets some
$A\times B$ infinitely often for distinct $A,B\in\mathcal A$. A
matching consists of pairs $(x_i,y_i)$ with $x_i\ne y_i$ and with
neither coordinate repeated in its own position.

Form $X$ by taking $D$ discrete, adding a point $a_A$ for each $A$
and adding a final point $p$. At $a_A$ take as basic neighbourhoods
the block $\{a_A\}\cup A$ with finitely many points of $A$ omitted.
At $p$ take complements of finite unions of blocks and finite subsets
of $D$. Every continuous map from $\{(x,y)\in X^2:x\ne y\}$ into a
[Hausdorff](../properties/t2.md) space with a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md) has countable range.

## Proof

Each block is open and closed by almost disjointness, as is each
singleton from $D$. They separate points, so $X$ is Hausdorff.
Each block is compact by cofinite convergence and any open cover has
a member containing $p$ that leaves only finitely many blocks and
points to cover. Thus $X$ is [compact](../properties/compact.md).

The set $D$ is dense, since its intersection with each block is
infinite and every neighbourhood of $p$ has countable complement.
A matching with infinitely many pairs in $A\times B$ accumulates
at $(a_A,a_B)$, because deleting finitely many coordinates from each
side loses only finitely many pairs. The [support theorem](deleted-square-countable-support.md)
and [range bound](deleted-square-countable-range.md) apply. $\blacksquare$
