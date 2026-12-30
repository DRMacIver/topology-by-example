---
name: Clopen refinement of a Luzin set
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: TopologyByExample.BooleanLuzin.nonempty required_pos_ch}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.BooleanLuzin.nontrivial required_pos_ch}
lean:
  type: TopologyByExample.BooleanLuzin.Example required_pos_ch
  module: TopologyByExample.Spaces.BooleanLuzin.Profile
forms:
  subject: the clopen refinement of a Luzin set
references:
  - source: encyclopedia-of-mathematics-luzin-space
    locator: closing paragraph of the main text
    note: >-
      states that CH gives a regular, hereditarily separable, hereditarily Lindelöf,
      extremally disconnected Luzin space of countable π-weight and size continuum
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Take a set
$S\subseteq\mathbb R$ containing the rationals, meeting every nonempty
open interval uncountably, and of the form
$S=\{x_\alpha:\alpha<\omega_1\}$ for a sequence
[generic in finite powers](../../theorems/dense-generic-sequences.md).
This means that for each $m\geq1$ and each meagre $M\subseteq\mathbb R^m$,
all tuples $(x_{\alpha_1},\ldots,x_{\alpha_m})$ with sufficiently
large strictly increasing indices avoid $M$.
[Such a set exists](results/construction.md). It is a Luzin set,
meaning that it is uncountable and meets every meagre subset of the
line in a countable set.

For each $s\in S$, choose an ultrafilter $p_s$ on the real line
containing all neighbourhoods of $s$, the ray $(s,\infty)$ and
the complement of every meagre set. Any finite collection of
these requirements has nonempty intersection by the Baire theorem.

On $S$ take as a base the sets
$$
U^*=\{s\in S:U\in p_s\}, \qquad U\subseteq\mathbb R\text{ open}.
$$
The full line gives $S$ and $(U\cap V)^*=U^*\cap V^*$.

## Description

This [extremally disconnected](extremally-disconnected.md)
[Baire space](baire.md) has [no isolated point](has-isolated-point.md).
Every subspace of every finite power is
[Rothberger](results/finite-powers.md). Even the countable power is
[hereditarily Lindelöf](results/countable-power.md) and
[hereditarily separable](results/separable-power.md).
Yet reversing the chosen rays gives a second hereditarily Lindelöf
space whose [product with the first is not Lindelöf](productively-lindelof.md).

The space is [submetrizable](submetrizable.md), hence Hausdorff.
Its [clopen base](zero-dimensional.md) and
[hereditary Lindelöf property](hereditarily-lindelof.md) give
[hereditary paracompactness](../../theorems/hereditarily-lindelof-regular-implies-hereditarily-paracompact.md)
and therefore [complete normality](../../theorems/hereditarily-paracompact-t2-implies-completely-normal.md).
In particular it is [shrinking](../../theorems/normal-paracompact-implies-shrinking.md).
Single points are [$G_\delta$](../../theorems/t2-hereditarily-lindelof-implies-gdelta-points.md),
but the countable set of rationals is dense and proper, so it is not closed.

[Countable spread](../../theorems/hereditarily-lindelof-implies-countable-spread.md)
and extremal disconnectedness give
[anticompactness](../../theorems/countable-spread-extremally-disconnected-hausdorff-implies-anticompact.md).
Together with [ω-Rothberger selection](omega-rothberger.md) this gives
[$k$-Rothberger selection](../../theorems/anticompact-omega-rothberger-implies-k-rothberger.md)
and hence the $k$-Menger property. The ordinary projection
[prevents projective Hurewicz selection](projectively-hurewicz.md),
so the space cannot be a [γ-space](../../properties/gamma-space.md).
