---
name: Separation axioms in uniform Arens bridge trees with bare points
kind: transfer
operator: bare-uniform-arens-bridge-tree
clauses:
  - [~arg1.t1, result.t1]
  - [~result.t1, arg1.t1]
  - [~arg1.t2, result.t2]
  - [~result.t2, arg1.t2]
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~result.regular]
  - [~result.semiregular]
status: lean
lean: TopologyByExample.ArensTree.bareUniformTree_separation
lean_proof: "TopologyByExample.ArensTree.bareUniformTree_separation X"
---
## Statement

The [uniform Arens bridge tree with bare points](../operators/bare-uniform-arens-bridge-tree.md) over a space $X$ is a [$T_1$ space](../properties/t1.md), a [Hausdorff space](../properties/t2.md) or a [Urysohn space](../properties/urysohn.md) if and only if $X$ has the same property. It is never [regular](../properties/regular.md). It is not [semiregular](../properties/semiregular.md) for any $X$.

## Proof

Write $T$ for the tree, with the bridge $Z$ and its corners $l$ and $r$, the ultrafilter $\mathcal U$ on $I$, the apexes $a_i$ and the maps $\rho_{w,i}:Z\to T$ of the definition. No finite set belongs to $\mathcal U$. The space $X$ is a closed subspace of $T$, because no point of a copy lies in $X$. Every $\rho_{w,i}$ is a closed embedding: a set $\rho_{w,i}(F)$ meets the other copies at most in $a_i$, points of $Z$ are closed, and $\rho_{v,j}(l)\in\rho_{w,i}(F)$ only for $(v,j)=(w,i)$.

The proof for the [Arens bridge tree](arens-bridge-tree-separation.md) that $T$ is a $T_1$ space, a Hausdorff space or a Urysohn space if and only if $X$ is, and that $T$ is not regular, uses only that $\mathcal U$ has no finite members. So it applies here. A map on $T$ even has to satisfy fewer conditions to be continuous, because a bare vertex need not be a limit of the copies attached to it.

*The tree is not semiregular.* Fix a vertex $w$ and an index $i$, and write $\rho=\rho_{w,i}$. The set $F$ of all $s^2_{0k}$ with $k\in\mathbb N$ is closed in $Z$, so $\rho(F)$ is closed in $T$ and does not contain $\rho(m_0)$. Assume that $T$ is semiregular. Then there is an open set $R$ with $\rho(m_0)\in R$ and $R\cap\rho(F)=\emptyset$ that is the interior of its closure. For almost all $k$ we have $\rho(d^4_{0kj})\in R$ for almost all $j$. Fix such a $k$ and let $y=\rho(s^2_{0k})$. Then $y\in\overline R$. The set $R\cup\{y\}$ is open, because $y$ is bare and $\rho(d^4_{0kj})\in R$ for almost all $j$. So $y$ lies in the interior of $\overline R$, which is $R$. This contradicts $R\cap\rho(F)=\emptyset$. $\blacksquare$
