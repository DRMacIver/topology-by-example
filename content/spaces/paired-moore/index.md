---
name: Two Moore spaces with shifted oscillations
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PairedMoore.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.PairedMoore.nontrivial}
lean:
  type: TopologyByExample.PairedMoore.Space
  module: TopologyByExample.Spaces.PairedMoore
forms:
  subject: the sum of two Moore spaces with shifted oscillations
---
## Definition

Let $\omega_1$ be the [first uncountable ordinal](../omega-one/index.md).
Take the topological sum of [Moore's L-space](../moore-zfc-l-space/index.md)
and a variant with each oscillation count increased by one.

More precisely, fix a $\mathbb Z$-linearly independent family
$(z_\alpha)_{\alpha<\omega_1}$ in the additive circle $\mathbb R/\mathbb Z$.
Choose finite-to-one maps $e_\beta\colon[0,\beta)\to\mathbb N$
which are *coherent*, meaning that $e_\beta$ and $e_\delta$ agree
except at finitely many ordinals below $\delta$ whenever $\delta<\beta$.
Such maps can be constructed recursively. At a successor extend the
previous map. At a nonzero limit choose $0=\delta_0<\delta_1<\cdots$
cofinal in $\beta$, and on $[\delta_n,\delta_{n+1})$ take
$\max(n,e_{\delta_{n+1}})$. Each value occurs in only finitely many
intervals and finitely often in each. On any earlier initial segment
only finitely many intervals occur, with finitely many changes on each.

For each $\beta>0$ choose a cofinal subset $C_\beta$ of $[0,\beta)$
containing $0$ and meeting each $[0,\xi)$ for $\xi<\beta$ in a finite
set. To walk from $\beta$ down to $\alpha<\beta$, repeatedly replace
the current ordinal $\eta>\alpha$ by the least element of $C_\eta$
at least $\alpha$. The ordinals strictly decrease, so the walk ends
at $\alpha$ in finitely many steps.

For $\alpha>0$, at each step record the greatest member of $C_\eta$
below $\alpha$. The set of running maxima of these records is the
*lower trace* $L(\alpha,\beta)$. The oscillation count $c(\alpha,\beta)$
is the number of consecutive pairs $\xi<\zeta$ in the increasing list
of this trace for which $e_\alpha(\xi)\le e_\beta(\xi)$ and
$e_\alpha(\zeta)>e_\beta(\zeta)$. Put $c(0,\beta)=0$.

For $i\in\{0,1\}$ give the $i$th copy of $\omega_1$ the topology
induced by the map $\beta\mapsto p^i_\beta$ into
$(\mathbb R/\mathbb Z)^{\omega_1}$ given by
$$
p^i_\beta(\alpha)=
\begin{cases}
(c(\alpha,\beta)+1+i)z_\alpha & \alpha<\beta,\\
0 & \beta\le\alpha.
\end{cases}
$$

## Description

The sum is [Tychonoff](tychonoff-space.md) and [Rothberger](rothberger.md) but
[not ω-Lindelöf](omega-lindelof.md). The shift separates the two
coordinates of a matching pair at every index below the pair's ordinal.

It is [Fréchet–Urysohn](frechet-urysohn.md). It has an [isolated point](has-isolated-point.md), but it is
[not Baire](baire.md).
