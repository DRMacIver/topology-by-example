---
name: "Single ultrafilter space"
aliases: [single ultrafilter topology, '$\mathbb{N} \cup \{F\}$']
cross_ids:
  steen-seebach: [114]
  pi-base: S000111
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.SingleUltrafilter.not_weaklyLocallyCompactSpace_hyperfilter)"}
lean:
  type: "TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)"
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
references:
  - {source: steen-seebach-2e, locator: "Example 114, pp. 136–137", note: "on the positive integers, for a nonprincipal ultrafilter"}
forms:
  subject: the single ultrafilter space
---
## Definition

An *ultrafilter* on $\mathbb{N}$ is a family $F$ of subsets of $\mathbb{N}$
that does not contain $\emptyset$, contains every superset of each of its
members and the intersection of any two of its members, and contains, for every
$A \subseteq \mathbb{N}$, either $A$ or $\mathbb{N} \setminus A$. It is *free*
if it contains no finite set. Equivalently, it contains every set with finite
complement: it contains a set or its complement, and a finite set and its
complement cannot both belong to it, since their intersection is empty. Free ultrafilters exist: by Zorn's lemma the family of sets with
finite complement is contained in a maximal family that does not contain
$\emptyset$ and is closed under supersets and pairwise intersections, and such
a maximal family is an ultrafilter.

Fix a free ultrafilter $F$ on $\mathbb{N}$, and a point $p \notin \mathbb{N}$.
Let $X = \mathbb{N} \cup \{p\}$. A set $U \subseteq X$ is open if $p \notin U$,
or if $p \in U$ and $U \cap \mathbb{N} \in F$.

This is a topology: the condition on a set containing $p$ is preserved by
supersets, so by arbitrary unions, and by finite intersections, since $F$ is
closed under pairwise intersections and contains $\mathbb{N}$.

Every natural number is isolated, and the neighbourhoods of $p$ are the sets
$A \cup \{p\}$ and their supersets, for $A \in F$. In particular, a set
$C \subseteq X$ whose trace $C \cap \mathbb{N}$ is not in $F$ is closed: its
complement has trace $\mathbb{N} \setminus (C \cap \mathbb{N})$, which is in
$F$.

The topology is defined from $F$, but every statement on this page holds for every free
ultrafilter $F$.

## Description

The space is [countable](countable.md) and [almost discrete](almost-discrete.md): $p$ is its only
non-isolated point. It is the subspace of the
[Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md)
formed by the principal ultrafilters and the single free ultrafilter $F$
([proof](results/subspace-of-beta-n.md)). It is
[totally separated](totally-separated.md) and
[extremally disconnected](extremally-disconnected.md), and
[every compact subset is finite](anticompact.md), so it is
[not weakly locally compact](weakly-locally-compact.md) at $p$. It is Hausdorff, since
[totally separated spaces are Hausdorff](../../theorems/totally-separated-implies-t2.md), and
[extremally disconnected Hausdorff spaces are sequentially discrete](../../theorems/extremally-disconnected-t2-implies-sequentially-discrete.md),
so no sequence of natural numbers converges to $p$, although $p$ lies in the
closure of $\mathbb{N}$.
