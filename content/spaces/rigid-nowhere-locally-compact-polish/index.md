---
name: Rigid nowhere locally compact Polish space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.not_discreteTopology)"}
lean:
  type: TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space
  module: TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
forms:
  subject: the rigid nowhere locally compact Polish space
---
## Definition

The subspace of $\mathbb{N}^{\mathbb{N}} \times D$, where $D$ is the [rigid dendrite](../rigid-dendrite/index.md), obtained by deleting one point $(b_n, d_n)$ above each term of a countable dense sequence $(b_n)$ in Baire space $\mathbb{N}^{\mathbb{N}}$, with pairwise distinct second coordinates $d_n$ avoiding at least one point of $D$.

## Description

Deleting a countable set from a Polish space yields a $G_\delta$ subspace, hence a Polish space. The projection to Baire space is open, so the space is nowhere locally compact. Rigidity of the vertical fibers and Baire category force every homeomorphism to preserve vertical coordinates and hence to fix the dense sequence $(b_n)$ pointwise, showing that the space is rigid and non-discrete.
