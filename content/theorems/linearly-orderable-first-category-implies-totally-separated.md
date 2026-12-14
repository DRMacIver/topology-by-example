---
name: Linearly orderable spaces of the first category are totally separated
kind: implication
hypotheses: [linearly-orderable, ~second-category]
conclusion: totally-separated
status: lean
lean: TopologyByExample.totallySeparatedSpace_of_isMeagre_univ
lean_proof: "by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.totallySeparatedSpace_of_isMeagre_univ (not_not.1 h2)"
---
## Statement

Every [linearly orderable](../properties/linearly-orderable.md) space that is meagre in itself (not of the [second category](../properties/second-category.md)) is [totally separated](../properties/totally-separated.md).

## Proof

Let $X$ carry the order topology of a linear order. By [the totally disconnected case](linearly-orderable-totally-disconnected-implies-totally-separated.md), whenever an interval $[x, y]$ with $x < y$ is not connected, a clopen set contains $x$ and not $y$. So it suffices to show that if some $[x, y]$ with $x < y$ is connected, then $X$ is of the second category in itself.

Let $[x, y]$ be connected with $x < y$. Then between any two of its points $c < d$ there is a third, since otherwise $[x, c]$ and $[d, y]$ would disconnect it. Let $G_0, G_1, \dots$ be dense open subsets of $X$; we find a point in all of them. Given $c < d$ in $[x, y]$, the open interval $(c, d)$ is nonempty, so it meets $G_n$ in a point $z$, and some open interval around $z$ lies in $G_n \cap (c, d)$; choosing points of $[x, y]$ on either side of $z$ inside it gives $c' < d'$ with $[c', d'] \subseteq G_n \cap (c, d)$. Starting from $c_{-1} = x$ and $d_{-1} = y$, this gives intervals with $c_{n-1} < c_n < d_n < d_{n-1}$ and $[c_n, d_n] \subseteq G_n$. If $\bigcap_n [c_n, d_n]$ were empty, then $[x, y]$ would be the union of the sets $\{t : t < c_n \text{ for some } n\}$ and $\{t : t > d_n \text{ for some } n\}$, which are open, disjoint (because $c_n < d_m$ for all $n, m$) and contain $x$ and $y$ respectively; this contradicts connectedness. So some point lies in every $G_n$. If $X$ were a countable union of nowhere dense sets $A_n$, the dense open sets $G_n = X \setminus \overline{A_n}$ would have empty intersection. $\blacksquare$
