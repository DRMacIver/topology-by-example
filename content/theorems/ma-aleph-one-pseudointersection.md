---
name: 'Martin’s axiom at the first uncountable cardinal raises the pseudointersection number'
kind: general
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.CardinalCharacteristics.aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne
---
## Statement

[Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md)
implies $\aleph_1<\mathfrak p$, where $\mathfrak p$ is the
[pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md).

That is, $\mathfrak p$ is the smallest
size of a family of subsets of $\mathbb N$ whose finite
intersections are infinite but which has no infinite
pseudointersection. An infinite pseudointersection is an
infinite set almost contained in each member, meaning that
only finitely many of its elements lie outside the member.

## Proof

Let $\mathcal F$ have size at most $\aleph_1$ and infinite
finite intersections. Take conditions $(s,E)$ with
$s\subseteq\mathbb N$ and $E\subseteq\mathcal F$ both finite.
Extensions enlarge both coordinates, adding to $s$ only
elements belonging to every member of $E$.

Two conditions with the same $s$ have a common extension
obtained by taking the union of their second coordinates.
There are only countably many $s$, so every antichain is
countable. The requirement that a given $F\in\mathcal F$
belong to $E$ is open dense. So is the requirement $|s|>n$
for each $n$, by the finite intersection hypothesis.

Take a filter meeting these requirements. The union of its
first coordinates is infinite. Given $F\in\mathcal F$, take
a condition $(s,E)$ in the filter with $F\in E$. Directedness
shows that the union outside $s$ lies in $F$. $\blacksquare$
