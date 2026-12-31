---
name: Perfect normality forces an injective convergent sequence for proper ideals
kind: general
concerns:
  properties: [perfectly-normal, has-nontrivial-convergent-sequence]
status: lean
lean: TopologyByExample.LuzinBoolean.Ideal.sequence_of_perfectlyNormal
---
## Statement

Let $\mathcal I$ be a proper ideal of subsets of a set $J$ containing
all finite subsets. If $\mathcal P(J)$ with the
[topology of agreement on $\mathcal I$](ideal-agreement-baire.md)
is [perfectly normal](../properties/perfectly-normal.md), it has an
[injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

The finite supports are
[not a $G_\delta$](ideal-agreement-finite-supports.md), so perfect
normality implies they are not closed.
The ideal [cannot be tall](ideal-agreement-tall-closed.md), which gives
[the required sequence](ideal-agreement-tall-sequences.md).
$\blacksquare$
