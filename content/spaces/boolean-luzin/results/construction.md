---
name: 'Choosing the Luzin set'
order: 1
status: lean
lean: TopologyByExample.BooleanLuzin.exists_base
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md) a set $S$
as in the [definition](../index.md) exists.

## Proof

Choose a [generic sequence with dense tails](../../../theorems/dense-generic-sequences.md)
$(x_\alpha)_{\alpha<\omega_1}$ in the line. Each meagre set is missed
by a tail, by the one-variable condition. In particular no nonempty
open interval meets the range in a countable set, since a tail
would avoid that countable set while remaining dense.

To include the rationals, replace the first $\omega$ terms by an
enumeration of their original values together with the rationals.
The finite-power condition is unchanged because one may increase any
bound to at least $\omega$. The new range still meets every interval
uncountably. It meets every meagre set countably since only countably
many indices precede any bound below $\omega_1$. $\blacksquare$
