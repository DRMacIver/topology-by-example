---
name: Measure refinement of the open unit interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MeasureInterval.Example
  module: TopologyByExample.Spaces.MeasureInterval
forms:
  subject: the measure refinement of the open unit interval
references:
  - {source: tall-1976-density-topology, locator: "Theorem 2.10, p. 277", note: "reports Scheinberg's extremally disconnected enlargement of the density topology"}
---
## Definition

On $X=(0,1)$ fix an ultrafilter $q$ on the positive radii converging
to zero. For each $x\in X$ choose an ultrafilter $p_x$ on the real
line containing all sets $U$ such that
$$
\lim_q\frac{\lambda^*([x-r,x+r]\setminus U)}{2r}=0,
$$
where $\lambda^*$ is Lebesgue outer measure. The
[point ultrafilter construction](../../theorems/measure-traces-density.md)
gives such choices.

Take as a base the *traces*
$$
U^*=\{x\in X:U\in p_x\},\qquad U\subseteq\mathbb R\text{ Borel}.
$$
The trace of the whole line is $X$ and finite intersections of traces
are traces of finite intersections. Null changes to $U$ do not change
$U^*$, so Lebesgue measurable sets $U$ give the same base.
This is the [measure refinement](../../theorems/measure-traces-closures.md)
of $(0,1)$. No point is lost, since $(0,1)$ is a Euclidean
neighbourhood of each $x\in X$ and therefore belongs to $p_x$.

## Description

The [meagre subsets](results/meagre-sets.md) of $X$ are exactly the
Lebesgue null sets, and the [dense subsets](results/dense-sets.md)
are the sets of full outer measure. The [Borel sets](results/borel-sets.md)
are precisely the Lebesgue measurable sets. These are also
[exactly the strongly Choquet subspaces](results/borel-sets.md), although
[every subspace is Baire](completely-baire.md).

The space is [extremally disconnected](extremally-disconnected.md)
and [submetrizable](submetrizable.md).
[Every power](results/powers.md) satisfies the countable chain
condition. Yet every nonempty open set contains a
[closed discrete set of size $\mathfrak c$](closed-discrete-continuum.md),
and [no nonempty open subspace is normal](normal.md).

Whether $X$ has a dense Lindelöf subspace is
[equivalent to the existence of a Sierpiński set](results/dense-lindelof.md).
The [density and category invariants](results/cardinal-numbers.md)
are determined by the null ideal on the real line.
