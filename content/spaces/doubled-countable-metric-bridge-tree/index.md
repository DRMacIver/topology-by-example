---
name: "Doubled countable metric bridge tree"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamDoubled.DoubledCountableBridge.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamDoubled.DoubledCountableBridge.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamDoubled.DoubledCountableBridge.nontrivial}
lean:
  type: TopologyByExample.LiphamDoubled.DoubledCountableBridge
  module: TopologyByExample.Spaces.LiphamDoubledWitnesses
forms:
  subject: "the doubled countable metric bridge tree"
---
## Definition

Let $X$ be the
[countable metric bridge tree](../countable-metric-bridge-tree/index.md), let
$D \subseteq X$ be its countable set of apexes, and fix a point
$p \in X \setminus D$.

The space $Y$ has underlying set $X \cup \{p'\}$, where $p'$ is a new point. A
set $U \subseteq Y$ is open if $U \cap X$ is open in $X$ and, in case
$p' \in U$, there is an open neighbourhood $V$ of $p$ in $X$ with
$V \setminus \{p\} \subseteq U$. These sets form a topology.

The point $p$ is not isolated, since $X$ is a connected T₁ space with more than
one point. The two *sheets* $X$ and $X' = (X \setminus \{p\}) \cup \{p'\}$ are
open in $Y$, and each is homeomorphic to $X$. The map $\pi \colon Y \to X$ that
sends $p'$ to $p$ and fixes the other points is continuous and open, and each of
its fibres has at most two points. The sheet $X$ is dense in $Y$.

## Description

The space is [paracompact](paracompact.md), [first countable](first-countable.md)
and [biconnected](biconnected.md), with
[no dispersion point](has-dispersion-point.md) but a
[countable dispersion set](has-countable-dispersion-set.md). It is
[not Hausdorff](t2.md), [not Baire](baire.md) and
[not separable](separable.md).
