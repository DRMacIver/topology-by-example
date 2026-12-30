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
a [free ultrafilter](../../glossary/filter-and-ultrafilter.md) $r$ on
$\mathbb N$. Choose an ultrafilter $p$ on $S$ with the three properties
of the [shell theorem](../../theorems/branch-shell-ultrafilters.md)
for $x$ and $r$. In particular $p$ converges to $x$ and contains every
residual set.

The space $X$ has underlying set $\mathbb Z$. Its basic open sets
are
$$
U^*=\{k\in\mathbb Z:T_k^{-1}(U)\in p\},\qquad U\text{ open in }S.
$$
This is the [clopen lift](../../theorems/shift-orbit-topology.md)
of the orbit with its integer labels.

## Description

Every translation is a homeomorphism, and every infinite arithmetic
progression is dense. In fact a
[product of translations at distinct nonzero speeds](results/progressions.md)
has every forward orbit dense.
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
Varying the ultrafilter $r$ gives
[$2^{2^{\aleph_0}}$ spaces](../../theorems/ordered-shift-orbit-family.md)
on the same orbit, no two of which have a
[common nondiscrete subspace](../../theorems/shift-orbit-finite-powers.md).
There are [no more topologies than this](../../theorems/prescribed-dense-group-orbits.md)
on the integers.
