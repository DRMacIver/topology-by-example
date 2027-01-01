---
name: 'All eleven joint profiles from localisation and reading by even digits'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Profile.eleven_random
---
## Statement

Assume the [four hypotheses on localisation and cardinal numbers](transversal-directed-family.md)
and the [reading hypothesis](transversal-reading-codes.md).
The two existence hypotheses may use different families of sets
of natural numbers.

The [joint profiles](transversal-spectrum.md) of the five
$\alpha$-properties and the two transversal dichotomies realised
at points of topological spaces are exactly those in the
[table of eleven](transversal-eleven-profiles.md). In particular
their number is eleven.

## Proof

The four hypotheses give
[$\mathfrak b=\mathfrak c$](transversal-directed-cardinals.md).
Together with the reading hypothesis this gives a
[space with $\alpha_{1.5}$ and without $\alpha_1$](transversal-reading-example.md).
The space also [has $\alpha_2$](alpha-1-5-implies-alpha-2.md).

Both existence conditions in the
[counting formula](transversal-spectrum.md) therefore hold.
The count is $9+1+1=11$. Of the
[three possible sets of profiles](transversal-profile-cases.md),
only the entire table has this size. $\blacksquare$
