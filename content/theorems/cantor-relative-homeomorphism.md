---
name: Extending a homeomorphism while matching countable dense sets
kind: general
status: lean
lean: TopologyByExample.Conj5CantorHomeomorph.exists_relative_homeomorph
concerns:
  properties: [compact, t2, zero-dimensional, second-countable, has-isolated-point]
  spaces: [cantor-set]
---
## Statement

Let $X$ and $Y$ be nonempty [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) [second countable](../properties/second-countable.md)
[zero-dimensional](../properties/zero-dimensional.md) spaces without
[isolated points](../properties/has-isolated-point.md). Fix countable dense
sets $D\subseteq X$ and $E\subseteq Y$. Suppose $A\subseteq X$ and
$B\subseteq Y$ are closed and nowhere dense. Every homeomorphism
$h:A\to B$ satisfying $h(A\cap D)=B\cap E$ extends to a homeomorphism
$X\to Y$ carrying $D$ onto $E$.

## Proof

Enumerate both dense sets and choose countable clopen bases on both sides.
Construct matched finite clopen partitions, starting with the two spaces as
single cells. At every stage the prescribed homeomorphism must match the
traces of corresponding cells on its domain and range.

Alternately take the first unmatched point of $D$ or of $E$ and match it to
an unused point of the other dense set in the corresponding cell, outside
the prescribed closed set. Such points exist by nowhere density and absence
of isolated points. Extend the prescription by this pair. The new point is
isolated in the enlarged domain and likewise in the enlarged range, so the
prescription is still a homeomorphism between closed nowhere dense sets.

Refine the partitions so that the next basic clopen on each side is a
union of cells. Within each matched pair of cells, first cut by these
clopens. Transfer the cuts of the prescribed sets by the homeomorphism to
get a common finite clopen partition of their traces. Around the resulting
nonempty trace pieces take disjoint clopen neighbourhoods within the
corresponding cuts, leaving a nonempty clopen remainder on each side.
Indeed, reserve a point off the prescribed set and use compactness and the
clopen base to separate each piece from the others and the reserved point.
Match the neighbourhoods by their traces. Partition the remainders along
the cuts and split further to equalise the numbers of nonempty parts,
which is possible since there are no isolated points. Match these parts
arbitrarily.

Nested cells determine unique points by compactness and the basis
requirements. The matching therefore defines inverse bijections, continuous
in both directions because corresponding basic clopens are unions of
matched cells. The construction retains every prescription and eventually
matches every point of both dense sets. $\blacksquare$
