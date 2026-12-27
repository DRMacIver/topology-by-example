---
name: 'Rational topology of the short landing set'
status: lean
lean: TopologyByExample.homeomorph_rat_quadraticShortLanding
order: 8
---
## Statement

For a fixed mark $z$, the parameters $c$ for which the orbit of $z$ under $f_c$
eventually lands on a repelling cycle of period one or two form a space
homeomorphic to $\mathbb Q$.

## Proof

The [short landing theorem](short-landings.md) shows that this is
a countable subspace of the plane, dense in the
[nonempty boundary](../values/nonempty.md), and that each of its own
points is a limit of others. Apply [Sierpiński's characterisation](../../../theorems/sierpinski-rationals-characterisation.md) of
the nonempty countable metrizable space without isolated points. $\blacksquare$
