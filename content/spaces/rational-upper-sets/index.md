---
name: Rational numbers with the topology of upper sets
aliases: [Alexandrov topology of the rational numbers]
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.RationalUpperSets
  module: TopologyByExample.Spaces.RationalUpperSets
forms:
  subject: the rational numbers with the topology of upper sets
---
## Definition

Let $X=\mathbb{Q}$ with its usual order. A subset of $X$ is open if it contains, with each point $x$,
every $y\ge x$. So the open sets are $\emptyset$, $\mathbb{Q}$, and the sets $\{x:x\ge r\}$ and
$\{x:x>r\}$ for real numbers $r$.

## Description

The space is [T₀](t0.md), [Alexandrov](alexandrov.md) and
[hereditarily connected](hereditarily-connected.md), so its homeomorphisms are the
[automorphisms of the order](../../theorems/alexandrov-chain-linear-order.md). It is
[homogeneous](homogeneous.md), and its homeomorphism group is
[not abelian](abelian-homeomorphism-group.md). No point has an immediate predecessor, so the
topology is [not the Scott topology](scott.md).
