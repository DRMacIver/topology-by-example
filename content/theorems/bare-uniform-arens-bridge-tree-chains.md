---
name: Chains of open sets and countable tightness in uniform Arens bridge trees with bare points
kind: transfer
operator: bare-uniform-arens-bridge-tree
clauses:
  - [~result.countable-tightness]
  - [~result.countable-chain-condition]
  - [~result.lindelof]
status: lean
lean: TopologyByExample.ArensTree.bareUniformTree_chains
lean_proof: "TopologyByExample.ArensTree.bareUniformTree_chains X"
---
## Statement

The [uniform Arens bridge tree with bare points](../operators/bare-uniform-arens-bridge-tree.md) over a space $X$ is not [countably tight](../properties/countable-tightness.md), does not satisfy the [countable chain condition](../properties/countable-chain-condition.md) and is not a [Lindelöf space](../properties/lindelof.md).

## Proof

Write $T$ for the tree, with the bridge $Z$ and its corners $l$ and $r$, the ultrafilter $\mathcal U$ on $I$, the apexes $a_i$ and the maps $\rho_{w,i}:Z\to T$ of the definition. No countable subset of $I$ belongs to $\mathcal U$. Points of $Z$ are closed.

*The tree is not countably tight.* Let $w$ be an apex. Every neighbourhood of $w$ contains some $\rho_{w,i}(l)$, so $w$ lies in the closure of the set $A$ of all these points. Let $C$ be a countable subset of $A$. A copy contains at most one point of $C$, and for every vertex $v$ the set of all $i$ with $\rho_{v,i}(l)\in C$ is countable and does not belong to $\mathcal U$. So $C$ is closed and does not contain $w$.

*The countable chain condition.* The *depth* of the points of $X$ and of the apexes is $0$, and the depth of $\rho_{w,i}(z)$ with $z\ne r$ is one more than that of $w$. For $w$ of depth $0$ and $i\in I$ let $D_{w,i}$ be the least set that contains $\rho_{w,i}(d^0_{000})$ and, with every vertex $v$, all points $\rho_{v,j}(z)$ with $j\in I$ and $z\ne r$. Its trace on every copy is empty, or a single isolated point, or everything but the right corner. So $D_{w,i}$ is open. These sets are pairwise disjoint. Since $I$ is uncountable, $T$ does not satisfy the countable chain condition.

*The tree is not a Lindelöf space.* All subsets of the uncountable set of apexes are closed in $T$, since a copy contains only one apex and no point $\rho_{w,i}(l)$ is an apex. $\blacksquare$
