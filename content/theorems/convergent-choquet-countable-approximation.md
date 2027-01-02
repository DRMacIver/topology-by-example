---
name: Convergent play from countably many points of countable character
kind: general
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.of_countable_approx
concerns:
  properties: [convergently-strongly-choquet, quasi-sober, first-countable, locally-compact]
---
## Statement

Let $X$ be [quasi-sober](../properties/quasi-sober.md). For each $x$ in
an open set $U$, suppose there are a compact neighbourhood $K$ of $x$
and a countable set $C\subseteq U$ with the following properties.

- Each $c\in C$ has a countable neighbourhood base in $X$.
- Each $y\in K$ lies above some $c\in C$ in the
  [specialisation preorder](../glossary/specialisation-preorder.md).

Then $X$ is [convergently strongly Choquet](../properties/convergently-strongly-choquet.md).

## Proof

For each $x,U$ list together the members of countable open neighbourhood
bases at all points of the corresponding set $C$. Given $y\in K$,
choose $c\in C$ with $c\le y$. Every neighbourhood of $c$ contains a
member of its chosen base, and each such member contains $y$ by the
specialisation relation. Thus this list satisfies the
[countable family criterion](convergent-choquet-countable-tests.md).
$\blacksquare$
