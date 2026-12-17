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

Assume the [continuum hypothesis](../../axioms/ch.md). Give $G = \mathbb{Z}^{\mathbb{N}}$ the product topology, with each factor $\mathbb{Z}$ carrying the discrete topology. Because $G$ is second countable and has cardinality $\aleph_0^{\aleph_0} = \mathfrak{c} = \aleph_1$, it has at most $2^{\aleph_0} = \aleph_1$ closed subsets; enumerate the closed nowhere-dense subsets of $G$ as $(F_\alpha)_{\alpha < \omega_1}$ and the elements of $G$ as $(r_\alpha)_{\alpha < \omega_1}$.

Recursively for each $\alpha < \omega_1$, set $M_\alpha = \bigl(\bigcup_{\beta \le \alpha} F_\beta\bigr) \cup \{x_\beta, y_\beta : \beta < \alpha\}$ and choose points $x_\alpha, y_\alpha \in G$ with $x_\alpha + y_\alpha = r_\alpha$ such that neither $x_\alpha$ nor $y_\alpha$ lies in $M_\alpha$. Such a choice exists at every stage $\alpha < \omega_1$ because $G$ is completely metrizable (hence a Baire space) and the forbidden set $M_\alpha$ is meagre (every singleton in $G$ is closed and nowhere dense), so $G \setminus (M_\alpha \cup (r_\alpha - M_\alpha))$ is nonempty; taking $x_\alpha$ in this complement and $y_\alpha = r_\alpha - x_\alpha$ meets the requirement (see the [Luzin property](results/construction.md)). The *special Luzin set* is
$$
L = \{x_\alpha : \alpha < \omega_1\} \cup \{y_\alpha : \alpha < \omega_1\},
$$
equipped with the subspace topology inherited from $G$.

## Description

The construction yields an uncountable [Luzin subset](results/construction.md) of $\mathbb{Z}^{\mathbb{N}}$ with [full sumset](results/full-sumset.md) $L + L = \mathbb{Z}^{\mathbb{N}}$. It is [metrizable](metrizable.md), [second countable](second-countable.md), and [zero-dimensional](zero-dimensional.md). It is [of second category](second-category.md), but [not σ-compact](sigma-compact.md) and [not completely metrizable](completely-metrizable.md), and has [cardinality $\mathfrak{c}$](cardinality-c.md).
