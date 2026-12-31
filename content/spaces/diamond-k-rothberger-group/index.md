---
name: 'A separable $k$-Rothberger Boolean group without $\alpha_1$'
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.Alpha.DiamondGroup.nontrivial
    lean_proof: TopologyByExample.Alpha.DiamondGroup.nontrivial required_pos_diamond
lean:
  type: TopologyByExample.Alpha.DiamondGroup.Carrier required_pos_diamond
  module: TopologyByExample.Spaces.AlphaTwoDiamond
forms:
  subject: 'the $k$-Rothberger Boolean group constructed under diamond'
---
## Definition

Assume [diamond](../../axioms/diamond.md). Let $F=\mathbb Z/2\mathbb Z$
be discrete and put $P=F^{\mathbb N}$ with the product topology.
Use disjoint unions for the row and column indices
$$
 R=\mathbb N\sqcup\omega_1,\qquad
 J=(\mathbb N\times\mathbb N)\sqcup(\omega_1\times\mathbb N).
$$

Choose a matrix of continuous homomorphisms $M_{rj}:P\to F$ by the
[recursion on the countable ordinals](results/construction.md).
Write $M_r:P\to F^J$ for the row map with coordinates $M_{rj}$.
Give the following subgroup of $F^J$ the subspace topology.
$$
 G=\sum_{r\in R}M_r[P].
$$
Only finite sums are taken. A *code* is a finite list of pairs
$(r,p)\in R\times P$ representing the sum of the corresponding
values $M_r(p)$. A *block* is a subgroup
$K_E=\sum_{r\in E}M_r[P]$ for finite $E\subseteq R$.
Each block is compact as a continuous image of the compact space $P^E$.

Write $u_k$ for the $k$th unit vector of $P$. The initial rows
$n\in\mathbb N$ have $M_n(p)(i,j)=p(j)$ for $i=n$ and zero
otherwise on the initial columns. The points $e_{nk}=M_n(u_k)$ are
therefore distinct.

## Description

This [separable](separable.md), [precompact](results/precompact.md)
[Boolean topological group](admits-topological-group-structure.md)
is [strictly Fréchet–Urysohn](strictly-frechet-urysohn.md), hence has
[$\alpha_2$](../../theorems/strictly-frechet-urysohn-implies-alpha-2.md).
It [fails $\alpha_1$](alpha-1.md) and therefore
[fails $\alpha_{1.5}$](../../theorems/alpha-1-5-group-implies-alpha-1.md).

It is [$k$-Rothberger](k-rothberger.md), hence
[$k$-Menger](../../theorems/k-rothberger-implies-k-menger.md).
Since $\alpha_2$ gives
[$\alpha_3$](../../theorems/alpha-2-implies-alpha-3.md) and then
[$\alpha_4$](../../theorems/alpha-3-implies-alpha-4.md), the
[group theorem for strategic $k$-Menger spaces](../../theorems/alpha-4-strategic-k-menger-group-implies-alpha-1.md)
shows that this group cannot be strategically $k$-Menger.
It [contains a Cantor set](contains-cantor-set.md) and is
[not σ-compact](sigma-compact.md).
