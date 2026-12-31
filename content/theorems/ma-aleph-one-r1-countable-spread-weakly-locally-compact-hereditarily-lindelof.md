---
name: 'Under $\mathsf{MA}(\aleph_1)$, weakly locally compact $R_1$ spaces of countable spread are hereditarily Lindelöf'
kind: implication
hypotheses: [r1, countable-spread, weakly-locally-compact]
conclusion: hereditarily-lindelof
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.local_spread
lean_proof: "(@TopologyByExample.AlphaSpread.local_spread X t h1 h2 h3 a1).1"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [weakly locally compact](../properties/weakly-locally-compact.md)
[$R_1$](../properties/r1.md) space of
[countable spread](../properties/countable-spread.md) is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md).
It is also [hereditarily separable](../properties/hereditarily-separable.md)
and [first countable](../properties/first-countable.md).

## Proof

The Kolmogorov quotient $Y$ is [Hausdorff](kolmogorov-quotient-r1.md),
[weakly locally compact](kolmogorov-quotient-weakly-locally-compact.md)
and of [countable spread](kolmogorov-quotient-countable-spread.md).
Its one-point compactification is [compact](one-point-compactification-compact.md)
and [Hausdorff](one-point-compactification-t2.md), still of
[countable spread](one-point-compactification-countable-spread.md).
It therefore has [countable tightness](weakly-locally-compact-regular-countable-spread-implies-countable-tightness.md).

Martin's axiom now gives [hereditary separability](ma-aleph-one-compact-t2-countable-spread-implies-hereditarily-separable.md)
and then [perfect normality](ma-aleph-one-compact-t2-hereditarily-separable-implies-perfectly-normal.md).
The compactification is thus [hereditarily Lindelöf](lindelof-perfectly-normal-implies-hereditarily-lindelof.md)
and [first countable](weakly-locally-compact-perfectly-normal-implies-first-countable.md).
These properties pass to $Y$, as does hereditary separability.

Finally, the quotient map reflects
[hereditary Lindelöfness](kolmogorov-quotient-hereditarily-lindelof.md),
[hereditary separability](kolmogorov-quotient-hereditarily-separable.md)
and [first countability](kolmogorov-quotient-first-countable.md).
$\blacksquare$
