---
name: The bounding number is $\aleph_1$
abbreviation: $\mathfrak b=\aleph_1$
negation: $\mathfrak b>\aleph_1$
consistency: $\mathfrak b=\aleph_1$ follows from CH and is consistent with ZFC. Its negation holds in models with
  $\mathfrak b=\mathfrak c=\aleph_2$. Both statements are relative to the consistency of ZFC.
lean: TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 3 (van Douwen), §3, pp. 114–116
  note: the bounding number and its elementary bounds
- source: handbook-set-theoretic-topology
  locator: Chapter 3 (van Douwen), Theorem 5.1, p. 127
  note: consistency of $\mathfrak b=\aleph_1$, taking $\kappa=\aleph_1$
- source: handbook-set-theoretic-topology
  locator: Chapter 3 (van Douwen), Theorem 5.1, p. 127
  note: consistency of the negation, taking $\kappa=\lambda=\aleph_2$
---
## Statement

For functions $f, g : \mathbb{N} \to \mathbb{N}$, write $f \le^* g$, and say
that $g$ *eventually dominates* $f$, if $f(n) \le g(n)$ for all but finitely
many $n \in \mathbb{N}$. A family $F \subseteq \mathbb{N}^{\mathbb{N}}$ is
*unbounded* if no single function in $\mathbb{N}^{\mathbb{N}}$ eventually
dominates every member of $F$. The *bounding number* $\mathfrak{b}$ is the least
cardinality of an unbounded family in $\mathbb{N}^{\mathbb{N}}$.

The axiom **$\mathfrak{b} = \aleph_1$** states that $\mathfrak{b} = \aleph_1$.
Since [$\aleph_1 \le \mathfrak{b} \le \mathfrak{c}$](../theorems/bounding-number-bounds.md),
it holds if and only if there is an unbounded family of cardinality $\aleph_1$,
and its negation is $\mathfrak{b} > \aleph_1$. It follows from the
[continuum hypothesis](ch.md), since
[the continuum hypothesis implies $\mathfrak{b} = \aleph_1$](../theorems/ch-implies-bounding-number-aleph-one.md).
