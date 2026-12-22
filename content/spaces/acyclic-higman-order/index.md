---
name: The 84-point acyclic space with Higman fundamental group
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.FinitePoset.Pi1Cert.Examples.acyclic84_pathConnectedSpace
    lean_proof: TopologyByExample.FinitePoset.Pi1Cert.Examples.acyclic84_pathConnectedSpace.nonempty
lean:
  type: TopologyByExample.FinitePoset.Pi1Cert.Examples.acyclic84Code.Space
  module: TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart03
forms:
  subject: the 84-point acyclic space with Higman fundamental group
---
## Definition

On $\{0,\ldots,83\}$ take the order specified by the
[table of immediate predecessors](../higman-order-complex/index.md).
Give the set the upper-set topology. A set $U$ is open if and only if
$x\in U$ and $x\le y$ imply $y\in U$. Arbitrary unions and intersections
of upper sets are upper sets.

## Description

The space is [rigid](rigid.md) and [acyclic](acyclic.md). It has a
[nonabelian fundamental group](abelian-fundamental-group.md).
