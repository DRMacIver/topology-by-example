---
name: From a regular σ-shrinking to a shrinking
kind: general
status: lean
lean: TopologyByExample.shrinking_of_sigma
concerns:
  properties: [countably-paracompact, shrinking]
references:
  - {source: yajima-1989-shrinking, locator: "p. 84, Proposition 1", note: "the regular σ-shrinking criterion for regular T₁ spaces"}
---
## Statement

Let $X$ be [countably paracompact](../properties/countably-paracompact.md).
Suppose that for every open cover $\mathcal U$ one can find open sets
$W(U,n)$ for $U\in\mathcal U$ and $n\in\mathbb N$ which together cover
$X$ and satisfy $\overline{W(U,n)}\subseteq U$. Then $X$ is
[shrinking](../properties/shrinking.md).

## Proof

For each $n$ put $A_n=\bigcup_{U\in\mathcal U}W(U,n)$. Choose a locally
finite open cover $\mathcal V$ refining the cover by the $A_n$, and for
each $V\in\mathcal V$ choose $k(V)$ with $V\subseteq A_{k(V)}$. Set
$$
R(U)=\bigcup_{V\in\mathcal V}\bigl(V\cap W(U,k(V))\bigr).
$$
Every point of $V$ belongs to some $W(U,k(V))$, so the open sets $R(U)$
cover $X$. For fixed $U$ the union defining $R(U)$ is locally finite.
Its closure is therefore the union of the closures of the terms, all
contained in $U$. $\blacksquare$
