---
name: Weakly first countable products with Alexandrov spaces
kind: transfer
operator: product
clauses:
  - [~arg1.weakly-first-countable, ~arg2.alexandrov, result.weakly-first-countable]
exchange: true
status: lean
lean: TopologyByExample.RadialMore.weak_prod_alexandrov
lean_proof: "fun _ _ ↦ TopologyByExample.RadialMore.weak_prod_alexandrov"
---
## Statement

The [product](../operators/product.md) of a [weakly first countable](../properties/weakly-first-countable.md)
space and an [Alexandrov](../properties/alexandrov.md) space is weakly first countable.

The same holds with the two factors exchanged.

## Proof

Let $B_n(x)$ be a decreasing weak base on $X$, and let $N_y$ be the least
open neighbourhood of $y$ in $Y$. We use $B_n(x)\times N_y$ at $(x,y)$.

Suppose $U$ is open and $(x,y)\in U$. Its section $U_y=\{a:(a,y)\in U\}$
is open, so it contains some $B_n(x)$. For each $a\in B_n(x)$ the open
section $\{b:(a,b)\in U\}$ contains $y$, hence contains $N_y$.
Thus $B_n(x)\times N_y\subseteq U$.

Conversely, suppose each $(x,y)\in U$ has some $B_n(x)\times N_y\subseteq U$.
Each $U_y$ is open by the weak base test in $X$. Also $U_y\times N_y\subseteq U$
since $a\in B_n(a)$ for every $a$ and $n$. These open rectangles cover $U$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
