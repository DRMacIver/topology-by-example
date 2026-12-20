---
name: "Doubled uniform ultrafilter bridge tree"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamDoubled.DoubledUniformBridge.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamDoubled.DoubledUniformBridge.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamDoubled.DoubledUniformBridge.nontrivial}
lean:
  type: TopologyByExample.LiphamDoubled.DoubledUniformBridge
  module: TopologyByExample.Spaces.LiphamDoubledWitnesses
forms:
  subject: "the doubled uniform ultrafilter bridge tree"
---
## Definition

Let $X$ be the
[uniform bridge tree](../uniform-bridge-tree/index.md), with apexes indexed by
$\omega_1 \times \mathbb{N}$, and fix a point $p$ of $X$ that is not an apex.
The space $X$ is Hausdorff: a single point has a closed preimage in every
attached fan and its complement contains all but at most one foot at each
vertex, so points are closed, and $X$ is
[normal](../uniform-bridge-tree/collectionwise-normal.md).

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

The space is [paracompact](paracompact.md) and [biconnected](biconnected.md). It
has [no dispersion point](has-dispersion-point.md), and not even a
[countable dispersion set](has-countable-dispersion-set.md). It is
[not Hausdorff](t2.md), [not first countable](first-countable.md),
[not Baire](baire.md) and [not separable](separable.md).
