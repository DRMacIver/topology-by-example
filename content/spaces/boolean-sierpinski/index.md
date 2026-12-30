---
name: Clopen refinement of a Sierpiński set
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: TopologyByExample.BooleanSierpinski.nonempty required_pos_ch}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.BooleanSierpinski.nontrivial required_pos_ch}
lean:
  type: TopologyByExample.BooleanSierpinski.Example required_pos_ch
  module: TopologyByExample.Spaces.BooleanSierpinski.Profile
forms:
  subject: the clopen refinement of a Sierpiński set
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Use the
[sequence avoiding null sets](../sierpinski-density/results/null-avoidance.md)
underlying the [density refinement](../sierpinski-density/index.md).
Its range $S=\{x_\alpha:\alpha<\omega_1\}\subseteq(0,1)$ meets
every null set countably. More generally, for each $m\ge 1$ and
null $N\subseteq\mathbb R^m$, tuples of distinct $x_\alpha$ with
all indices sufficiently large avoid $N$.

Take the [measure refinement](../../theorems/measure-traces-closures.md)
of $S$. Fix an ultrafilter $q$ on the positive radii converging to zero.
For each $x\in S$ choose an ultrafilter $p_x$ on the real line
containing every set $U$ such that
$$
\lim_q\frac{\lambda^*([x-r,x+r]\setminus U)}{2r}=0,
$$
where $\lambda^*$ is Lebesgue outer measure.
[These ultrafilters exist](../../theorems/measure-traces-density.md).

Choose a measurable hull $P\supseteq S$ with
$\lambda(P)=\lambda^*(S)$. Retain the points
$X=\{x\in S:P\in p_x\}$, discarding
[at most countably many](cardinality-c.md). Take as a base
$$
U^*=\{x\in X:U\in p_x\}, \qquad U\subseteq\mathbb R
\text{ measurable}.
$$
The trace of the line is $X$, and finite intersections of traces
are traces of finite intersections.

## Description

This [extremally disconnected](extremally-disconnected.md)
[Hausdorff](submetrizable.md) space is [Baire](baire.md), while
[its square and every higher power are meagre](results/meagre-powers.md).
Yet every subspace of every finite power is
[Hurewicz](results/finite-powers.md), and even the countable power
is [hereditarily Lindelöf](results/countable-power.md).

The space is [hereditarily Lindelöf](hereditarily-lindelof.md)
and has a [clopen base](zero-dimensional.md), so it is
[hereditarily paracompact](../../theorems/hereditarily-lindelof-regular-implies-hereditarily-paracompact.md).
It has [countable spread](../../theorems/hereditarily-lindelof-implies-countable-spread.md),
hence [countable extent](../../theorems/countable-spread-implies-countable-extent.md).
Its [real projection](projectively-rothberger.md) rules out the
[Rothberger property](../../theorems/rothberger-implies-projectively-rothberger.md).

For these conclusions about the space itself, the
[existence of a Sierpiński set suffices](../../theorems/sierpinski-set-clopen-profile.md).
The stronger choice of $S$ under CH supplies the finite-power results.
