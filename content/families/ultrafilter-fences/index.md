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
$\mathcal U$ on $\mathbb N$. Use the same ultrafilter on every arm.
Take one copy of the fence $0<1>2<3>\cdots$ for each $i\in I$
and add a point $p$.

An open set must be upward closed on each arm. If it contains $p$,
its omitted arm points $B$ must also satisfy the following condition.
There is a set $C\subseteq I\times\mathbb N$ with each section
$C_i\in\mathcal U$ such that for every $r\in\mathbb N$ only finitely
many points of $B$ are within $r$ steps of $C$ on their own arms.
See [the topology and the ideal of omitted sets](../../theorems/ultrafilter-fence-arms.md).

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
