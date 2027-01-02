---
name: 'Nine joint profiles in ZFC'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.nine_zfc
---
## Statement

All nine rows of the [table of eleven](transversal-eleven-profiles.md)
in which [$\alpha_2$](../properties/alpha-2.md) implies
[$\alpha_1$](../properties/alpha-1.md) occur in ZFC.
They are rows 1 and 4 through 11.

## Proof

Of these [eight are obtained](transversal-eight-profiles.md)
using the extra condition that the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
together with [$\alpha_4$](../properties/alpha-4.md) implies
[$\alpha_3$](../properties/alpha-3.md).

Row 6 is the sole remaining assignment. A
[labelled almost-disjoint family](transversal-fourth-zfc.md)
gives a space with $\alpha_4$ and the full dichotomy, failing
$\alpha_3$ and the [partial dichotomy](../properties/partial-transversal-dichotomy.md).
All the stronger $\alpha$-properties fail by the chain. As with
the other eight, the [same seven answers occur at a point](transversal-profile-point.md). $\blacksquare$
