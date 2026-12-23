---
name: Chains of open sets and countable tightness in Arens bridge trees with bare points
kind: transfer
operator: bare-arens-bridge-tree
clauses:
  - [~arg1.countable-tightness, result.countable-tightness]
  - [~result.countable-tightness, arg1.countable-tightness]
  - [~result.countable-chain-condition, arg1.countable]
  - [~result.lindelof, arg1.countable]
status: lean
lean: TopologyByExample.ArensTree.bareTree_chains
lean_proof: "TopologyByExample.ArensTree.bareTree_chains X"
---
## Statement

The [Arens bridge tree with bare points](../operators/bare-arens-bridge-tree.md) over a space $X$ is [countably tight](../properties/countable-tightness.md) if and only if $X$ is. If it satisfies the [countable chain condition](../properties/countable-chain-condition.md) or is a [Lindelöf space](../properties/lindelof.md), then $X$ is [countable](../properties/countable.md).

## Proof

Write $T$ for the tree, with the bridge $Z$ and its corners $l$ and $r$, the ultrafilter $\mathcal U$ on $I$, the apexes $a_i$ and the maps $\rho_{w,i}:Z\to T$ of the definition. No finite set belongs to $\mathcal U$. Points of $Z$ are closed, and $X$ is a subspace of $T$.

*Countable tightness.* The property passes to subspaces. Let $X$ be countably tight, let $A\subseteq T$, and let $A'$ be the union of the closures of the countable subsets of $A$. For every countable $D\subseteq A'$ there is a countable $C\subseteq A$ with $D\subseteq\overline C$, and so $\overline D\subseteq\overline C\subseteq A'$. We show that $A'$ is closed. Then $\overline A=A'$. Since $X$ is countably tight, $A'\cap X$ is closed in $X$. The traces of $A'$ on the copies are closed, because the copies are countable. Finally let $w$ be a vertex that is a limit of the points $\rho_{w,i}(l)$ along $\mathcal U$, and assume that the set $J$ of all $i$ with $\rho_{w,i}(l)\in A'$ belongs to $\mathcal U$. Then $w$ lies in the closure of the countable set of all $\rho_{w,i}(l)$ with $i\in J$, so $w\in A'$.

*The countable chain condition.* The *depth* of the points of $X$ and of the apexes is $0$, and the depth of $\rho_{w,i}(z)$ with $z\ne r$ is one more than that of $w$. For $w$ of depth $0$ and $i\in I$ let $D_{w,i}$ be the least set that contains $\rho_{w,i}(d^0_{000})$ and, with every vertex $v$, all points $\rho_{v,j}(z)$ with $j\in I$ and $z\ne r$. Its trace on every copy is empty, or a single isolated point, or everything but the right corner. So $D_{w,i}$ is open. These sets are pairwise disjoint. So if $T$ satisfies the countable chain condition, then $X$ is countable.

*Lindelöf spaces.* Fix $i\in I$. All subsets of the set of all $\rho_{x,i}(l)$ with $x\in X$ are closed in $T$, since a copy contains at most one of these points and none of them has an index different from $i$. In a Lindelöf space a set with this property is countable. So $X$ is countable if $T$ is a Lindelöf space. $\blacksquare$
