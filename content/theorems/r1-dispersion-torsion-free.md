---
name: "Torsion-free fundamental groups in preregular spaces with a countable dispersion set"
kind: implication
hypotheses: [r1, has-countable-dispersion-set]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.DispersionCompact.r1_torsionFree
---
## Statement

Every [preregular](../properties/r1.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The [Kolmogorov quotient is Hausdorff](kolmogorov-quotient-r1.md),
so sequential limits there are unique. It retains a
[countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md).
Its fundamental groups are therefore
[torsion-free](unique-limits-dispersion-torsion-free.md), and
[the same holds for the original space](kolmogorov-quotient-torsion-free-fundamental-group.md).
$\blacksquare$
