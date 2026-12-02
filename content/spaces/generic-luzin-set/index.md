---
name: Generic Luzin set
cross_ids:
  pi-base: S000148
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: TopologyByExample.GenericLuzinSpace.nonempty required_pos_ch}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.GenericLuzinSpace.nontrivial required_pos_ch}
lean:
  type: TopologyByExample.GenericLuzinSpace
  module: TopologyByExample.Spaces.GenericLuzinSpace
references:
  - {source: pi-base, locator: S000148}
  - {source: just-miller-scheepers-szeptycki-1995, locator: "Theorem 2.12, pp. 14–15"}
forms:
  subject: the generic Luzin set
---
## Definition

Assume the continuum hypothesis. Start with the countable dense set
$D=\mathbb Q\subseteq\mathbb R$. Enumerate the closed nowhere-dense
subsets of $\mathbb R$ as $(F_\alpha)_{\alpha<\omega_1}$, and enumerate all
sequences of countable families of open real sets as
$(\mathcal V_\alpha)_{\alpha<\omega_1}$.

At stage $\alpha$, let $H_\alpha=D\cup\{x_\beta:\beta<\alpha\}$.
If each family in $\mathcal V_\alpha$ covers every finite subset of
$H_\alpha$, select one member of each family so that the selected family
$\mathcal U_\alpha$ still covers every finite subset of $H_\alpha$.
Otherwise take every member of $\mathcal U_\alpha$ to be $\mathbb R$.
Choose $x_\alpha$ outside $H_\alpha$ and all $F_\beta$ with
$\beta\leq\alpha$, preserving the finite-subset covering property of every
$\mathcal U_\beta$, $\beta\leq\alpha$, after adjoining $x_\alpha$.
The generic Luzin set is
$$H=D\cup\{x_\alpha:\alpha<\omega_1\},$$
with its real subspace topology. The required choices and the
[Luzin property](results/construction.md) follow from the Baire theorem.

## Description

The set has a [diagonal open-cover selection property](results/selection.md).
It is [metrizable](metrizable.md), [second countable](second-countable.md),
and [zero-dimensional](zero-dimensional.md). It is
[of second category](second-category.md), but [not σ-compact](sigma-compact.md)
and [not completely metrizable](completely-metrizable.md).
Its cardinality is [the continuum](cardinality-c.md).
