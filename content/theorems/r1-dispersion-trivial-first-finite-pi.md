---
name: "Finite fundamental groups from trivial first homology under preregularity and countable dispersion"
kind: implication
hypotheses: [r1, has-countable-dispersion-set, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.DispersionCompact.r1_finite_of_trivial
---
## Statement

A [preregular](../properties/r1.md) space $X$ with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
has [finite fundamental groups](../properties/finite-fundamental-group.md)
if it has [trivial first homology](../properties/trivial-first-homology.md).

## Proof

The [Kolmogorov quotient is Hausdorff](kolmogorov-quotient-r1.md),
so sequential limits there are unique. It retains a
[countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md)
and inherits vanishing of first integral homology by the
[quotient homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md).
Its fundamental groups are therefore
[finite](unique-limits-dispersion-trivial-first-finite-pi.md).
The same homotopy equivalence induces isomorphisms on fundamental groups,
giving the conclusion for $X$. $\blacksquare$
