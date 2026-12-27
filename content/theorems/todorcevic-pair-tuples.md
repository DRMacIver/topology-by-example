---
name: Simultaneous comparison of finite tuples of countable ordinals
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.Lex.compare_rows
concerns:
  spaces: [todorcevic-left, todorcevic-right]
---
## Statement

Let $I$ be finite, $S\subseteq\omega_1$ unbounded and $x:\omega_1\to\omega_1^I$. For either of the [first-difference orders](todorcevic-pair-order.md) $\preccurlyeq_d$ there exist $a,b\in S$ with $a<b$ and
$$
 x(a)_i\preccurlyeq_d x(b)_i\qquad(i\in I).
$$

## Proof

We pass to rows on which each coordinate is constant or takes increasingly large ordinal values. Coherence will allow one first difference between two auxiliary functions to decide all the varying coordinates at once.

*Choosing the rows.* Starting with $S$, consider the coordinates one at a time. If a value of the current coordinate occurs on an unbounded subset of the remaining indices, restrict to such a subset. Otherwise, for each $\gamma<\omega_1$ the set of remaining indices where the coordinate is at most $\gamma$ is bounded, being a countable union of bounded fibres. Thus the coordinate eventually exceeds any prescribed countable ordinal. These conclusions persist on unbounded subsets. After finitely many steps we have an unbounded $T\subseteq S$ and a set $J\subseteq I$ of varying coordinates, with every coordinate outside $J$ constant on $T$.

For each $\mu<\omega_1$ in turn choose $a_\mu\in T$ strictly above all the earlier choices and so large that
$$
 u_i(\mu)=x(a_\mu)_i>\mu\qquad(i\in J).
$$
This is possible since there are only countably many earlier choices and finitely many bounds to satisfy.

*Bounding the exceptional coordinates.* For every $0<\mu<\omega_1$ and $i\in J$, the function $e_{u_i(\mu)}$ differs from $e_\mu$ at only finitely many arguments below $\mu$, by [coherence](../spaces/omega-one/results/coherent-sequence.md). The union of these finite exceptional sets over $i\in J$ is finite. Choose $k_\mu<\mu$ bounding it, taking $0$ for an empty union. The nonzero countable ordinals form a closed unbounded set in $\omega_1$, so [Fodor's pressing down lemma](../glossary/club-and-stationary-sets.md) gives an unbounded set on which $k_\mu$ has a fixed value $k$. On this set
$$
 e_{u_i(\mu)}(\xi)=e_\mu(\xi)\qquad(i\in J,\ k<\xi<\mu).
$$

*Matching the initial segments.* There are [only countably many restrictions](todorcevic-pair-prefixes.md) of these functions to $k+1$. Since $J$ is finite we can restrict to an unbounded set $V$ on which the tuple
$$
 \left(e_\mu\mathbin{\upharpoonright}(k+1),\
       (e_{u_i(\mu)}\mathbin{\upharpoonright}(k+1))_{i\in J}\right)
$$
is constant. Here the restrictions are constant as $\mu$ varies, and may differ from one coordinate to another.

By the [comparison theorem for single ordinals](todorcevic-pair-comparison.md), take $\mu<\nu$ in $V$ with $\mu\preccurlyeq_d\nu$. Since the ordinals are distinct, $e_\mu,e_\nu$ have a first difference at some $\zeta<\mu$, and $\zeta>k$. For each $i\in J$ the functions $e_{u_i(\mu)}$ and $e_{u_i(\nu)}$ agree through $k$. From $k+1$ through $\zeta$ their values are those of $e_\mu$ and $e_\nu$ respectively. Thus their first difference is at $\zeta$ with the same direction. This gives the desired comparison for the rows $a_\mu<a_\nu$ in every varying coordinate. Equality gives it in the other coordinates, also covering the case of an empty tuple. $\blacksquare$
