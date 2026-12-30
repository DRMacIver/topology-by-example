---
name: Extremally disconnected integer orbit
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ShiftOrbit.Space
  module: TopologyByExample.Spaces.ShiftOrbit
forms:
  subject: the extremally disconnected integer orbit
---
## Definition

Write $S=\mathbb N^{\mathbb Z}$ for a copy of
[Baire space](../baire-space/index.md). Let $T_k$ act by
$(T_kx)(j)=x(j+k)$. Let $\mathcal P$ be the countable set of
nonzero integer polynomials $P$ with $P(0)=0$.

Choose $x\in S$ with all shifts distinct such that
$$
\{(T_{P(n)}x)_{P\in\mathcal P}:n=0,1,2,\ldots\}
$$
is dense in $S^{\mathcal P}$. Such a choice is
[possible by Baire category](results/polynomial-tuples.md).

Enumerate the integer coordinates by the natural numbers and fix
a free ultrafilter $r$ on $\mathbb N$. Choose a
[shell ultrafilter](../../theorems/branch-shell-ultrafilters.md)
$p$ at $x$ with prescription $r$. Thus $p$ contains every residual
set and the unions of shells prescribed by $r$, and for each dense
open $D$ it contains an open $V$ with
$\overline V\subseteq D\cup\{x\}$.

The space $X$ has underlying set $\mathbb Z$. Its basic open sets
are
$$
U^*=\{k\in\mathbb Z:T_k^{-1}(U)\in p\},\qquad U\text{ open in }S.
$$
This is the [clopen lift](../../theorems/shift-orbit-topology.md)
of the orbit with its integer labels.

## Description

Translation is a homeomorphism. Every infinite arithmetic
progression is dense. In fact
[simultaneous translations at distinct nonzero speeds](results/progressions.md)
on a countable power have every forward orbit dense.
Yet [addition is nowhere jointly continuous](results/arithmetic.md).
Its graph is dense, as are the graphs of multiplication and
negation. The only [polynomial maps](results/polynomial-maps.md)
continuous at even one point are constants and translations.

This [countable](countable.md), [homogeneous](homogeneous.md)
space is [completely normal Hausdorff and K-analytic](results/profile.md).
It has a [countable π-base](countable-pi-weight.md),
[no isolated points](has-isolated-point.md) and no nontrivial
convergent sequence. No topological group structure is
[compatible with it](admits-topological-group-structure.md).
Every [bijection between discrete subspaces](results/discrete-extension.md)
extends to a homeomorphism of $X$.

In the [rigid trace construction](../../theorems/rigid-clopen-traces.md),
the ultrafilters were chosen to prohibit even local movement of
points. Here a single choice is transported along the orbit.
Varying that choice gives
[as many distinct homeomorphism types as there are topologies on the integers](../../theorems/prescribed-dense-group-orbits.md).
