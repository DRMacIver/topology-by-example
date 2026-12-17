---
name: Bernstein bouquets are meagre
kind: transfer
operator: bernstein-bouquet
clauses: [[~result.second-category]]
status: lean
lean: TopologyByExample.BernsteinBouquet.meagre
lean_proof: "fun h ↦ h TopologyByExample.BernsteinBouquet.meagre"
---
## Statement

Every [Bernstein bouquet](../operators/bernstein-bouquet.md) is
[meagre](../properties/second-category.md).

## Proof

Since [$B$ is meagre](../spaces/bernstein-connected-set/second-category.md),
cover $B$ by countably many closed nowhere dense sets $C_n$.
We may assume each contains $p$ by adjoining a fixed member of the
cover containing $p$ to every $C_n$.

Let $F_n$ consist of all functions in the bouquet whose values lie in
$C_n$. Each $F_n$ is closed by
[continuity of the coordinate evaluations](bernstein-bouquet-metrizable.md).
If a nonempty open subset of the bouquet were contained in $F_n$, it
would meet some branch $e_i[B]$. Its inverse image under $e_i$ would
be a nonempty open subset of $B$ contained in $C_n$, a contradiction.
Thus the $F_n$ are nowhere dense. They cover the bouquet, since every
function in it takes at most one value other than $p$. $\blacksquare$
