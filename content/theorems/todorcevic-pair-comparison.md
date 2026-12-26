---
name: Both directions of comparison occur in every unbounded set of countable ordinals
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.Lex.compare_pair
concerns:
  spaces: [todorcevic-left, todorcevic-right]
---
## Statement

Let $S$ be an unbounded subset of the [first uncountable ordinal](../glossary/ordinal-and-cofinality.md) $\omega_1$. For either of the [first-difference orders](todorcevic-pair-order.md) $\preccurlyeq_d$ there are $\alpha,\beta\in S$ with $\alpha<\beta$ and $\alpha\preccurlyeq_d\beta$.

## Proof

Suppose one direction never occurs for increasing pairs in $S$. We show that the functions $e_\alpha$ eventually agree at each fixed coordinate as $\alpha$ runs through $S$, then contradict the finiteness of their fibres.

*Agreement at a fixed coordinate.* Fix $\xi<\omega_1$. For $\alpha\in S$ above $\xi$, the restrictions of $e_\alpha$ to $\xi+1$ have [only countably many possibilities](todorcevic-pair-prefixes.md). One restriction occurs on an unbounded subset of $S$, since a countable union of bounded subsets of $\omega_1$ is bounded. Take an index $a$ with this restriction.

For any $b\in S$ above $a$, take $c\in S$ above $b$ with the same restriction as at $a$. If $e_b$ has a different restriction, let $\zeta\le\xi$ be its first difference from $e_a$. Then $\zeta$ is also its first difference from $e_c$, with $e_a(\zeta)=e_c(\zeta)$. Thus either
$$
 a\prec b\ \text{ and }\ c\prec b,\qquad\text{or}\qquad
 b\prec a\ \text{ and }\ b\prec c.
$$
In both cases the increasing pairs $(a,b)$ and $(b,c)$ realise the two directions, a contradiction. Hence every such $e_b$ agrees with $e_a$ through $\xi$.

*The finite fibres.* Denote the eventual value at $\xi$ by $v(\xi)$. Since $v:\omega_1\to\mathbb N$, some value $m$ occurs on a countably infinite set $D$. Choose $\beta\in S$ above all the indices $a$ used for $\xi\in D$. Then $D\subseteq\beta$ and $e_\beta(\xi)=m$ for every $\xi\in D$. This contradicts the [finite fibres](../spaces/omega-one/results/coherent-sequence.md) of $e_\beta$. $\blacksquare$
