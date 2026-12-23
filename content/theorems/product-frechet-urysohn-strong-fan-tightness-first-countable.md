---
name: Products of Fréchet–Urysohn spaces with countable strong fan tightness and first-countable spaces
kind: transfer
operator: product
clauses:
  - [~arg1.first-countable, ~arg2.frechet-urysohn, ~arg2.countable-strong-fan-tightness, result.frechet-urysohn]
  - [~arg1.frechet-urysohn, ~arg1.countable-strong-fan-tightness, ~arg2.first-countable, result.frechet-urysohn]
status: lean
lean: TopologyByExample.FanTightness.frechetUrysohnSpace_prod_right
lean_proof: "⟨fun h₁ h₂ hY ↦ by have := h₁; have := h₂; exact TopologyByExample.FanTightness.frechetUrysohnSpace_prod_right hY, fun h₁ hX h₂ ↦ by have := h₁; have := h₂; exact TopologyByExample.FanTightness.frechetUrysohnSpace_prod_left hX⟩"
---
## Statement

If $X$ is [first countable](../properties/first-countable.md) and $Y$ is a [Fréchet–Urysohn](../properties/frechet-urysohn.md) space with [countable strong fan tightness](../properties/countable-strong-fan-tightness.md), then the [products](../operators/product.md) $X\times Y$ and $Y\times X$ are Fréchet–Urysohn.

## Proof

*Claim. Let $y\in Y$, and let $B_0,B_1,\dots$ be subsets of $Y$ with $y\in\overline{B_n}$ for every $n$. Then there are indices $k_i\to\infty$ and points $w_i\in B_{k_i}$ with $w_i\to y$.*

Call a point $b$ *bad* if it lies in every neighbourhood of $y$. If infinitely many of the sets $B_n$ contain a bad point, choose a bad point from each of them. These points converge to $y$. Otherwise there is an $N$ such that $B_n$ contains no bad point for $n\ge N$.

By countable strong fan tightness there are points $b_n\in B_n$ for $n\ge N$ such that $y$ lies in the closure of $\{b_n:n\ge N\}$. Since $Y$ is Fréchet–Urysohn, there is a sequence $(w_i)$ in this set that converges to $y$. Write $w_i=b_{k_i}$ with $k_i\ge N$. We show that $k_i\to\infty$. Let $m\in\mathbb N$. None of the finitely many points $b_n$ with $N\le n<m$ is bad, so $y$ has a neighbourhood that contains none of them. This neighbourhood contains $w_i$ for all sufficiently large $i$, and for such $i$ we have $k_i\ge m$. This proves the claim.

*The product.* Let $A\subseteq X\times Y$ and $(x,y)\in\overline A$. Let $U_0\supseteq U_1\supseteq\cdots$ be a neighbourhood base at $x$, and let
$$B_n=\{w\in Y:(u,w)\in A\text{ for some }u\in U_n\}.$$
For every neighbourhood $V$ of $y$ the set $U_n\times V$ meets $A$, and so $V$ meets $B_n$. Hence $y\in\overline{B_n}$ for every $n$. By the claim there are $k_i\to\infty$ and $w_i\in B_{k_i}$ with $w_i\to y$. Choose $u_i\in U_{k_i}$ with $(u_i,w_i)\in A$. For each $n$ we have $u_i\in U_{k_i}\subseteq U_n$ as soon as $k_i\ge n$, so $u_i\to x$. Hence $(u_i,w_i)$ is a sequence in $A$ that converges to $(x,y)$.

The homeomorphism $(x,y)\mapsto(y,x)$ gives the result for $Y\times X$. $\blacksquare$
