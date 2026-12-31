---
name: 'A product preserving $\alpha_{1.5}$ when one factor has no nontrivial convergent sequence'
kind: transfer
operator: product
clauses:
  - [~arg1.alpha-1-5, arg2.has-nontrivial-convergent-sequence, result.alpha-1-5]
exchange: true
status: lean
lean: TopologyByExample.Alpha.half_prod_of_no_sequence
lean_proof: >-
  fun h ↦ or_iff_not_imp_left.mpr (TopologyByExample.Alpha.half_prod_of_no_sequence h)
---
## Statement

Suppose $X$ has [$\alpha_{1.5}$](../properties/alpha-1-5.md) and
$Y$ has no [convergent sequence of distinct points](../properties/has-nontrivial-convergent-sequence.md).
Then $X\times Y$ has $\alpha_{1.5}$. The same holds in the opposite
order.

## Proof

Let $S_n$ be pairwise disjoint countably infinite sets converging to
$(x,y)$. Write $K$ for the intersection of all neighbourhoods of $y$.
It is finite, since any sequence of distinct points of $K$ would
converge to $y$.

*Reducing to finitely many slices.* Each $S_n$ has finite projection
to $Y$. Indeed, if the projection were infinite, enumerating it
without repetition would give a sequence tending to $y$, since only
finitely many points project outside any given neighbourhood. Each
projected value outside $K$ is omitted by some neighbourhood and
thus occurs only finitely often in $S_n$. Consequently almost all
of $S_n$ lies in $X\times K$.

*Selecting on the slices.* Begin with all the row indices. For each
$z\in K$, in turn, consider the sets
$$
T_n(z)=\{a:(a,z)\in S_n\}
$$
for the remaining indices $n$. They are disjoint and each has only
finitely many points outside any neighbourhood of $x$. If infinitely
many of them are finite, retain those indices and take $A_z=\varnothing$.
Otherwise apply $\alpha_{1.5}$ to the infinite ones and retain an
infinite set of indices for which $T_n(z)\setminus A_z$ is finite,
where $A_z$ is the converging set obtained.

After these finitely many steps, put $A=\bigcup_{z\in K}A_z$. The set
$$
\left(\bigcup_n S_n\right)\cap(A\times K)
$$
almost contains each row with surviving index, and hence is countably
infinite. For every neighbourhood $U$ of $x$ the set $A\setminus U$
is finite, and every neighbourhood of $y$ contains $K$. This proves
convergence in the product. Exchanging coordinates is a homeomorphism.
$\blacksquare$
