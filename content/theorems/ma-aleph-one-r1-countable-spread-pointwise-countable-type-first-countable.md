---
name: 'Under $\mathsf{MA}(\aleph_1)$, $R_1$ spaces of countable spread and pointwise countable type are first countable'
kind: implication
hypotheses: [r1, countable-spread, pointwise-countable-type]
conclusion: first-countable
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.first
lean_proof: "@TopologyByExample.AlphaSpread.first X t h1 h2 a1 h3"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
An [$R_1$](../properties/r1.md) space of
[countable spread](../properties/countable-spread.md) and
[pointwise countable type](../properties/pointwise-countable-type.md)
is [first countable](../properties/first-countable.md).

## Proof

The Kolmogorov quotient is [Hausdorff](kolmogorov-quotient-r1.md)
and inherits [countable spread](kolmogorov-quotient-countable-spread.md)
and [pointwise countable type](kolmogorov-quotient-pointwise-countable-type.md).
It suffices to prove [first countability there](kolmogorov-quotient-first-countable.md).

Take a compact set $K$ through $x$ with a countable outer base of
open sets. Their intersection is $K$, since each point outside $K$
can be deleted by an open neighbourhood of $K$. Also $K$ is
[hereditarily Lindelöf](ma-aleph-one-r1-countable-spread-weakly-locally-compact-hereditarily-lindelof.md).
For each point of $K\setminus\{x\}$ choose an open neighbourhood
disjoint from some open neighbourhood of $x$. Countably many of
the former cover $K\setminus\{x\}$. The corresponding neighbourhoods
of $x$ together with the outer base have intersection $\{x\}$.
Now [pointwise countable type and $G_\delta$ points](pointwise-countable-type-gdelta-points-first-countable.md)
give first countability. $\blacksquare$
