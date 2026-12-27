---
name: 'Recurrence without any repeated term'
status: lean
lean: TopologyByExample.residual_recurrent_injective_quadraticSection
order: 10
---
## Statement

For a residual set of $c\in\partial M_z$ the sequence $(f_c^n(z))_{n\ge0}$
has no repeated term and returns arbitrarily close to $z$ at arbitrarily
late times.

## Proof

Take the [residual set where the orbit closure is $J_c$](dense-orbit.md).
A repeated term would give a finite orbit, impossible since $J_c$
is nonempty and perfect. Removing finitely many terms still leaves
a dense set in a space without isolated points. Thus every
neighbourhood of $z$ meets every tail. $\blacksquare$
