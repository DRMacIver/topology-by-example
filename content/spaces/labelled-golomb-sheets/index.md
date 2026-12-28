---
name: Golomb sheets with a topological space of labels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.JoinedGolomb.Example
  module: TopologyByExample.Spaces.JoinedGolombExamples
forms:
  subject: the labelled Golomb sheets
---
## Definition

Let $Y$ be the [topological sum](../../operators/sum.md) of the
[Cantor levels with the column refinement at the limit](../cantor-column-limit/index.md),
the [compact levels with a refined limit](../refined-limit-level/index.md),
the [Bernstein double](../bernstein-double/index.md), the
[Hawaiian earring](../hawaiian-earring/index.md) and the
[real projective plane](../real-projective-plane/index.md).

Take a copy of the [Golomb space](../golomb-space/index.md) for each
$y\in Y$. Identify all copies of each even integer. Write $[n,y]$ for
the point of the resulting set $X$ represented by $n$ on sheet $y$.

A set $W\subseteq X$ is open if and only if both conditions hold.

* For every $y\in Y$ the set $\{n:[n,y]\in W\}$ is open in the Golomb space.
* For every odd $n$ the set $\{y:[n,y]\in W\}$ is open in $Y$.

Both conditions are preserved by arbitrary unions and finite intersections.
The projection $[n,y]\mapsto n$ is continuous. For an open $U\subseteq Y$
the strip
$$
S(U)=\{[n,y]:n\text{ is odd and }y\in U\}
$$
is open since the odd numbers form a basic open progression.

## Description

The common even integers make $X$ [superconnected](superconnected.md).
The space has [countable closed pseudocharacter](countable-closed-pseudocharacter.md).
The [closed copy of $Y$ over one](results/layer.md) obstructs
[countable tightness](countable-tightness.md) and a
[small diagonal](small-diagonal.md). Two of its summands remain
whole path components, the [earring](results/earring.md) and the
[projective plane](results/plane.md).
