---
name: Torsion-free integral homology for preregular spaces with a countable dispersion set
kind: implication
hypotheses: [r1, has-countable-dispersion-set]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.KolmogorovQuotient.r1_dispersion_torsionFree
---
## Statement

Every [preregular](../properties/r1.md) space $X$
[with a countable dispersion set](../properties/has-countable-dispersion-set.md)
has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

The Kolmogorov quotient is [Hausdorff](kolmogorov-quotient-r1.md),
so it is a space with unique sequential limits. It inherits
[a countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md) from $X$.
Apply the [torsion-freeness theorem](unique-limits-dispersion-torsion-free-homology.md)
to the quotient. The [projection](kolmogorov-quotient-homotopy-equivalence.md)
is a homotopy equivalence, so it induces isomorphisms on integral homology. $\blacksquare$
