---
name: Separation axioms in uniform Arens bridge trees
kind: transfer
operator: uniform-arens-bridge-tree
clauses:
  - [~arg1.t1, result.t1]
  - [~result.t1, arg1.t1]
  - [~arg1.t2, result.t2]
  - [~result.t2, arg1.t2]
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~result.regular]
  - [result.semiregular]
status: lean
lean: TopologyByExample.ArensTree.uniformTree_separation
lean_proof: "TopologyByExample.ArensTree.uniformTree_separation X"
---
## Statement

The [uniform Arens bridge tree](../operators/uniform-arens-bridge-tree.md) over a space $X$ is a [$T_1$ space](../properties/t1.md), a [Hausdorff space](../properties/t2.md) or a [Urysohn space](../properties/urysohn.md) if and only if $X$ has the same property. It is never [regular](../properties/regular.md). It is [semiregular](../properties/semiregular.md) for every $X$.

## Proof

Write $T$ for the tree, with the bridge $Z$ and its corners $l$ and $r$, the ultrafilter $\mathcal U$ on $I$, the apexes $a_i$ and the maps $\rho_{w,i}:Z\to T$ of the definition. No finite set belongs to $\mathcal U$. The space $X$ is a closed subspace of $T$, because no point of a copy lies in $X$. Every $\rho_{w,i}$ is a closed embedding: a set $\rho_{w,i}(F)$ meets the other copies at most in $a_i$, points of $Z$ are closed, and $\rho_{v,j}(l)\in\rho_{w,i}(F)$ only for $(v,j)=(w,i)$.

The proof for the [Arens bridge tree](arens-bridge-tree-separation.md) that $T$ is a $T_1$ space, a Hausdorff space or a Urysohn space if and only if $X$ is, and that $T$ is not regular, uses only that $\mathcal U$ has no finite members. So it applies here. The same is true of the proof that the tree is semiregular. $\blacksquare$
