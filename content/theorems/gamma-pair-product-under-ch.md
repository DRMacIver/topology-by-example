---
name: Two γ-sets of reals with non-Menger product under CH
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.GammaPair.exists_real_pair
concerns:
  properties: [menger, omega-menger]
  operators: [product]
  spaces: [real-line]
references:
  - source: miller-tsaban-zdomskyy-products
    locator: Theorems 3.2 and 4.2
    note: The factors there also satisfy a selection principle for Borel covers.
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). There are
subsets $A,B$ of the [real line](../spaces/real-line/index.md) each
satisfying [$S_1(\Omega,\Gamma)$](gamma-cover-diagonal-selection.md)
such that $A\times B$ is not [Menger](../properties/menger.md) and
$A\cup B$ is not [ω-Menger](../properties/omega-menger.md).

## Proof

In the [construction of the two $\gamma$-spaces](gamma-pair-under-ch.md)
$X_0,X_1\subseteq 2^{\mathbb N}$, make one additional requirement.
At a stage for a function $f$, choose the $i$th retained free
coordinate $a_i$ at least $f(i)$ as well as meeting the other bounds.
There are still arbitrarily large free coordinates to choose from.

Every $x\in X_0$ and $y\in X_1$ differ infinitely often. Let
$d(x,y)$ list their coordinates of disagreement in increasing order.
The map
$$
d\colon X_0\times X_1\to\mathbb N^{\mathbb N}
$$
is continuous. Indeed, each entry is determined by the initial segments
of $x,y$ up to and including that disagreement. Given any $f$, take
the two endpoints at a stage for $f$. Their differences occur exactly
at the retained free coordinates. Hence $d(x,y)(i)\ge f(i)$ for
every $i$ for this pair.

For each $i$, the sets
$$
\{(x,y):d(x,y)(i)<m\},\qquad m\in\mathbb N,
$$
form an open cover by proper subsets. Any finite selections from these
covers have bounds $f(i)$ on the chosen $m$ in each row. The pair just
found for $f$ lies in no selected set. Thus $X_0\times X_1$ fails the
Menger property.

Embed $X_0$ in the middle-thirds Cantor set and $X_1$ in a copy
translated into $[2,3]$. Their images $A,B$ retain the respective
$\gamma$-properties and the product is still non-Menger. Since
$A\cup B$ is homeomorphic to the disjoint sum, [ω-Menger selection
on the union would make the product Menger](gamma-finite-selection-product.md).
$\blacksquare$
