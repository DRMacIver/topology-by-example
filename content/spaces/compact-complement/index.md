---
name: "Compact complement topology"
aliases: [compact complement topology on the real line]
cross_ids:
  steen-seebach: [22]
  pi-base: S000019
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CompactComplement"
  module: TopologyByExample.Spaces.CompactComplement
references:
  - {source: steen-seebach-2e, locator: "Example 22, p. 51", note: "definition"}
forms:
  subject: the compact complement topology
---
## Definition

The **compact complement topology** on the real line $\mathbb{R}$ has as open sets
$\emptyset$ and the complements $\mathbb{R} \setminus K$ of the sets $K$ that are
compact in the Euclidean topology. This is a topology: the complement of an
intersection of two such sets is the union of two compact sets, and a union of
such sets is empty or has as complement a set that is closed in the Euclidean
topology and contained in a compact set, hence compact.

## Description

[The closed sets are $\mathbb{R}$ and the Euclidean compact sets](results/closed-sets.md),
so the topology is coarser than the Euclidean topology and every point is closed:
the space is [T₁](t1.md). A nonempty open set contains all numbers of large absolute
value, so any two nonempty open sets meet and the space is
[hyperconnected](hyperconnected.md). In particular it is not Hausdorff. The space
is [compact](compact.md): one member of an open cover misses only a Euclidean
compact set, which finitely many further members cover. The complements of the sets
$[-n, p] \cup [q, n]$ with $p, q$ rational form a countable base, so the space is
[second countable](second-countable.md).

Numbers of large absolute value lie in every nonempty open set, so
[a sequence that eventually leaves every bounded set converges to every point](results/sequences-tending-to-infinity.md).
A path can therefore run off to infinity in finite time, and
[every nonempty open set is path connected](results/open-sets-path-connected.md);
in fact, the space is [locally injectively path connected](locally-injectively-path-connected.md) (and hence locally path connected).

The closures of two distinct points are the points themselves, so the space is
[not ultraconnected](ultraconnected.md). Being hyperconnected, it is strongly connected, since
[hyperconnected spaces are strongly connected](../../theorems/hyperconnected-implies-strongly-connected.md),
so it is not normal, since
[normal strongly connected spaces are ultraconnected](../../theorems/normal-strongly-connected-implies-ultraconnected.md).
The space is the union of the closed sets $[-n, n]$, none of which contains a
nonempty open set, so it is [not of second category](second-category.md).
