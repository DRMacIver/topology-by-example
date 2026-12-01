---
name: Knaster–Kuratowski fan with an attached open point
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.PointAttachment.point TopologyByExample.KnasterKuratowski.apexPt⟩"}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal TopologyByExample.AttachedDispersionFan.not_t1Space"}
lean:
  type: TopologyByExample.AttachedDispersionFan
  module: TopologyByExample.Spaces.AttachedDispersionFan
forms:
  subject: the Knaster–Kuratowski fan with an attached open point
---
## Definition

Let $K$ be the [Knaster–Kuratowski fan](../knaster-kuratowski-fan/index.md), with apex $p$, and let $S=\{0,1\}$ be the Sierpiński space with open singleton $\{1\}$. Give
$$A=(K\times\{0\})\cup\{(p,1)\}$$
the subspace topology inherited from $K\times S$.

The added point $(p,1)$ is open. Every neighbourhood of $(p,0)$ contains it. Projection onto $K$ is a continuous retraction, with section $x\mapsto(x,0)$.

## Description

The old apex is a [dispersion point](has-dispersion-point.md). The space is [completely normal](completely-normal.md) and [paracompact](paracompact.md), but is [not T₁](t1.md), [not path connected](path-connected.md), and [not strongly connected](strongly-connected.md).
