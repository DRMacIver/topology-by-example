---
name: Countably compact completely normal strongly KC Hausdorff spaces are Fréchet–Urysohn
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.frechetUrysohn_of_countablyCompact_t5_stronglyKC
concerns:
  properties: [countably-compact, completely-normal, strongly-kc, t2, frechet-urysohn]
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[completely normal](../properties/completely-normal.md)
[strongly KC](../properties/strongly-kc.md)
[Hausdorff](../properties/t2.md) space is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Let $x\in\overline A$. If $x\in A$, take the constant sequence. Otherwise
[countable tightness](countably-compact-strongly-kc-implies-countable-tightness.md)
gives a countable $D\subseteq A$ with $x\in\overline D$. A
[sequence in the punctured closure](countably-compact-strongly-kc-punctured-closure.md)
$\overline D\setminus\{x\}$ tends to $x$. By
[diagonal selection](sequence-from-countable-set-via-closure.md) a sequence
in $D$ tends to $x$ as well. $\blacksquare$
