---
name: Binary tree with ordinal tips
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OrdinalTipTree.Space
  module: TopologyByExample.Spaces.OrdinalTipTree.Profile
forms:
  subject: the binary tree with ordinal tips
---
## Definition

Fix an injection $i:\omega_1\to 2^{\mathbb N}$ from the
[countable ordinals](../omega-one/index.md) into Cantor space.
No continuity is required. Take a ray $R_\alpha:[0,1]\to X$ for
each $\alpha<\omega_1$. Identify two ray points of the same height
$t$ exactly when their codes agree at every $n$ with $1-2^{-n}<t$.
Points of different heights are distinct.

Write $E(\alpha)=R_\alpha(1)$ for the tips. A subset $U$ of $X$ is
open precisely when $R_\alpha^{-1}(U)$ is open in $[0,1]$ for
every $\alpha$ and $E^{-1}(U)$ is open in the order topology of
$\omega_1$. Thus the topology is final for all the rays and $E$.

## Description

The rays have a common root. They split at heights tending to one.
Below height one each level is finite, while the
[tips](results/closed-tips.md) form a closed copy of $\omega_1$.
The tree has a [countable dispersion set](has-countable-dispersion-set.md)
and is [strongly KC](strongly-kc.md), and the tips rule out the
[D-space property](van-douwen-d-space.md).

[Radial contraction](results/radial-homotopies.md) works after
precomposition with every map from a locally connected first-countable
space. Thus the tree is [weakly contractible](weakly-contractible.md),
hence [simply connected](../../theorems/weakly-contractible-implies-simply-connected.md).
A [global contraction](contractible.md) would have to move a whole
tail of the tips at once, which is impossible. So the tree is weakly
contractible but not contractible.
