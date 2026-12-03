---
value: false
status: lean
lean: TopologyByExample.Gao.not_locallyPathConnectedSpace
references:
  - {source: gao-2024, locator: Lemma 2}
---
Let $U = X \setminus K_{-1}$ be the open set of words of nonnegative length; then $z_0 \in U$. By [the result on paths above a fixed length](results/paths-above-a-cut.md) with $k = 0$, any path in $U$ starting at $z_0$ ends at a word whose support strictly below $0$ is empty. By definition of $X$, every word with nonempty support has a negative index in its support, while a word with empty support has nonpositive length; hence $z_0$ is the only word in $U$ with no negative index in its support. Therefore any path-connected neighbourhood of $z_0$ contained in $U$ must be contained in $\{z_0\}$. However, as shown in the proof of [hyperconnectedness](hyperconnected.md), every nonempty open set contains words of arbitrarily large length, so $\{z_0\}$ is not a neighbourhood of $z_0$. Thus $X$ is not locally path connected. $\blacksquare$
