---
name: 'Torsion-free integral homology in spaces with compact point closures, countable separation in the quotient and a countable dispersion set'
kind: implication
hypotheses: [compact-point-closures, countable-closed-point-separation, has-countable-dispersion-set]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CurveRank.Reduction.torsionFreeHomology
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.torsionFreeHomology
    (TopologyByExample.CountableClosedPointSeparation.reduction h2 h1 (.inr h3))
---
## Statement

Let $X$ have [compact point closures](../properties/compact-point-closures.md),
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ has [torsion-free homology](../properties/torsion-free-homology.md).

## Proof

The [graph of closed specialisation in the quotient](compact-point-closures-quotient-circle-test.md)
compares $X$ with a Hausdorff space $Y$ having a countable dispersion set.
The [integral homology of $Y$ is torsion-free](unique-limits-dispersion-torsion-free-homology.md).
The [change of topology](sequential-equivalence-singular-homology.md) and
the homotopy equivalence both induce isomorphisms in singular homology. $\blacksquare$
