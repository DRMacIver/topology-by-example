---
name: Vanishing of higher integral homology for preregular spaces with a countable dispersion set
kind: general
concerns: {properties: [r1, has-countable-dispersion-set, torsion-free-homology]}
status: lean
lean: TopologyByExample.KolmogorovQuotient.r1_dispersion
---
## Statement

Every [preregular](../properties/r1.md) space $X$
[with a countable dispersion set](../properties/has-countable-dispersion-set.md)
has torsion-free integral homology and satisfies $H_i(X;\mathbb Z)=0$ for every $i\ge 2$.

## Proof

The Kolmogorov quotient is [Hausdorff](kolmogorov-quotient-r1.md),
so it is a space with unique sequential limits. It inherits
[a countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md) from $X$.
Apply [torsion-freeness](unique-limits-dispersion-torsion-free-homology.md)
and [vanishing in higher degrees](unique-limits-dispersion-higher-homology.md)
to the quotient. The [projection](kolmogorov-quotient-homotopy-equivalence.md)
is a homotopy equivalence, so it induces isomorphisms on integral homology. $\blacksquare$
