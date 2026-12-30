---
name: 'Nontrivial stabilizers throughout a resolved prism'
kind: general
concerns:
  properties: [nontrivial-point-stabilizers, abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.LuzinResolution.Model.stabilizers
---
## Statement

Every subspace of the [resolved prism](resolved-prism.md)
containing the positive-height part has
[nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md),
for arbitrary sites.

## Proof

Consider the [horizontal slides](resolved-prism-slides.md) with
parameters $1$ and $1/2$. On $t\ge 0$ both preserve this half
and multiply $1-t$ by a factor depending only on $v$. They
therefore commute there. On the top face, starting from $t=-1/4$,
the two possible orders give $11/32$ and $13/32$. Composing one
order with the inverse of the other gives a nonidentity
homeomorphism fixing every point with $t\ge 0$.

The slides with parameters $-1$ and $-1/2$ give the same argument
on $t\le 0$. $\blacksquare$
