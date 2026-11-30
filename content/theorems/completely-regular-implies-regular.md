---
name: Completely regular spaces are regular
kind: implication
hypotheses: [completely-regular]
conclusion: regular
status: lean
lean: instance
cross_ids:
  pi-base: [T000035]
  mathlib: CompletelyRegularSpace.instRegularSpace
---
## Statement

Every [completely regular](../properties/completely-regular.md) space is
[regular](../properties/regular.md).

## Proof

Let $F$ be closed and $x \notin F$, and let $f : X \to [0, 1]$ be continuous with
$f(x) = 0$ and $f = 1$ on $F$. Then $f^{-1}([0, 1/2))$ and $f^{-1}((1/2, 1])$
are disjoint open sets containing $x$ and $F$. $\blacksquare$
