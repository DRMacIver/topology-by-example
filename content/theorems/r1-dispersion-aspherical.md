---
name: "Asphericity of preregular spaces with a countable dispersion set"
kind: implication
hypotheses: [r1, has-countable-dispersion-set]
conclusion: aspherical
status: lean
lean: TopologyByExample.DispersionCompact.r1_aspherical
---
## Statement

Every [preregular](../properties/r1.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [aspherical](../properties/aspherical.md).

## Proof

The [Kolmogorov quotient is Hausdorff](kolmogorov-quotient-r1.md),
so sequential limits there are unique. It retains a
[countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md)
and is therefore [aspherical](unique-limits-dispersion-aspherical.md).
[Asphericity passes back to the original space](kolmogorov-quotient-aspherical.md).
$\blacksquare$
