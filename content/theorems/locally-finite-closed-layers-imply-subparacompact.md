---
name: Subparacompactness from locally finite families of closed sets
kind: general
concerns:
  properties: [subparacompact]
status: lean
lean: TopologyByExample.Burke.subparacompact_of_layers
references:
  - {source: burke-1970-p-spaces, locator: "Theorems 1.5 and 1.6", note: "equivalence of the two covering conditions"}
---
## Statement

Suppose every indexed open cover $(U_i)_{i\in I}$ of $X$ has a
refinement by closed sets $F_{ni}\subseteq U_i$, with $n\in\mathbb N$,
such that each family $(F_{ni})_{i\in I}$ is locally finite and all the
families together cover $X$. Then $X$ is
[subparacompact](../properties/subparacompact.md).

## Proof

Well order the index set of an open cover $(U_i)$. Start with the
countably many closed families given by the hypothesis. For every family
$(F_i)$ obtained so far form the open sets
$$
M_i=U_i\setminus\bigcup_{j<i} F_j.
$$
Local finiteness makes the union closed. A point in some $F_i$ belongs
to $M_i$ for its least such index, and any other point retains all its
original cover members. Apply the hypothesis to $(M_i)$ and call the
resulting families the children of $(F_i)$. Repeat this construction
through all finite stages. There are only countably many families.

For each family $(F_i)$ and each child $(B_i)$, the closed sets
$F_i\cap B_i$ form a locally finite, pairwise disjoint family, since
$B_j$ misses $F_i$ whenever $i<j$. Choose an
[open refinement of order one](order-one-on-disjoint-closed-family.md)
of the original cover on their union.

Fix $x$ and take the least index $i$ for which $x\in F_i$ in *any*
family constructed. In some child of this family we have $x\in B_j$.
Minimality gives $i\le j$, and $x\in F_i$ rules out $i<j$. Thus $x$
lies in $F_i\cap B_i$, so one of the chosen refinements has order one
at $x$. $\blacksquare$
