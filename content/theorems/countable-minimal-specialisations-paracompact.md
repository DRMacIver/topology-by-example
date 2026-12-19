---
name: Paracompactness from countable minimal specialisation classes
kind: general
concerns:
  properties: [pseudonormal, lindelof, paracompact]
status: lean
lean: TopologyByExample.MinimalSeparation.paracompact_of_minimal
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md) and
[Lindelöf](../properties/lindelof.md). Suppose every $x\in X$ has a
specialisation $y\in\overline{\{x\}}$ such that $\overline{\{y\}}$
is countable and all its points are topologically indistinguishable from $y$.
Then $X$ is [paracompact](../properties/paracompact.md).

## Proof

Given an open cover, for each $x$ choose such a $y$ and a member $U$
containing $y$. Then $\overline{\{y\}}\subseteq U$. Pseudonormality
separates $\overline{\{y\}}$ and $X\setminus U$ by disjoint open sets.
The first of these sets $V$ contains $x$ since it contains $y$, and
$\overline V\subseteq U$.

If $X$ is empty the claim is immediate. Otherwise take countably many
such pairs $(V_n,U_n)$ with the $V_n$ covering $X$, allowing repetitions.
Put
$$
W_n=U_n\setminus\bigcup_{i<n}\overline{V_i}.
$$
These open sets refine the cover. Each point belongs to $W_n$ for the
first $n$ with the point in $\overline{V_n}$. Each $V_n$ meets only
sets $W_j$ with $j\le n$, proving local finiteness. $\blacksquare$
