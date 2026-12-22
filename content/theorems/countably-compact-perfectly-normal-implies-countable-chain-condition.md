---
name: Countably compact perfectly normal spaces satisfy the countable chain condition
kind: implication
hypotheses: [countably-compact, perfectly-normal]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.countable_of_pairwiseDisjoint_isOpen_of_perfectlyNormalSpace
lean_proof: "fun _ hS hd ↦ TopologyByExample.countable_of_pairwiseDisjoint_isOpen_of_perfectlyNormalSpace hS hd"
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[perfectly normal](../properties/perfectly-normal.md) space satisfies the
[countable chain condition](../properties/countable-chain-condition.md).

## Proof

Let $\mathcal{S}$ be a family of pairwise disjoint nonempty open subsets of
$X$, and choose a point $x_U \in U$ for each $U \in \mathcal{S}$. The union
$W = \bigcup \mathcal{S}$ is open, so its complement is closed and hence a
$G_\delta$ set by perfect normality; equivalently,
$W = \bigcup_{n \in \mathbb{N}} F_n$ is a countable union of closed sets. Each
$F_n$ is countably compact, and can contain only finitely many of the points
$x_U$: otherwise choosing distinct $U_k \in \mathcal{S}$ with $x_{U_k} \in F_n$
would give a countable open cover of $F_n$ consisting of
$\bigcup (\mathcal{S} \setminus \{U_k : k \in \mathbb{N}\})$ together with the
sets $\bigcup_{k \le m} U_k$ ($m \in \mathbb{N}$) with no finite subcover.
Hence $\mathcal{S} = \bigcup_{n \in \mathbb{N}} \{U \in \mathcal{S} : x_U \in F_n\}$
is countable. $\blacksquare$
