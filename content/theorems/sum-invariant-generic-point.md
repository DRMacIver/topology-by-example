---
name: Distinguishing a connected summand by the absence of a generic point
kind: general
concerns: {properties: [connected, has-generic-point, rigid, nontrivial-point-stabilizers]}
status: lean
lean: TopologyByExample.GenericRoot.invariant
---
## Statement

Let $U$ be a nonempty connected space without a
[generic point](../properties/has-generic-point.md), and let $V$
have a generic point. Every homeomorphism of $U\sqcup V$
[preserves both summands](sum-invariant-action-tests.md).

## Proof

The image of $U$ lies in one summand by connectedness. If it
lay in $V$, it would be a nonempty open subset of $V$. Every
such subset contains the generic point and has it as a generic
point in its own right. This contradicts the hypothesis on $U$.
Thus $U$ maps into itself. Applying the same argument to the
inverse gives equality. $\blacksquare$
