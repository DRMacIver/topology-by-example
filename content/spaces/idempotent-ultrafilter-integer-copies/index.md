---
name: "Idempotent ultrafilter topology on copies of the integers"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamUltrafilter.UltrafilterCopies.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamUltrafilter.UltrafilterCopies.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamUltrafilter.UltrafilterCopies.nontrivial}
lean:
  type: TopologyByExample.LiphamUltrafilter.UltrafilterCopies
  module: TopologyByExample.Spaces.LiphamUltrafilter
forms:
  subject: "the idempotent ultrafilter topology on copies of the integers"
---
## Definition

An *ultrafilter* on a set is a family of subsets, closed under supersets and
finite intersections, that contains exactly one of each subset and its
complement; it is *free* if it contains no finite set. For ultrafilters on
$\mathbb{Z}$ the sum is defined by
$$
A \in p + p' \iff \{x : \{y : x + y \in A\} \in p'\} \in p .
$$
Fix a free ultrafilter $p$ on $\mathbb{Z}$ with $p + p = p$. Such *idempotent*
ultrafilters exist by the Ellis–Numakura lemma, applied to the compact semigroup
of free ultrafilters on $\mathbb{Z}$.

Let $J = \mathbb{N} \sqcup \mathbb{R}$, let $X = J \times \mathbb{Z}$, and call
$\{i\} \times \mathbb{Z}$ the *copy* with index $i$. Write
$z + y = (i, x + y)$ for $z = (i, x)$. Say that $U \subseteq X$ is
*translation-open* if $\{y : z + y \in U\} \in p$ for every $z \in U$. Fix a
free ultrafilter $q$ on $\mathbb{N}$ and define an ultrafilter $F$ on $X$ by
$$
S \in F \iff \{n \in \mathbb{N} : \{x : (n, x) \in S\} \in p\} \in q .
$$
The open sets of $X$ are the empty set and the translation-open sets that belong
to $F$. These form a topology.

Three facts are used throughout.

*Stars.* For $S \in F$ let
$S^{*} = \{z \in S : \{y : z + y \in S\} \in p\}$. Since $p + p = p$, every
$A \in p$ satisfies $\{y \in A : \{w : y + w \in A\} \in p\} \in p$. This shows
that $S^{*}$ is translation-open and that $S^{*} \in F$. So every member of $F$
contains a nonempty open set.

*Any two nonempty open sets meet*, because both belong to $F$.

*Residues.* For $n \ge 1$ the ultrafilter $p$ contains $n\mathbb{Z}$, since its
image in $\mathbb{Z}/n\mathbb{Z}$ is an ultrafilter $c$, that is, a point, with
$c + c = c$.

## Description

The space is a [homogeneous](homogeneous.md), [T₁](t1.md),
[locally connected](locally-connected.md) and [biconnected](biconnected.md)
space with [no dispersion point](has-dispersion-point.md), in which any two
nonempty open sets meet. It is [separable](separable.md) and
[has a countable dispersion set](has-countable-dispersion-set.md), but it is
[not Hausdorff](t2.md), [not Baire](baire.md), [not Lindelöf](lindelof.md) and
[not first countable](first-countable.md).
