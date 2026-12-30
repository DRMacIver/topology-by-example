---
name: 'A countable network in a separable factor of a monotonically normal product'
kind: transfer
operator: product
clauses:
  - [~arg1.separable, ~result.monotonically-normal, arg2.countable-sets-closed, arg1.countable-network]
exchange: true
lean_proof: >-
  fun a h ↦ or_iff_not_imp_left.mpr
    (@TopologyByExample.OstaszewskiFan.network X Y _ _ a h)
status: lean
lean: TopologyByExample.OstaszewskiFan.network
---
## Statement

Suppose $X\times Y$ is
[monotonically normal](../properties/monotonically-normal.md),
$Y$ has a [nonclosed countable subset](../properties/countable-sets-closed.md)
and $X$ is [separable](../properties/separable.md).
Then $X$ has a [countable network](../properties/countable-network.md).
The same holds with the factors exchanged.

## Proof

Take a countable dense set $D\subseteq X$. Use the countable set
$E\subseteq Y$, the point $b\in\overline E\setminus E$ and the
horizontal sections $W_e(a)$ from the
[diagonal argument](product-monotonically-normal-diagonal.md).
For $e\in E$ and $d\in D$ put
$$
N_{e,d}=\{a\in X:d\in W_e(a)\}.
$$

Given $x\in U$ with $U$ open, that argument supplies neighbourhoods
$P$ of $x$ and $T$ of $b$ such that for $e\in E\cap T$ every $W_e(a)$
meeting $P$ has $a\in U$. Choose such an $e$, then choose
$d\in D\cap P\cap W_e(x)$. Now $x\in N_{e,d}\subseteq U$, giving a
countable network. Exchanging coordinates proves the other assertion.
$\blacksquare$
