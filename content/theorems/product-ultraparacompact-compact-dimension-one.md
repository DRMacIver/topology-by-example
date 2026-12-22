---
name: Products of ultraparacompact spaces with compact one-dimensional spaces
kind: transfer
operator: product
clauses:
  - [~arg1.ultraparacompact, ~arg2.compact, ~arg2.dim-at-most-one, result.dim-at-most-one]
exchange: true
status: lean
lean: TopologyByExample.PolishSpaces.dimAtMostOne_prod_of_ultraparacompact
lean_proof: "fun _ _ h ↦ TopologyByExample.PolishSpaces.dimAtMostOne_prod_of_ultraparacompact h"
---
## Statement

Let $X$ be an [ultraparacompact](../properties/ultraparacompact.md) space and $Y$ a
[compact](../properties/compact.md) space with [covering dimension at most
one](../properties/dim-at-most-one.md). Then the [product](../operators/product.md) $X\times Y$ has
covering dimension at most one.

The same holds with the two factors exchanged.

## Proof

Let $U_1,\ldots,U_m$ be open sets covering $X\times Y$. We first show that every $x\in X$ has an
open neighbourhood $G$ and open sets $V_1,\ldots,V_m$ covering $Y$ with $G\times V_i\subseteq U_i$,
such that each point of $Y$ is in at most two of the $V_i$. By compactness there are finitely many
products $G_j\times C_j$ of open sets with $x\in G_j$, each contained in some $U_{i(j)}$, such that
the $C_j$ cover $Y$. Let $G=\bigcap_jG_j$, and let $W_i$ be the union of the $C_j$ with $i(j)=i$.
The sets $W_i$ cover $Y$ and $G\times W_i\subseteq U_i$. An open shrinking $V_i\subseteq W_i$ of
order at most two is as required.

By ultraparacompactness there is a cover $\mathcal G$ of $X$ by disjoint open sets, each contained
in such a neighbourhood. For $G\in\mathcal G$ choose corresponding sets $V_1^G,\ldots,V_m^G$. The
open sets $\bigcup_{G\in\mathcal G}G\times V_i^G\subseteq U_i$ cover $X\times Y$. A point $(x,y)$
lies in the $i$-th of them exactly when $y\in V_i^G$, for the unique $G\in\mathcal G$ containing
$x$, so it lies in at most two.

Exchanging the two factors changes the product only by a homeomorphism, which gives the same for the
other order. $\blacksquare$
