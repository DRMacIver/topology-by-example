---
name: Closed Cantor sets in Lindelöf locally Hausdorff spaces
kind: general
concerns:
  properties: [locally-hausdorff, lindelof, polish, has-isolated-point, contains-cantor-set]
status: lean
lean: TopologyByExample.exists_closed_cantor_of_locallyHausdorff
---
## Statement

Let $X$ be [Lindelöf](../properties/lindelof.md) and
[locally Hausdorff](../properties/locally-hausdorff.md).
Let $D$ be a [Polish space](../properties/polish.md) without
[isolated points](../properties/has-isolated-point.md), and let
$f\colon D\to X$ be a continuous injection. Every nonempty open set
$U\subseteq D$ contains a [Cantor set](../properties/contains-cantor-set.md)
$K$ closed in $D$ such that $f|_K$ is a homeomorphism onto a closed
subspace of $X$.

## Proof

The interiors of Hausdorff neighbourhoods cover $X$. Take a countable
subcover $(V_i)_{i\in I}$ and put $W_i=f^{-1}(V_i)$. Each $W_i$ is open,
so its boundary $\overline{W_i}\setminus W_i$ is closed and nowhere dense.
The complement $R$ of the union of these boundaries is therefore residual
in $D$. Choose a [closed Cantor set](cantor-in-residual-sets.md)
$K\subseteq R\cap U$.

For each $i$ we have $K\cap W_i=K\cap\overline{W_i}$.
Thus if $F$ is closed in $K$, then $F\cap W_i$ is closed in $K$ and
hence compact. Its image $f(F)\cap V_i$ is compact and therefore
closed in the Hausdorff space $V_i$. Since the $V_i$ form an open
cover of $X$, the sets $V_i\setminus f(F)$ are open in $X$ and cover
$X\setminus f(F)$. Thus $f|_K$ is a continuous closed injection, as
required. $\blacksquare$
