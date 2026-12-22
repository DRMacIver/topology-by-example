---
name: Extremally disconnected sequentially compact spaces satisfy the countable chain condition
kind: implication
hypotheses: [extremally-disconnected, sequentially-compact]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.ExtremallyDisconnectedChainCondition.countable_of_pairwiseDisjoint_isOpen
lean_proof: "fun S hS hd ↦ TopologyByExample.ExtremallyDisconnectedChainCondition.countable_of_pairwiseDisjoint_isOpen S hS hd"
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
[sequentially compact](../properties/sequentially-compact.md) space satisfies
the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Suppose for contradiction that $\mathcal{S}$ is an uncountable (in particular
infinite) family of pairwise disjoint nonempty open sets. Choose a sequence
$(U_n)_{n \in \mathbb{N}}$ of distinct members of $\mathcal{S}$ and points
$x_n \in U_n$. By sequential compactness, $(x_n)$ has a subsequence
$(x_{\varphi(k)})$ converging to some $y \in X$. Let
$A = \bigcup_k U_{\varphi(2k)}$ and $B = \bigcup_k U_{\varphi(2k+1)}$; these
are disjoint open sets. Since $x_{\varphi(2k)} \in A$ converges to $y$, we have
$y \in \overline{A}$. Because $X$ is extremally disconnected, $\overline{A}$ is
open, so it is a neighbourhood of $y$ and must contain $x_{\varphi(2k+1)} \in B$
for sufficiently large $k$, contradicting $B \cap \overline{A} = \emptyset$.
$\blacksquare$
