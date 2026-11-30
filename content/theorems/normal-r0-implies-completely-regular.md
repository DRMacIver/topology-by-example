---
name: Normal R₀ spaces are completely regular
kind: implication
hypotheses: [normal, r0]
conclusion: completely-regular
status: lean
lean: instance
cross_ids:
  pi-base: [T000037]
  mathlib: NormalSpace.instCompletelyRegularSpace
---
## Statement

Every [normal](../properties/normal.md) [R₀](../properties/r0.md) space is
[completely regular](../properties/completely-regular.md).

## Proof

Let $F$ be closed and $x \notin F$. The open set $X \setminus F$ contains $x$, so,
by the [equivalent form of the R₀ property](../properties/r0.md), it contains
$\overline{\{x\}}$. So $\overline{\{x\}}$ and $F$ are disjoint closed sets, and
[Urysohn's lemma](urysohns-lemma.md) gives a continuous $f : X \to [0, 1]$ that
is $0$ on $\overline{\{x\}}$, in particular at $x$, and $1$ on $F$.
$\blacksquare$
