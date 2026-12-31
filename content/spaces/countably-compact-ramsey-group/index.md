---
name: A countably compact Fréchet Boolean group with the Ramsey property
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.Alpha.CompactRamsey.System.nontrivial
    lean_proof: TopologyByExample.Alpha.CompactRamsey.System.nontrivial (TopologyByExample.Alpha.CompactRamsey.system required_pos_ch)
lean:
  type: TopologyByExample.Alpha.CompactRamsey.Carrier required_pos_ch
  module: TopologyByExample.Spaces.AlphaTwoCompact
forms:
  subject: the countably compact Fréchet Boolean group with the Ramsey property
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Write
$D=\mathbb N\times\mathbb N$ and let $F=\mathbb Z/2\mathbb Z$ be discrete.
Use the product topologies on $K=F^D$ and $Y=F^{\omega_1}$.

A *character* of $K$ is a homomorphism to $F$, and a *mask* is a
continuous character. Write $e_t\in K$ for the vector with a one at
$t$ and zero elsewhere and $R_i=\{e_{(i,j)}:j\in\mathbb N\}$.

Choose the family of characters $(\chi_\alpha)_{\alpha<\omega_1}$
by the [recursion on countable ordinals](results/construction.md).
Give the following subgroup of $K\times Y$ the subspace topology.
$$
 G=\{(x,y):\{\alpha:y(\alpha)\ne\chi_\alpha(x)\}
                    \text{ is countable}\}.
$$
Thus we take the graph of the characters and allow changes in any
countable set of second coordinates. Write
$g(x)=(x,(\chi_\alpha(x))_{\alpha<\omega_1})$ for a point of the
unchanged graph.

## Description

The group is [separable](separable.md),
[sequentially compact](sequentially-compact.md) and hence
[countably compact](../../theorems/sequentially-compact-implies-countably-compact.md).
It is [Fréchet–Urysohn](frechet-urysohn.md) and has the
[Ramsey property](results/ramsey.md), so it has
[$\alpha_3$](alpha-3.md). The graph images of the rows $R_i$
witness [failure of $\alpha_2$](alpha-2.md).
