---
name: Locally finite closed families from locally countable refinements
kind: general
concerns:
  properties: [para-lindelof, submetacompact]
status: lean
lean: TopologyByExample.Burke.closedLayers
references:
  - {source: nyikos-1978-two-problems, locator: "p. 468", note: "Burke's theorem on locally countable refinements in regular spaces"}
---
## Statement

Let $X$ be [para-Lindelöf](../properties/para-lindelof.md) and
[submetacompact](../properties/submetacompact.md). Suppose every open
cover has an open refinement whose members have closures contained in
members of the original cover. Then every indexed open cover $(U_j)$
has a closed refinement $(F_{nj})$ with $F_{nj}\subseteq U_j$, locally
finite for each $n\in\mathbb N$ and covering $X$ as $n$ and $j$ vary.

## Proof

First choose the open refinement given by the hypothesis and then
a locally countable open refinement $(D_i)$ of that refinement. Write
$K_i=\overline{D_i}$ and choose $p(i)$ with $K_i\subseteq U_{p(i)}$.
An open set meeting $K_i$ meets $D_i$, so the closed family $(K_i)$
is still locally countable.

Cover $X$ by open sets meeting at most countably many $K_i$. By
submetacompactness choose refining open covers $\mathcal V_n$ such that
each point belongs to only finitely many members of some $\mathcal V_n$.
For $G\in\mathcal V_n$ assign distinct natural numbers $r_{n,G}(i)$
to the indices with $K_i\cap G\ne\varnothing$, and give all other
indices the number zero. Put
$$
A_{nmi}=K_i\setminus\bigcup\{G\in\mathcal V_n:r_{n,G}(i)>m\}.
$$
For fixed $n,m$ these sets are closed and locally finite. Indeed each
$G\in\mathcal V_n$ meets at most $m+1$ of them. Given $x\in K_i$, take
$n$ for which only finitely many $G\in\mathcal V_n$ contain $x$.
Bound their numbers $r_{n,G}(i)$ by a single $m$. Then $x\in A_{nmi}$.

For each pair $n,m$ unite the sets with the same label $p(i)$. Local
finiteness makes these unions closed and is preserved by the grouping.
Enumerating the pairs gives the required families. $\blacksquare$
