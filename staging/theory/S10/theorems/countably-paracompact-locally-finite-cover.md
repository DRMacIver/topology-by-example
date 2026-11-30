---
name: A space covered by countably compact sets inside a locally finite family of open sets is countably paracompact
kind: general
status: lean
lean: TopologyByExample.countablyParacompactSpace_of_locallyFinite
concerns:
  properties: [countably-paracompact]
---
## Statement

Let $X$ be a space and let $(C_i)_{i \in I}$ and $(W_i)_{i \in I}$ be families of subsets of $X$ such
that each $C_i$ is [countably compact](../properties/countably-compact.md), each $W_i$ is open and
contains $C_i$, the sets $C_i$ cover $X$, and the family $(W_i)$ is *locally finite*: every point
has a neighbourhood meeting $W_i$ for only finitely many $i$. Then $X$ is
[countably paracompact](../properties/countably-paracompact.md).

Here a subset $C$ is countably compact if every countable family of open subsets of $X$ whose union
contains $C$ has a finite subfamily whose union contains $C$.

## Proof

Let $\mathcal{U}$ be a countable open cover of $X$. For each $i$ choose a finite set
$F_i \subseteq \mathcal{U}$ whose union contains $C_i$, and let
$$\mathcal{V} = \{U \cap W_i : i \in I,\ U \in F_i\}.$$
Each member of $\mathcal{V}$ is open and contained in a member of $\mathcal{U}$. The family
$\mathcal{V}$ covers $X$: a point $x$ lies in some $C_i$, hence in some $U \in F_i$ and in
$W_i \supseteq C_i$. It is locally finite: a point $x$ has a neighbourhood $N$ meeting $W_i$ only for
$i$ in a finite set $J$, and a member $U \cap W_i$ of $\mathcal{V}$ meeting $N$ has $i \in J$ and
$U \in F_i$, so there are at most $\sum_{i \in J} |F_i|$ of them. $\blacksquare$
