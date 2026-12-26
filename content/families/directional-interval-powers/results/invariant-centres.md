---
name: 'Homeomorphisms preserve the central cube'
status: lean
lean: TopologyByExample.DirectionalInterval.map_section
order: 17
---
## Statement

For every homeomorphism $h$ of $D^I$ and every $u\in[0,1]^I$,
$$
h(C(u))=C(\Pi(h(C(u)))).
$$

## Proof

The maps $\Pi h$ and $\Pi h^{-1}$ are
[constant on fibres](hausdorff-images.md), so $h$ carries each fibre
onto a fibre.

The centre of a fibre is its unique point sharing a convergent
sequence with every other point of that fibre. The
[common limits](common-limits.md) give this property for the
centre. A different point has a one-sided label at some interior
level. Replace this label by its opposite, leaving all other
coordinates unchanged. The resulting point belongs to the same
fibre but their disjoint sectors in that coordinate preclude
a sequence converging to both. A homeomorphism preserves this characterisation. $\blacksquare$
