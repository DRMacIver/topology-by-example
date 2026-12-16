---
name: "Free ultrafilter topology"
aliases: [free ultrafilter topology on ℕ]
cross_ids:
  pi-base: S000145
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter)"}
lean:
  type: "TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)"
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
forms:
  subject: the free ultrafilter topology
---
## Definition

An *ultrafilter* on $\mathbb{N}$ is a family $F$ of subsets of $\mathbb{N}$
that does not contain $\emptyset$, contains every superset of each of its
members and the intersection of any two of its members, and contains, for every
$A \subseteq \mathbb{N}$, either $A$ or $\mathbb{N} \setminus A$. It is *free*
if it contains no finite set. Equivalently, it contains every set with finite
complement: it contains a set or its complement, and a finite set and its
complement cannot both belong to it, since their intersection is empty. Free
ultrafilters exist: by Zorn's lemma the family of sets with finite complement
is contained in a maximal family that does not contain $\emptyset$ and is
closed under supersets and pairwise intersections, and such a maximal family is
an ultrafilter.

Fix a free ultrafilter $F$ on $\mathbb{N}$. The *free ultrafilter topology* on
$X = \mathbb{N}$ has as its open sets the members of $F$ together with
$\emptyset$.

This is a topology. It contains $\mathbb{N}$ and $\emptyset$. The intersection
of two open sets is empty or the intersection of two members of $F$, which is
in $F$. A union of open sets is empty if all of them are, and otherwise
contains a member of $F$, so it is in $F$.

So the nonempty open sets are exactly the members of $F$, the neighbourhoods
of a point $x$ are the members of $F$ that contain $x$, and the closed sets are
$\mathbb{N}$ and the sets not in $F$.

The topology is defined from $F$, but every statement on this page holds for every free
ultrafilter $F$.

## Description

Any two nonempty open sets meet, since $F$ is closed under intersections and
does not contain $\emptyset$, so the space is
[hyperconnected](hyperconnected.md); and it is [T₁](t1.md), since the
complement of a point is in $F$. It is [countable](countable.md), and
[every compact subset is finite](anticompact.md), so the space is
[not weakly locally compact](weakly-locally-compact.md). Since
[anticompact T₁ spaces are sequentially discrete](../../theorems/anticompact-t1-implies-sequentially-discrete.md),
a sequence converges only if it is eventually constant.
