---
name: Countably compact perfectly normal spaces are first countable
kind: implication
hypotheses: [countably-compact, perfectly-normal]
conclusion: first-countable
status: lean
lean: TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[perfectly normal](../properties/perfectly-normal.md) space is
[first countable](../properties/first-countable.md).

## Proof

Let $X$ be countably compact and perfectly normal. It is regular: it is
[completely normal](perfectly-normal-implies-completely-normal.md), hence
[normal](completely-normal-implies-normal.md), and it is
[R₀](perfectly-normal-implies-r0.md), so it is
[completely regular](normal-r0-implies-completely-regular.md) and hence
[regular](completely-regular-implies-regular.md). The closure of each point is
closed, hence a $G_\delta$ set. Every sequence in $X$ has a cluster point, by the
[sequence form of countable compactness](../properties/countably-compact.md), so
$X$ itself is a countably compact neighbourhood of each of its points. By the
theorem that
[a regular space whose point closures are $G_\delta$ sets and whose points have countably compact neighbourhoods is first countable](first-countable-criterion-regular.md),
$X$ is first countable. $\blacksquare$
