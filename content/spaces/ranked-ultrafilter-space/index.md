---
name: The ranked ultrafilter space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SpreadClosure.Ranked.Space
  module: TopologyByExample.Spaces.SpreadClosure.RankedValues
forms:
  subject: the ranked ultrafilter space
---
## Definition

Let $X$ be a [dense subspace](../../theorems/spread-functions-continuum-labels.md)
of the [Iliadis absolute](../../operators/iliadis-absolute.md) of
the Cantor space, of size $\mathfrak c$. Fix a function from $X$ to a
set of $\mathfrak c$ labels such that every infinite subset of $X$ has
an accumulation point in $X$ with each label.

A request consists of an injective sequence $s$ in $X$ and a colour
$i\in\mathbb N$. Reserve distinct labels for all triples
$(s,i,\alpha)$ with $\alpha<\omega_1$, leaving $\mathfrak c$ further
labels. This is possible since $\mathfrak c^{\aleph_0}=\mathfrak c$.
A point with label $(s,i,\alpha)$ has rank $\alpha$ and colour $i$.
All remaining points are uncoloured and have rank zero. Write $H_i$
for the class of colour $i$ and $D$ for the uncoloured set.

For each sequence $s$ choose a countable ordinal $\alpha_s$ strictly
above the ranks of all its terms. A request $(s,i)$ is *allowed* if
the range of $s$ meets each $H_j$ for $j\ne i$ only finitely often.
For each allowed request choose an accumulation point $x$ of the
range of $s$ with label $(s,i,\alpha_s)$. The labels ensure that no
point is chosen twice. Assign to $x$ an [ultrafilter](../../glossary/filter-and-ultrafilter.md) $\mathcal U_x$
containing the range of $s$ and converging to $x$ in $X$. Every
point never chosen gets the principal ultrafilter at itself.

In the final topology $U$ is open if $U\in\mathcal U_x$ for every
$x\in U$. This refines the topology of $X$, since each $\mathcal U_x$
converges to $x$ in $X$.

## Description

The space is simultaneously [scattered](scattered.md),
[locally countable](locally-countable.md) and
[countably compact](countably-compact.md). Countable neighbourhoods
give [countable tightness](../../properties/countable-tightness.md). A [compact](../../properties/compact.md) subset stays compact in $X$,
so it is [finite](../../theorems/small-subspaces-anticompact-extremally-disconnected.md).

The closed colour classes [cannot be separated](results/closed-colours.md).
Thus the space is not [normal](../../properties/normal.md), and in particular not
[strongly collectionwise normal](../../properties/strongly-collectionwise-normal.md). They also force
[infinite covering dimension](finite-dimensional.md).
