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

For $f,g\in\mathbb N^{\mathbb N}$, write $f\leq^*g$ if $f(n)\leq g(n)$ for all but finitely many $n$.
A family $F\subseteq\mathbb N^{\mathbb N}$ is *unbounded* if no single function eventually dominates every member of $F$.
The *bounding number* $\mathfrak b$ is the least cardinality of an unbounded family.

The axiom **$\mathfrak b=\aleph_1$** says that there is an unbounded family of size $\aleph_1$.
[The bounds $\aleph_1\leq\mathfrak b\leq\mathfrak c$](../theorems/bounding-number-bounds.md) show that its negation is $\mathfrak b>\aleph_1$.
[The continuum hypothesis implies this axiom](../theorems/ch-implies-bounding-number-aleph-one.md).
