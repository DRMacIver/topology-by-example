---
name: Ordered pair extension of Cantor space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OrderedCantorPairs.Model
  module: TopologyByExample.Spaces.OrderedCantorPairs
forms:
  subject: the ordered pair extension of Cantor space
---
## Definition

Write $C=\{0,1\}^{\mathbb N}$ for [Cantor space](../cantor-set/index.md).
Keep $C$ open and for each ordered pair of distinct $a,b\in C$ add
a point $p_{ab}$. A basic neighbourhood of $p_{ab}$ consists of that
point and the set $U\setminus\{a,b\}$ for some open $U\subseteq C$
containing both $a$ and $b$. This is the
[ordered pair extension](../../theorems/ordered-pair-extension.md)
of $C$.

## Description

Every point has an [open neighbourhood homeomorphic to Cantor space](results/charts.md).
Globally, $a$ and $b$ are each inseparable from $p_{ab}$, so every
continuous map to a Hausdorff space is [constant](strongly-connected.md).
Yet every compact connected subspace is a [singleton or empty](punctiform.md).

There are [two homeomorphism orbits](results/orbits.md). The old
points form a dense open Cantor space and the new ones form a
[closed discrete](closed-discrete-continuum.md) set.
One can make a [homogeneous space](../cantor-pair-layer/index.md)
from a countably supported power by requiring infinitely many new entries.
