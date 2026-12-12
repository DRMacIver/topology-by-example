---
name: A countable power has torsion-free fundamental group iff the factor does
kind: transfer
operator: countable-power
rule: iff-all
property: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.piNat_torsionFreeFundamentalGroup_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md) if and only if $X$ does.

## Proof

At a basepoint $(x_i)$, the fundamental group is $\prod_i\pi_1(X,x_i)$.
Indeed, loops and based homotopies assemble coordinatewise and
concatenation acts separately in each coordinate. The product is
torsion-free if all factors are. Conversely, each $\pi_1(X,x)$ embeds
in the fundamental group at the constant sequence $(x,x,\ldots)$
by varying only the first coordinate. $\blacksquare$
