---
name: Completely regular spaces satisfying the countable chain condition are cozero complemented
kind: implication
hypotheses: [completely-regular, countable-chain-condition]
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.completelyRegular_ccc_cozeroComplemented
---
## Statement

Every [completely regular](../properties/completely-regular.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md) is
[cozero complemented](../properties/cozero-complemented.md).

## Proof

Fix a cozero set $U$. By Zorn's lemma choose a maximal pairwise disjoint
family $\mathcal{V}$ of nonempty cozero sets disjoint from $U$. The union of
any chain of such families is again such a family. Each cozero set is open,
so $\mathcal{V}$ is countable.

For each $V \in \mathcal{V}$ choose a continuous real function $f_V$ with
cozero set $V$. The map $x \mapsto (f_V(x))_{V \in \mathcal{V}}$ into
$\mathbb{R}^{\mathcal{V}}$ is continuous. The product is metrizable since
the index set is countable. Taking distance from the zero vector in a
compatible metric gives a continuous function with cozero set
$W = \bigcup \mathcal{V}$.

If a point lay outside $\overline{U \cup W}$, complete regularity would
give a continuous function equal to $1$ at that point and $0$ on
$\overline{U \cup W}$. Its cozero set could be added to $\mathcal{V}$,
contradicting maximality. Thus $U \cup W$ is dense. $\blacksquare$
