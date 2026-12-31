---
name: 'A weight bound from compact neighbourhoods, countable cellularity and the absence of $\beta\mathbb N$'
kind: implication
hypotheses: [weakly-locally-compact, r1, countable-chain-condition, ~contains-beta-nat]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.LocalCompactTests.weight
lean_proof: >-
  @TopologyByExample.LocalCompactTests.weight X t h1 h2 h3 h4
---
## Statement

Suppose the [preregular](../properties/r1.md) space $X$ has a
[compact neighbourhood at each point](../properties/weakly-locally-compact.md),
satisfies the [countable chain condition](../properties/countable-chain-condition.md)
and contains [no copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).
Then $X$ has [weight at most the continuum](../properties/weight-at-most-c.md).

## Proof

Pass to the Kolmogorov quotient. It is [Hausdorff](kolmogorov-quotient-r1.md), still has [compact neighbourhoods](kolmogorov-quotient-weakly-locally-compact.md), satisfies the [countable chain condition](kolmogorov-quotient-countable-chain-condition.md) and [omits $\beta\mathbb N$](kolmogorov-quotient-contains-beta-nat.md).

Its one-point compactification is compact Hausdorff and [still satisfies the countable chain condition](one-point-compactification-countable-chain-condition.md). A copy of $\beta\mathbb N$ in the compactification would [give one in the quotient](one-point-compactification-contains-beta-nat-reflects.md). Apply the [compact weight bound](compact-t2-ccc-not-contains-beta-nat-implies-weight-at-most-c.md), restrict a base to the quotient and [pull it back](kolmogorov-quotient-weight-at-most-c.md) to the original space. $\blacksquare$
