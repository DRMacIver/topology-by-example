---
name: "Doubled Cantor tree metric amalgam"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamDoubled.DoubledAmalgam.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamDoubled.DoubledAmalgam.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamDoubled.DoubledAmalgam.nontrivial}
lean:
  type: TopologyByExample.LiphamDoubled.DoubledAmalgam
  module: TopologyByExample.Spaces.LiphamDoubledWitnesses
forms:
  subject: "the doubled Cantor tree metric amalgam"
---
## Definition

Let $X$ be the
[Cantor tree metric amalgam](../cantor-tree-metric-amalgam/index.md), let
$D \subseteq X$ be its countable core, and fix a point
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

Doubling a point of the completely metrizable amalgam gives a
[paracompact](paracompact.md), [first countable](first-countable.md) and
[Baire](baire.md) space that is [biconnected](biconnected.md) and
[not separable](separable.md), with [no dispersion point](has-dispersion-point.md)
but a [countable dispersion set](has-countable-dispersion-set.md). It is
[not Hausdorff](t2.md).
