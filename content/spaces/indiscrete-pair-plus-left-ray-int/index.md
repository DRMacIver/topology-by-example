---
name: Indiscrete pair plus left-ray integers
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.IndiscretePairPlusLeftRayInt.Space
  module: TopologyByExample.Spaces.NonHausdorffCounterexamples
forms:
  subject: the indiscrete pair plus the left-ray integers
---
## Definition

Take the disjoint union of the two-point indiscrete space $\{a, b\}$ and the
integers $\mathbb{Z}$ endowed with the left-ray topology, in which a subset
$U \subseteq \mathbb{Z}$ is open if and only if it is downward closed
($m \in U$ and $k \le m$ imply $k \in U$).

## Description

This [countable](countable.md), [infinite](finite.md), [disconnected](connected.md)
space fails to be [$T_0$](t0.md) because $a$ and $b$ are topologically
indistinguishable. Every autohomeomorphism must preserve the indiscrete pair
$\{a, b\}$ and act on $\mathbb{Z}$ as an order automorphism — hence a
translation $m \mapsto m + c$ — so the autohomeomorphism group is isomorphic
to $(\mathbb{Z}/2\mathbb{Z}) \times \mathbb{Z}$ and is therefore
[countable](countable-homeomorphism-group.md).
