---
value: false
status: lean
lean: TopologyByExample.Gao.not_locallyPathConnectedSpace
references:
  - {source: gao-2024, locator: Lemma 2}
---
Let $U$ be the open set of words of nonnegative length. A path in $U$
preserves the [set of negative occupied indices](results/paths-above-a-cut.md).
The only word in $U$ with no occupied negative index is the zero word
$z_0$ of length zero. Indeed, the definition requires a negative occupied
index for every nonempty support, and an empty support allows only
nonpositive lengths. Thus a path-connected neighbourhood of $z_0$ inside
$U$ would be contained in $\{z_0\}$. Every neighbourhood, however,
contains [arbitrarily long words](hyperconnected.md). $\blacksquare$
