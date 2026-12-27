---
name: Proper images of normal paracompact spaces are paracompact
kind: general
concerns:
  properties: [paracompact, normal, compact]
status: lean
lean: TopologyByExample.paracompact_of_proper_surjective
---
## Statement

Let $p:X\to Y$ be a continuous closed surjection with compact fibres.
If $X$ is [normal](../properties/normal.md) and
[paracompact](../properties/paracompact.md), then $Y$ is paracompact.

## Proof

Given an open cover $(U_i)$ of $Y$, take a locally finite open
refinement of its inverse image and [shrink](normal-paracompact-implies-shrinking.md)
to a closed cover. Group the closed sets by the original member
they refine. The resulting sets $K_i\subseteq p^{-1}(U_i)$ are closed
and locally finite since the ungrouped sets were locally finite.

Now $F_i=p(K_i)$ is a closed cover refining $(U_i)$. It is locally
finite. Indeed, the compact fibre over $y$ meets only finitely many
$K_i$. The union of all remaining $K_i$ is closed and its image
misses $y$, giving a neighbourhood of $y$ disjoint from the
corresponding $F_i$.

For each $y$ choose an open neighbourhood $W_y$ meeting only finitely
many $F_i$. By the preceding argument there is a locally finite
closed cover $(G_y)$ with $G_y\subseteq W_y$. Put
$$
V_i=U_i\setminus\bigcup\{G_y:W_y\cap F_i=\varnothing\}.
$$
Each $V_i$ is open and contains $F_i$. Near any point only finitely
many $G_y$ occur. Each of those $G_y$ meets $V_i$ only for the
finitely many indices with $W_y\cap F_i\ne\varnothing$. As the
$G_y$ cover $Y$, this proves local finiteness of $(V_i)$. $\blacksquare$
