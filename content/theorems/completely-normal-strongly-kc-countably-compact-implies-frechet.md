---
name: 'Countably compact completely normal strongly KC spaces are Fréchet–Urysohn'
kind: implication
hypotheses: [completely-normal, strongly-kc, countably-compact]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.frechet_of_countablyCompact_stronglyKC
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[completely normal](../properties/completely-normal.md)
[strongly KC](../properties/strongly-kc.md) space is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Each singleton is countably compact and hence closed. The space is
therefore $T_1$. Complete normality then separates distinct points by
disjoint open sets, so the
[Hausdorff case](countably-compact-completely-normal-strongly-kc-frechet.md)
applies. $\blacksquare$
