---
name: Rigid extension of the fan, earring and two surfaces
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RigidHomotopyExtension.Space
  module: TopologyByExample.Theorems.HomeomorphismGroups.Bundle08
forms:
  subject: the rigid extension of the fan, earring and two surfaces
---
## Definition

Let $X$ be the disjoint sum of the
[sequential fan](../sequential-fan/index.md),
[Hawaiian earring](../hawaiian-earring/index.md),
[integer-punctured plane](../integer-punctured-plane/index.md) and
[real projective plane](../real-projective-plane/index.md).
The four summands are nonempty separable Hausdorff spaces.

Apply the [rigid extension construction](../../theorems/rigid-retraction.md)
to $X$. For a fixed sequence $(d_n)$ with dense range in $X$, attach a
chain of length $n+1$ at $d_n$ for every $n\ge 0$. A set is open if
its trace on $X$ is open, it meets each chain in a final segment
possibly empty, and it contains the whole chain at $d_n$ whenever it
contains $d_n$.

## Description

The chain lengths force [rigidity](rigid.md). The fan witnesses
[failure of $\alpha_4$](alpha-4.md) and the earring witnesses
[failure of semilocal simple connectivity](semilocally-simply-connected.md).
The punctured plane gives an
[infinitely generated fundamental group](finitely-generated-fundamental-group.md)
and the projective plane contributes
[torsion to integral homology](torsion-free-homology.md).
