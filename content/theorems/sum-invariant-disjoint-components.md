---
name: Invariant summands from distinct types of connected components
kind: general
concerns: {properties: [connected, rigid, homeomorphism-fixed-point-property, abelian-homeomorphism-group]}
status: lean
lean: TopologyByExample.HomeoGroups.SeparateCopies.rules
---
## Statement

Consider the condition on $X,Y$ that whenever both are embedded
as clopen subspaces of one space, the two images are disjoint.
It holds for nonhomeomorphic connected spaces. It passes to binary
sums in either argument, keeping the other fixed. Whenever it holds,
every homeomorphism of $X\sqcup Y$ preserves the summands.

In particular, two finite sums of connected spaces give
[invariant summands](sum-invariant-action-tests.md) if no space
on one side is homeomorphic to any on the other.

## Proof

If two connected clopen subsets meet, each must lie in the other.
Equality of the images would give a homeomorphism. To check the
condition for a sum, restrict the embedding to each summand, which
still has clopen image.

Given a homeomorphism of $X\sqcup Y$, the image of $X$ must be
disjoint from $Y$, so lies in $X$. Apply the same argument to the
inverse for the reverse inclusion. $\blacksquare$
