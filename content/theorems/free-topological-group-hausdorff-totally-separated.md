---
name: Hausdorff free topological groups over totally separated spaces
kind: transfer
operator: free-topological-group
clauses:
  - [~arg1.totally-separated, result.t2]
status: lean
lean: TopologyByExample.FreeTopGroup.instT2Space
lean_proof: "fun _ ↦ TopologyByExample.FreeTopGroup.instT2Space"
---
## Statement

The [free topological group](../operators/free-topological-group.md) on a [totally
separated](../properties/totally-separated.md) space is [Hausdorff](../properties/t2.md).

## Proof

Let $X$ be totally separated and let $g$ be a nontrivial element of its free topological group
$F(X)$. Only finitely many points $x_1,\ldots,x_n$ of $X$ occur as letters in the reduced word $g$.
For each pair $i<j$ some clopen set contains $x_i$ and not $x_j$. These finitely many clopen sets
generate a finite partition of $X$ into clopen sets, with the points $x_i$ in different parts. Let
$E$ be the finite set of parts. The map $X\to E$ is continuous for the discrete topology on $E$.

The free group on $E$ with the discrete topology is a topological group. The map $X\to E$ therefore
extends to a continuous homomorphism $\varphi$ from $F(X)$ to it. As the parts of the $x_i$ are
distinct, $\varphi$ takes the reduced word $g$ to a nonempty reduced word, and $\varphi(g)\ne1$.

Given distinct elements $h$ and $k$ of the group, apply this to the nontrivial element $h^{-1}k$.
The resulting homomorphism takes different values at $h$ and $k$. Since its target is discrete, its
fibres are open, and they separate $h$ from $k$. $\blacksquare$
