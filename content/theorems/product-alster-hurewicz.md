---
name: An Alster factor preserves the Hurewicz property
kind: transfer
operator: product
clauses:
  - [~arg1.alster, ~arg2.hurewicz, result.hurewicz]
exchange: true
lean_proof: >-
  TopologyByExample.Alster.prod_hurewicz
status: lean
lean: TopologyByExample.Alster.prod_hurewicz
---
## Statement

If $X$ is [Alster](../properties/alster.md) and $Y$ is [Hurewicz](../properties/hurewicz.md),
then their [product](../operators/product.md) is Hurewicz.
The same holds with the factors exchanged.

## Proof

Let $\mathcal U_n$ be open covers of $X\times Y$. Fix a compact
$K\subseteq X$. For each $n$ and $y\in Y$ choose finitely many members
of $\mathcal U_n$ covering $K\times\{y\}$. The tube lemma gives open
sets $A_{n,y}\supseteq K$ and $B_{n,y}\ni y$ whose product lies in
the union of these finitely many members.

Apply Hurewicz selection on $Y$ to the covers by $B_{n,y}$. Choose
finite $F_n\subseteq Y$ so that every point of $Y$ belongs to
$\bigcup_{y\in F_n}B_{n,y}$ for all sufficiently large $n$. Put
$$
G_K=\bigcap_n\bigcap_{y\in F_n} A_{n,y}.
$$
This is a $G_\delta$ containing $K$. At stage $n$ collect the finite
selections made for $y\in F_n$. These cover each point of $G_K\times Y$
for all sufficiently large $n$.

By the [Alster cover criterion](alster-compact-gdelta-covers.md)
choose $G_{K_0},G_{K_1},\ldots$ covering $X$, repeating terms if necessary.
At stage $n$ combine the selections for $K_i$ with $i\le n$. Every point
in the product belongs to some $G_{K_i}\times Y$, so it is covered at all
sufficiently late stages. $\blacksquare$
