---
name: Matching countable dense subsets of an interval
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.exists_interval_homeomorph_countable_dense
references:
- source: nadler-continuum-theory
  locator: 6.22(e), pp. 97–98
---
## Statement

If $D, E \subseteq (0, 1)$ are countable and dense in $I = [0, 1]$, then there is a homeomorphism $h : I \to I$ with $h(0) = 0$, $h(1) = 1$, and $h(D) = E$.

## Proof

Because $D$ and $E$ are dense in $I$ and contained in $(0, 1)$, both $D$ and $E$ with their inherited orders are countable dense linear orders without least or greatest elements. By Cantor's back-and-forth construction, there is an order isomorphism $e : D \to E$. Extend $e$ to $h : I \to I$ by lower cuts:
$$h(x) = \sup\{e(d) : d \in D,\; d \le x\},$$
where $\sup \emptyset = 0$ in $I$.

For every $d \in D$, order preservation of $e$ gives $h(d) = e(d)$. Since $D \subseteq (0, 1)$, no element of $D$ is $\le 0$, so $h(0) = 0$; since $e(D) = E$ is dense in $I$, we have $h(1) = \sup E = 1$. If $0 \le x < y \le 1$, density of $D$ gives $d, b \in D$ with $x < d < b < y$, and hence $h(x) \le h(d) = e(d) < e(b) = h(b) \le h(y)$, so $h$ is strictly increasing.

Because $h$ is strictly increasing, it has left and right limits at every point of $I$. If $h$ had a jump discontinuity at some $x \in I$, then the nonempty open interval between its one-sided limits at $x$ would contain at most one point of $h(I)$, contradicting the fact that $h(I)$ contains the dense set $E = e(D)$. Thus $h$ is continuous. Its image $h(I)$ is compact (hence closed in $I$) and contains the dense set $E$, so $h(I) = I$. Being a continuous bijection from the compact space $I$ onto the Hausdorff space $I$, $h$ is a homeomorphism. Finally, $h(D) = e(D) = E$. $\blacksquare$
