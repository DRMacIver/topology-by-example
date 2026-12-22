---
name: Uniform ultrafilter bridge tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UniformBridgeTree
  module: TopologyByExample.Theorems.UniformBridgeProfile
forms:
  subject: the uniform ultrafilter bridge tree
---
## Definition

Let $I=\omega_1\times\mathbb N$, where $\omega_1$ is the first uncountable ordinal.
An *ultrafilter* on $I$ is a family of subsets closed under supersets and
finite intersections and containing exactly one of each set and its complement.
Fix such a family $\mathcal F$ containing every cocountable set and every
tail $\omega_1\times[n,\infty)$. These sets have the finite intersection
property since each tail is uncountable, so there is
[such an ultrafilter](../uniform-ultrafilter-omega1/index.md).
Call a set of indices *large* if it belongs to $\mathcal F$.

Take the [punctured Knaster–Kuratowski fan](../punctured-knaster-kuratowski-fan/index.md)
$Z$. On one leg over an endpoint of a deleted Cantor interval mark the foot $p$
and the point $q$ at height $1/4$.

Start with distinct vertices $a_i$ for $i\in I$, called *apexes*. For each vertex
$w$ just introduced and each $i\in I$, attach a copy of $Z$ by identifying $q$
with $a_i$. All its other points are new vertices, the *children* of $w$ in this
copy. Repeat through all finite stages. Write $r_{w,i}$ for the map from $Z$ to
the resulting set $X$ given by this attachment.

A set $U\subseteq X$ is open if every $r_{w,i}^{-1}(U)$ is open in $Z$ and
$$\{i\in I:r_{w,i}(p)\in U\} \in \mathcal F \qquad (w\in U).$$
These conditions hold for $\varnothing$ and $X$. They are preserved by unions
because supersets of large sets are large, and by finite intersections because
intersections of finitely many large sets are large.

## Description

The tree is [biconnected](biconnected.md) and has
[no countable dispersion set](has-countable-dispersion-set.md).
It is also [collectionwise normal](collectionwise-normal.md)
and [paracompact](paracompact.md). Its apexes form an
[uncountable closed discrete subspace](sigma-locally-finite-network.md).
