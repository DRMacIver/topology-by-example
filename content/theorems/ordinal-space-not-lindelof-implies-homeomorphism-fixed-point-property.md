---
name: 'Homeomorphisms of ordinal spaces that are not Lindelöf have fixed points'
kind: implication
hypotheses: [ordinal-space, ~lindelof]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.OrdinalTopologySpace.hfpp_of_not_lindelof
---
## Statement

An [ordinal space](../properties/ordinal-space.md) that is not [Lindelöf](../properties/lindelof.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Let $X$ be the space, with a well order that gives its topology. For $x \in X$ the initial segment
$[0, x] = \{y : y \le x\}$ is open, since it is $X$ or the set of points below the successor of $x$, and it
is compact, since [well orders are conditionally complete](well-order-conditionally-complete.md) and
[closed intervals of a conditionally complete linear order are compact](conditionally-complete-order-compact-intervals.md).

Suppose that $X$ is not Lindelöf. If a countable set $S \subseteq X$ had no
upper bound, then $X$ would be the union of the compact sets $[0, s]$, $s \in S$, and so Lindelöf. Hence every
countable subset of $X$ is bounded. In particular $X$ is nonempty.
It has no greatest element, since otherwise it would be one of the compact sets $[0, x]$.

Let $h$ be a homeomorphism of $X$. For $x \in X$ the sets $h([0, x])$ and $h^{-1}([0, x])$ are compact, hence
bounded: a compact set is covered by finitely many of the increasing open sets $[0, y]$. So there is
$g(x) > x$ such that $h(z) \le g(x)$ and $h^{-1}(z) \le g(x)$ for all $z \le x$. Choose $a_0 \in X$ and put
$a_{n+1} = g(a_n)$. The sequence $(a_n)$ is strictly increasing and bounded, so it converges to its supremum
$s$, and $a_n < s$ for every $n$. Since $h(a_n) \le a_{n+1} < s$ for all $n$, continuity gives $h(s) \le s$. If
$h(s) < s$, then $h(s) < a_n$ for some $n$, and so $s = h^{-1}(h(s)) \le a_{n+1} < s$, a contradiction. Hence
$h(s) = s$. $\blacksquare$
