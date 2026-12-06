---
name: Eberlein compact spaces with the countable chain condition are metrizable
kind: implication
hypotheses:
- eberlein-compact
- countable-chain-condition
conclusion: metrizable
status: lean
lean: TopologyByExample.CompactHausdorff.eberleinCompact_ccc_metrizable
---
## Statement

Every [Eberlein compact](../properties/eberlein-compact.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md) is [metrizable](../properties/metrizable.md).

## Proof

Embed $X$ into $c_0(\Gamma)$. For each $k \in \mathbb{N}$, the open sets $U_{\gamma, k} = \{x \in X : |e(x)(\gamma)| > 1/(k+1)\}$ form a point-finite family. Since $X$ is compact Hausdorff it is Baire, so every nonempty open set contains a nonempty open set meeting only finitely many $U_{\gamma, k}$ (by passing to a minimal closed level set $\{x : |\{\gamma : x \in U_{\gamma, k}\}| \le m\}$ with nonempty interior). A maximal pairwise disjoint family of such open sets is countable by the countable chain condition and dense, showing that only countably many $U_{\gamma, k}$ are nonempty. Taking the union over $k$ shows that only countably many coordinates are ever nonzero on $X$, so $X$ embeds into a countable product of lines and is metrizable. $\blacksquare$
