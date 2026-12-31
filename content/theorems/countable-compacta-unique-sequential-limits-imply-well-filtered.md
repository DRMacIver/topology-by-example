---
name: Unique sequential limits and countable compact subsets imply well-filteredness
kind: implication
hypotheses: [compact-sets-countable, unique-sequential-limits]
conclusion: well-filtered
status: lean
lean: TopologyByExample.CompactSetsCountable.wellFiltered
---
## Statement

Suppose [every compact subset is countable](../properties/compact-sets-countable.md)
and [sequential limits are unique](../properties/unique-sequential-limits.md).
Then the space is [well-filtered](../properties/well-filtered.md).

## Proof

Let $\mathcal K$ be a nonempty filtered family of compact saturated sets
whose intersection lies in an open set $U$. Suppose no member of the
family lies in $U$.

Fix $K_0\in\mathcal K$ and enumerate $K_0\setminus U$ as
$x_0,x_1,\ldots$, allowing repetitions. For each $n$ some member
of the family omits $x_n$. By filteredness we may therefore choose
$K_{n+1}\in\mathcal K$ contained in $K_n$ and omitting $x_n$.

Choose $y_n\in K_n\setminus U$. Since $K_0$ is
[sequentially compact](compact-countable-implies-sequentially-compact.md),
some subsequence converges to $x\in K_0$. Then $x\notin U$, so $x=x_m$
for some $m$. A tail of this subsequence lies in $K_{m+1}$. Sequential
compactness of $K_{m+1}$ gives a further subsequence converging to a
point there. By uniqueness this point is $x_m$, although $K_{m+1}$
omits $x_m$. $\blacksquare$
