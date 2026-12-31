---
name: 'A countably compact Fréchet Boolean group with $\alpha_2$ but without $\alpha_{1.5}$'
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.Alpha.CompactRamsey.System.nontrivial
    lean_proof: TopologyByExample.Alpha.CompactRamsey.System.nontrivial (TopologyByExample.Alpha.CompactRamsey.diagonalSystem required_pos_ch)
lean:
  type: TopologyByExample.Alpha.CompactRamsey.DiagonalCarrier required_pos_ch
  module: TopologyByExample.Spaces.AlphaTwoAdjacent
forms:
  subject: the countably compact Fréchet Boolean group with the diagonal selection
---
## Definition

Assume [CH](../../axioms/ch.md). Let $F=\mathbb Z/2\mathbb Z$ be
discrete and $D=\mathbb N\times\mathbb N$. Put $K=F^D$ and
$Y=F^{\omega_1}$ with their product topologies. Write $e_t$ for
the vector in $K$ with one at $t$ and zero elsewhere, and
$R_i=\{e_{(i,j)}:j\in\mathbb N\}$.

A character is a homomorphism $K\to F$. A mask is a continuous
character. Choose characters $\chi_\alpha$ by the
[diagonal construction](results/construction.md). Put
$$
 G=\{(x,y)\in K\times Y:\{\alpha:y(\alpha)\ne\chi_\alpha(x)\}
                    \text{ is countable}\}
$$
with the subspace topology. Write $g(x)=(x,(\chi_\alpha(x))_\alpha)$
for the exact graph point.

## Description

This group uses the same ambient product and countable corrections
as the [countably compact Ramsey group](../countably-compact-ramsey-group/index.md).
Here a [selection of columns](results/columns.md) takes in every row
and leaves enough characters to rule out almost complete coverage of
infinitely many basis rows.

The group is [separable](separable.md),
[sequentially compact](sequentially-compact.md), hence
[countably compact](../../theorems/sequentially-compact-implies-countably-compact.md),
and [Fréchet–Urysohn](frechet-urysohn.md). It has
[$\alpha_2$](alpha-2.md) and the [Ramsey property](results/ramsey.md).
The disjoint rows $g(R_i)$ witness
[failure of $\alpha_{1.5}$](alpha-1-5.md).
