---
name: Special Luzin set
cross_ids:
  pi-base: S000147
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.SpecialLuzinSpace.nonempty required_pos_ch
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.SpecialLuzinSpace.nontrivial required_pos_ch
lean:
  type: TopologyByExample.SpecialLuzinSpace
  module: TopologyByExample.Spaces.SpecialLuzinSpace
references:
  - {source: pi-base, locator: S000147}
  - {source: just-miller-scheepers-szeptycki-1995, locator: "Lemma 2.6, pp. 11–12"}
forms:
  subject: the special Luzin set
---
## Definition

Assume the continuum hypothesis. Give $G=\mathbb Z^{\mathbb N}$ its product
topology, with each factor discrete. Enumerate the closed nowhere-dense
subsets of $G$ as $(F_\alpha)_{\alpha<\omega_1}$ and the points of $G$ as
$(r_\alpha)_{\alpha<\omega_1}$. Recursively choose $x_\alpha,y_\alpha\in G$
with $x_\alpha+y_\alpha=r_\alpha$, avoiding every $F_\beta$ for
$\beta\leq\alpha$ and all points chosen earlier. The special Luzin set is
$$L=\{x_\alpha:\alpha<\omega_1\}\cup\{y_\alpha:\alpha<\omega_1\},$$
with its subspace topology.

## Description

The construction gives a [Luzin subset](results/construction.md) with [full sumset](results/full-sumset.md).
It is [metrizable](metrizable.md), [second countable](second-countable.md),
and [zero-dimensional](zero-dimensional.md). It is
[of second category](second-category.md), but [not σ-compact](sigma-compact.md),
and has [cardinality continuum](cardinality-c.md).
