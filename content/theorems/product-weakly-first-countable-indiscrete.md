---
name: Weakly first countable products with indiscrete spaces
kind: transfer
operator: product
conditions: [arg2.nonempty]
clauses:
  - [~arg1.weakly-first-countable, ~arg2.indiscrete, result.weakly-first-countable]
exchange: true
status: lean
lean: TopologyByExample.RadialMore.weak_prod_indiscrete
lean_proof: "fun _ _ ↦ TopologyByExample.RadialMore.weak_prod_indiscrete"
---
## Statement

If $X$ is [weakly first countable](../properties/weakly-first-countable.md) and $Y$ is a nonempty
[indiscrete](../properties/indiscrete.md) space, then the [product](../operators/product.md)
$X\times Y$ is weakly first countable.

The same holds with the two factors exchanged.

## Proof

Let $V_n(x)$ be the sets witnessing weak first countability of $X$. Assign to $(x,y)$ the decreasing
sequence $V_n(x)\times Y$ of sets containing it. The open sets of $X\times Y$ are the sets $G\times
Y$ with $G$ open in $X$. If $(x,y)\in G\times Y$ with $G$ open, some $V_n(x)$ is contained in $G$,
and $V_n(x)\times Y\subseteq G\times Y$.

Conversely, suppose that every $(x,y)\in U$ has some $n$ with $V_n(x)\times Y\subseteq U$. Since
$x\in V_n(x)$, the set $U$ contains $\{x\}\times Y$ whenever it meets it. So $U=G\times Y$ for some
$G\subseteq X$. Each $x\in G$ has some $V_n(x)\subseteq G$, so $G$ is open.

Exchanging the two factors changes the product only by a homeomorphism, which gives the same for the
other order. $\blacksquare$
