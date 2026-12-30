---
name: Fences with a common ultrafilter end
parameters: 'an infinite set $I$ of arms'
conditions:
  - {id: uncountable, statement: '$I$ is uncountable', lean: Uncountable I}
  - {id: omega, statement: '$I$ is countably infinite', lean: 'Cardinal.mk I = Cardinal.aleph0'}
  - {id: continuum, statement: '$|I|=\mathfrak c$', lean: 'Cardinal.mk I = Cardinal.continuum'}
  - {id: power, statement: '$|I|=2^{\mathfrak c}$', lean: 'Cardinal.mk I = 2 ^ Cardinal.continuum'}
lean:
  binders: '(I : Type) [Infinite I]'
  space: TopologyByExample.FenceArms.Example I
  module: TopologyByExample.Theorems.FenceArms.Rows
forms:
  subject: a space of fences with a common ultrafilter end
---
## Definition

Fix a free [ultrafilter](../../glossary/filter-and-ultrafilter.md)
$\mathcal U$ on $\mathbb N$. The points are the pairs
$(i,n)\in I\times\mathbb N$ and one further point $p$. For $i\in I$ the
points $(i,n)$ form the *arm* $i$, which is ordered as the fence
$(i,0)<(i,1)>(i,2)<(i,3)>\cdots$.

A set $V$ is open if it is upward closed on each arm and, in case
$p\in V$, the set $B$ of all arm points outside $V$ is *small*. This means
that there is a set $C\subseteq I\times\mathbb N$ with
$\{n:(i,n)\in C\}\in\mathcal U$ for every $i\in I$ such that for every
$r\in\mathbb N$ only finitely many points of $B$ are within $r$ steps of
$C$ on their own arms.
These sets [form a topology](../../theorems/ultrafilter-fence-arms.md).

## Description

The space has the [fixed-point property](values/fixed-point-property.md).
Continuity at $p$ forces a map moving $p$ to take some far-out
point of one arm back towards its beginning. Order preservation
then gives a fixed point along that arm.

Every [compact subset is finite](values/anticompact.md).
The [star-finite refinement](values/strongly-paracompact.md)
uses distance from a set of points well inside a cover member at $p$.
The initial points of the arms together with $p$ form a
[closed Fortissimo subspace](../../theorems/ultrafilter-fence-fortissimo.md).
