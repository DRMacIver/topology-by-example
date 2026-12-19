---
name: Products of Fréchet–Urysohn groups with first-countable spaces
kind: transfer
operator: product
clauses:
  - [~arg1.admits-topological-group-structure, ~arg1.t2, ~arg1.frechet-urysohn, ~arg2.first-countable, result.frechet-urysohn]
  - [~arg2.admits-topological-group-structure, ~arg2.t2, ~arg2.frechet-urysohn, ~arg1.first-countable, result.frechet-urysohn]
status: lean
lean: TopologyByExample.FrechetJoin.product_group_left
lean_proof: "⟨fun _ _ _ _ ↦ TopologyByExample.FrechetJoin.product_group_left, fun _ _ _ _ ↦ TopologyByExample.FrechetJoin.product_group_right⟩"
---
## Statement

The [product](../operators/product.md) of a
[Hausdorff](../properties/t2.md) [Fréchet–Urysohn](../properties/frechet-urysohn.md)
[topological group](../properties/admits-topological-group-structure.md)
and a [first-countable space](../properties/first-countable.md) is
Fréchet–Urysohn.

## Proof

Let $G$ be the group and $Y$ the first-countable space. If $G$ is
discrete, the product is [first countable](product-first-countable.md)
and hence [Fréchet–Urysohn](first-countable-implies-frechet-urysohn.md).
Otherwise, by translation the identity is not isolated. Take a sequence
$d_n$ of nonidentity elements converging to the identity.

Fix $(x,y)\in\overline S$ for $S\subseteq G\times Y$. Choose a decreasing
neighbourhood basis $(V_n)$ at $y$ and put
$$
A_n=\{u\in G:(u,v)\in S\text{ for some }v\in V_n\}.
$$
Then $x\in\overline{A_n}$ for every $n$.

Choose disjoint neighbourhoods $U_n$ of $d_n x$ and $W_n$ of $x$.
The closure of
$$
B=\bigcup_n (U_n\cap d_n A_n)
$$
contains every $d_n x$ and hence their limit $x$. Choose a sequence
$z_k\in B$ converging to $x$. For each $k$ take $n_k$ such that
$z_k\in U_{n_k}\cap d_{n_k}A_{n_k}$.

The indices $n_k$ tend to infinity. Indeed, for each $m$, the sequence
$z_k$ is eventually in $\bigcap_{n\le m}W_n$, ruling out every index
up to $m$. Thus $u_k=d_{n_k}^{-1}z_k$ tends to $x$. Since
$u_k\in A_{n_k}$, we can choose $v_k\in V_{n_k}$ with
$(u_k,v_k)\in S$. Then $v_k\to y$, giving the required sequence
in the product. $\blacksquare$
