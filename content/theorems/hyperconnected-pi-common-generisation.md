---
name: 'Common generisations from category and countable $\pi$-character'
kind: general
concerns:
  properties: [hyperconnected, second-category, countable-pi-character]
status: lean
lean: TopologyByExample.PiCategory.common
---
## Statement

In a [hyperconnected](../properties/hyperconnected.md) space of
[second category](../properties/second-category.md) with
[countable $\pi$-character](../properties/countable-pi-character.md), for every countable
$D\subseteq X$ there is a point $z$ such that $D\subseteq\overline{\{z\}}$.
Equivalently, $z$ belongs to every open set meeting $D$.

## Proof

For each $x\in D$ take a countable local $\pi$-base $\mathcal B_x$.
Every member is nonempty and open, hence dense by hyperconnectedness.
There are only countably many of them altogether, so by second category
there is a point $z$ in all of them. Each open set meeting $D$ contains
a member of one of these families and therefore contains $z$.
$\blacksquare$
