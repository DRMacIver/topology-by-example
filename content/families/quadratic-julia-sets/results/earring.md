---
name: 'The Hawaiian earring is never a homotopy model'
status: lean
lean: TopologyByExample.not_homotopyEquiv_juliaSet_hawaiianEarring
order: 32
---
## Statement

No quadratic Julia set is homotopy equivalent to the Hawaiian earring.

## Proof

Both spaces are metrisable of dimension at most one, by the dimension
bounds for [Julia sets](../values/dim-at-most-one.md) and
[the earring](../../../spaces/hawaiian-earring/dim-at-most-one.md).
A homotopy equivalence would therefore induce a
[homeomorphism between the sets of points with small circles](../../../theorems/small-circles-homotopy-equivalences.md).
The earring has [exactly one such point](../../../spaces/hawaiian-earring/results/wild-point.md).
For a Julia set the possibilities are [all or none](small-circle-dichotomy.md),
and $J_c$ has at least two points. Indeed $K_c$ contains two distinct
fixed points unless $c=1/4$, when it contains $1/2$ and its preimage
$-1/2$. A pair realising the positive diameter of $K_c$ must lie on
the boundary, since an interior endpoint could be moved farther away. $\blacksquare$
