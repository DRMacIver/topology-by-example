---
name: 'Countable powers preserve σ-locally finite $\pi$-bases'
kind: transfer
operator: countable-power
clauses:
  - [~arg1.sigma-locally-finite-pi-base, result.sigma-locally-finite-pi-base]
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.power
---
## Statement

If $X$ has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md),
then so does its [countable power](../operators/countable-power.md)
$X^{\mathbb N}$.

## Proof

Write the $\pi$-base as $\bigcup_n\mathcal B_n$ with each family
$\mathcal B_n$ locally finite. For a finite $I\subseteq\mathbb N$
and a function $n\colon I\to\mathbb N$, take all nonempty cylinders
$$
 \{x:x_i\in U_i\text{ for every }i\in I\},
 \qquad U_i\in\mathcal B_{n(i)}.
$$
For this fixed $I$ and $n$ the family of cylinders is locally
finite. Around a point, restrict each of the finitely many
coordinates to a neighbourhood meeting only finitely many
members of its assigned family. The resulting neighbourhood
can meet only finitely many cylinders.

There are countably many pairs $(I,n)$. Every nonempty basic
open set contains such a cylinder by refining its finitely many
coordinate restrictions with members of the original $\pi$-base. $\blacksquare$
