---
name: Density refinement of a Sierpiński set
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SierpinskiDensity.CHSpace required_pos_ch
  module: TopologyByExample.Spaces.DensityPowers
forms:
  subject: the density refinement of a Sierpiński set
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Let $\omega_1$ be
the first uncountable ordinal. Take distinct irrational numbers
$x_\alpha\in(0,1)$ for $\alpha<\omega_1$ with the following property.
For every $n\ge 1$ and every Lebesgue null set $N\subseteq\mathbb R^n$
there is a $\beta<\omega_1$ such that
$$
(x_{\alpha_1},\ldots,x_{\alpha_n})\notin N
$$
whenever the $\alpha_i$ are distinct and at least $\beta$.
[Such a sequence exists](results/null-avoidance.md). Its range
$S$ is a Sierpiński set, meaning an uncountable set of reals meeting
each Lebesgue null set in at most countably many points. This follows
by taking $n=1$.

Write $\lambda$ for Lebesgue measure. For each closed $D\subseteq\mathbb R$
take $S\cap D$ as a basic open set if at each $x\in S\cap D$ some
$C\ge 0$ satisfies
$$
\lambda\bigl([x-r,x+r]\setminus\operatorname{int}D\bigr)\le Cr^2
$$
for all sufficiently small $r>0$. The interior here is taken in the
usual real line. Taking $D=\mathbb R$ gives all of $S$. Intersections
of two such sets qualify by adding their bounds at each common point,
since the interior of a finite intersection is the intersection of
the interiors.

## Description

This [Hausdorff](t2.md) space is [zero-dimensional](zero-dimensional.md)
and [$\omega$-Menger](omega-menger.md). It is
[$\omega$-Lindelöf](../../theorems/omega-menger-implies-omega-lindelof.md),
hence [Lindelöf](../../theorems/omega-lindelof-implies-lindelof.md).
Zero-dimensionality gives
[complete regularity](../../theorems/zero-dimensional-implies-completely-regular.md)
and thus [regularity](../../theorems/completely-regular-implies-regular.md).
Consequently $S$ is [paracompact](../../theorems/regular-lindelof-implies-paracompact.md),
in particular [countably paracompact](../../theorems/paracompact-implies-countably-paracompact.md).

Every [compact subset is finite](anticompact.md), so $S$ is
[$k$-Menger](../../theorems/anticompact-omega-menger-implies-k-menger.md).
It is [not Rothberger](rothberger.md). The $k$-Rothberger property
would give the [$\omega$-Rothberger property](../../theorems/anticompact-k-rothberger-implies-omega-rothberger.md)
and hence the [Rothberger property](../../theorems/omega-rothberger-implies-rothberger.md).

[Every subspace of every finite power is Hurewicz](results/finite-powers.md).
The countable power is [hereditarily Lindelöf](results/countable-power.md)
and [hereditarily separable](results/countable-power-separable.md).
The space is [not completely Baire](completely-baire.md).
