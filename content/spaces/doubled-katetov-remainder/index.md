---
name: Katětov extension of the natural numbers with doubled remainder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubledKatetovRemainder.Space
  module: TopologyByExample.Spaces.DoubledKatetovRemainder
forms:
  subject: the Katětov extension of the natural numbers with doubled remainder
---
## Definition

Take $D=\mathbb N$ and for each free [ultrafilter](../../glossary/filter-and-ultrafilter.md)
$q$ on $D$ adjoin a pair of distinct points $P_q=\{q_0,q_1\}$.
Here an ultrafilter is *free* if it contains every cofinite subset of $D$.
The points of $D$ are isolated. At both points of $P_q$ use the same
neighbourhood base
$$
\{P_q\cup A:A\in q\}.
$$
In other words, a set $U$ is open if and only if for each $q$ with
$U\cap P_q\ne\varnothing$ one has $P_q\subseteq U$ and $U\cap D\in q$.
These conditions are preserved by arbitrary unions and finite
intersections since each ultrafilter is closed under supersets and
finite intersections.

This amounts to replacing every point of the remainder of the
[Katětov extension](../../operators/katetov-extension.md) of discrete
$\mathbb N$ by two indistinguishable points. Indeed, in a discrete
space the open trace of an ultrafilter is the whole ultrafilter.

## Description

The [isolated points are dense](dense-isolated-points.md), and
the space is [locally countable](locally-countable.md). It has a
[σ-locally finite network](sigma-locally-finite-network.md) and hence
a [σ-locally finite $\pi$-base](../../theorems/dense-isolated-points-sigma-locally-finite-network-imply-sigma-locally-finite-pi-base.md).
Every [closed set is a $G_\delta$](gdelta-space.md), which gives
[countable metacompactness](../../theorems/gdelta-space-implies-countably-metacompact.md).

Sequences in $D$ [have cluster points](countably-pracompact.md).
The pairs also supply accumulation points for sets meeting the remainder,
giving [limit point compactness](limit-point-compact.md).
Countable pracompactness gives
[selective pseudocompactness](../../theorems/countably-pracompact-implies-selectively-pseudocompact.md),
then [feeble compactness](../../theorems/selectively-pseudocompact-implies-feebly-compact.md)
and [pseudocompactness](../../theorems/feebly-compact-implies-pseudocompact.md).

The closure of each open set is the inverse image of a clopen set
under the [projection onto $\beta\mathbb N$](results/projection.md),
so the space is [extremally disconnected](extremally-disconnected.md).
The same projection yields
[uncountably many clopen sets](countably-many-clopen-sets.md) and
rules out [functional countability](functionally-countable.md).
Pseudocompactness gives
[projective σ-compactness](../../theorems/pseudocompact-implies-projectively-sigma-compact.md),
so the [projective Rothberger property would force functional countability](../../theorems/projectively-sigma-compact-projectively-rothberger-implies-functionally-countable.md).
Thus the space fails the projective Rothberger property.
