---
name: Existence of a normal binary Souslin tree
abbreviation: a normal binary Souslin tree exists
negation: no normal binary Souslin tree exists
consistency: "Existence follows from diamond and hence holds in the constructible universe. Nonexistence follows from the Souslin hypothesis. Both are consistent relative to ZFC."
lean: TopologyByExample.SuslinLine.ExistsBinarySouslinTree
references:
- source: handbook-set-theoretic-topology
  locator: "Chapter 6 (Todorčević), Theorem 6.3, p. 266; the binary-tree convention, p. 267; Theorem 6.6, p. 268; Remarks 6.23(ii), p. 272"
  note: "consistency and the normal binary representation; Theorem 6.6 gives the stronger full Souslin tree under diamond"
---
## Statement

The **existence of a normal binary Souslin tree** asserts that there is a
nonempty set $T$ of binary sequences $t : \alpha \to \{0, 1\}$ of countable
ordinal length $\alpha < \omega_1$, ordered by extension (so $s \le t$ when $s$
is an initial segment of $t$), with the following properties:

- Every initial segment of a node in $T$ belongs to $T$.
- Every node $t : \alpha \to \{0, 1\}$ in $T$ has both one-letter extensions of
  length $\alpha + 1$ in $T$.
- Every node of length $\alpha$ extends to a node of length $\beta$ in $T$ for
  every ordinal $\beta$ with $\alpha \le \beta < \omega_1$.
- Every family of pairwise incomparable nodes in $T$ is countable, where two
  nodes are *incomparable* if neither is an initial segment of the other.

Every chain in $T$ is then also countable. Indeed, if a chain $C \subseteq T$
were uncountable, then no node in $C$ could be maximal, because a node of
countable length has only countably many initial segments. Every node $t \in C$
of length $\alpha$ is therefore properly extended by some $u \in C$, and all
such $u$ agree at coordinate $\alpha$; choosing for each $t \in C$ the
one-letter extension of $t$ with the opposite value at $\alpha$ produces an
uncountable family of pairwise incomparable nodes, contradicting the last
property.
