---
name: Oscillating pairs of rows
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.OscillatingPairs.nonempty}
lean:
  type: TopologyByExample.OscillatingPairs.Space
  module: TopologyByExample.Spaces.OscillatingProfile
references:
  - source: moore-l-space-problem
    locator: 'arXiv version 1 (math/0501524), Theorem 5.3, Proposition 7.10 and Theorem 7.12'
    note: 'The oscillation theorem, countability of the levels of the oscillation tree, and countable range of continuous functions into $[0,1]$ on the original space.'
forms:
  subject: the space of oscillating pairs of rows
---
## Definition

Use the independent family $(z_\alpha)_{\alpha<\omega_1}$ in the circle
$\mathbb T=\mathbb R/\mathbb Z$ and the oscillation counts
$\operatorname{osc}(\alpha,\beta)$ from
[Moore's L-space](../moore-zfc-l-space/index.md).
Choose pairwise disjoint nonempty open patches $P_n\subseteq\mathbb T$
for $n\in\mathbb N$. Set $c(t)=n$ on $P_n$ and $c(t)=0$ outside their union.

For each countable ordinal $\alpha$, fix an injection
$$
\ell_\alpha:[0,\alpha]\times\{0,1\}\longrightarrow\mathbb N.
$$
Take two rows $r_{\beta,0},r_{\beta,1}$ for each $\beta<\omega_1$, given by
$$
r_{\beta,e}(\alpha)=
\begin{cases}
c\bigl(\operatorname{osc}(\alpha,\beta)z_\alpha\bigr)&\alpha<\beta,\\
\ell_\alpha(\beta,e)&\beta\le\alpha.
\end{cases}
$$
Give the set $Y$ of rows the subspace topology from the product
$\mathbb N^{\omega_1}$ of discrete spaces. A basic neighbourhood fixes
the entries in finitely many columns.

## Description

The two rows of a pair agree in every column before their index.
This makes it impossible to [describe the diagonal by countably many
open sets](gdelta-diagonal.md). From their index on, every column
distinguishes the two rows. In fact [every countable set of rows is
closed](countable-sets-closed.md).

The oscillations make $Y$ [hereditarily Lindelöf](hereditarily-lindelof.md).
It is [uncountable](cardinality-aleph-one.md), yet each continuous
real-valued function on it has [countable range](functionally-countable.md).
Even on an arbitrary subspace, every continuous map to a space with
a $G_\delta$ diagonal has [countable image](results/small-images.md).
The [Arens–Fort extension](../arens-fort-oscillating-pairs/index.md)
puts this space inside a separable one as a closed subspace.
