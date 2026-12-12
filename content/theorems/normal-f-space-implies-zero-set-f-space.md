---
name: Normal F-spaces are F-spaces in the zero-set sense
kind: implication
hypotheses: [normal, f-space]
conclusion: zero-set-f-space
status: lean
lean: TopologyByExample.normal_fSpace_zeroSetF
---
## Statement

Every [normal](../properties/normal.md) [F-space](../properties/f-space.md)
is an [F-space in the zero-set sense](../properties/zero-set-f-space.md).

## Proof

Let $U,V$ be disjoint cozero sets. Their closures are disjoint, so by
[Urysohn's lemma](urysohns-lemma.md) there is a continuous $f : X \to [0,1]$
equal to $0$ on $\overline{U}$ and $1$ on $\overline{V}$. The zero sets of
$f$ and $f-1$ are disjoint and contain $U$ and $V$ respectively. $\blacksquare$
