---
name: Products of countably compact Fréchet–Urysohn spaces with first-countable spaces
kind: transfer
operator: product
clauses:
  - [~arg1.first-countable, ~arg2.regular, ~arg2.countably-compact, ~arg2.frechet-urysohn, result.frechet-urysohn]
  - [~arg1.regular, ~arg1.countably-compact, ~arg1.frechet-urysohn, ~arg2.first-countable, result.frechet-urysohn]
status: lean
lean: TopologyByExample.frechetUrysohnSpace_prod_of_countablyCompactSpace_right
lean_proof: "⟨fun _ _ _ _ ↦ TopologyByExample.frechetUrysohnSpace_prod_of_countablyCompactSpace_right, fun _ _ _ _ ↦ TopologyByExample.frechetUrysohnSpace_prod_of_countablyCompactSpace_left⟩"
---
## Statement

If $X$ is [first countable](../properties/first-countable.md) and $Y$ is
[regular](../properties/regular.md), [countably compact](../properties/countably-compact.md) and
[Fréchet–Urysohn](../properties/frechet-urysohn.md), then the [products](../operators/product.md)
$X\times Y$ and $Y\times X$ are Fréchet–Urysohn.

## Proof

*Claim. Let $y\in Y$, and let $B_0,B_1,\dots$ be subsets of $Y$ with $y\in\overline{B_n}$ for every $n$. Then
there are indices $n_i\to\infty$ and points $u_i\in B_{n_i}$ with $u_i\to y$.*

Call a point $b$ *bad* if it lies in every neighbourhood of $y$. If infinitely many of the sets $B_n$ contain a
bad point, choose a bad point from each of them. These points converge to $y$. Otherwise there is an $N$
such that $B_n$ contains no bad point for $n\ge N$.

Let $P$ be the set of all $p\in Y$ that are cluster points of some sequence $(b_n)$ with $b_n\in B_n$ for every
$n$. We show that $y\in\overline P$. Let $V$ be a neighbourhood of $y$. Since $Y$ is regular, $V$ contains a
closed neighbourhood $C$ of $y$. Choose $b_n\in B_n\cap C$ for every $n$. Since $Y$ is countably compact, the
sequence $(b_n)$ has a cluster point $p$. As $C$ is closed, $p\in C\subseteq V$, and $p\in P$.

Since $Y$ is Fréchet–Urysohn, there are points $p_k\in P$ with $p_k\to y$. For each $k$ let $(b^k_n)_n$ be a
sequence with $b^k_n\in B_n$ and with cluster point $p_k$. Let
$$E=\{b^k_n:n\ge k\text{ and }n\ge N\}.$$
Every open neighbourhood $V$ of $y$ contains some $p_k$, and so it contains $b^k_n$ for infinitely many $n$.
Hence $y\in\overline E$. Since $Y$ is Fréchet–Urysohn, there is a sequence $(u_i)$ in $E$ that converges to $y$.
Write $u_i=b^{k_i}_{n_i}$ with $n_i\ge k_i$ and $n_i\ge N$. Then $u_i\in B_{n_i}$.

It remains to show that $n_i\to\infty$. Let $m\in\mathbb N$. There are only finitely many points $b^k_n$ with
$k\le n$ and $N\le n<m$. None of them is bad, so each of them is missed by some neighbourhood of $y$. The
intersection of these neighbourhoods is a neighbourhood of $y$, and it contains $u_i$ for all sufficiently large
$i$. For such $i$ we have $n_i\ge m$. This proves the claim.

*The product.* Let $A\subseteq X\times Y$ and $(x,y)\in\overline A$. Let $U_0\supseteq U_1\supseteq\cdots$ be a
neighbourhood base at $x$, and let
$$B_n=\{w\in Y:(u,w)\in A\text{ for some }u\in U_n\}.$$
For every neighbourhood $V$ of $y$ the set $U_n\times V$ meets $A$, and so $V$ meets $B_n$. Hence
$y\in\overline{B_n}$ for every $n$. By the claim there are $n_i\to\infty$ and $w_i\in B_{n_i}$ with $w_i\to y$.
Choose $u_i\in U_{n_i}$ with $(u_i,w_i)\in A$. For each $n$ we have $u_i\in U_{n_i}\subseteq U_n$ as soon as
$n_i\ge n$, so $u_i\to x$. Hence $(u_i,w_i)$ is a sequence in $A$ that converges to $(x,y)$.

The homeomorphism $(x,y)\mapsto(y,x)$ gives the result for $Y\times X$. $\blacksquare$
