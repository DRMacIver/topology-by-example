---
name: Products of finite-dimensional spaces with finite spaces
kind: transfer
operator: product
clauses:
  - [~arg1.finite-dimensional, ~arg2.finite, result.finite-dimensional]
  - [~arg1.finite, ~arg2.finite-dimensional, result.finite-dimensional]
status: lean
lean: TopologyByExample.finiteDimensionalSpace_prod_of_finite_right
lean_proof: >-
  ⟨TopologyByExample.finiteDimensionalSpace_prod_of_finite_right,
   TopologyByExample.finiteDimensionalSpace_prod_of_finite_left⟩
---
## Statement

The [product](../operators/product.md) of a
[finite-dimensional](../properties/finite-dimensional.md) space $X$
and a [finite](../properties/finite.md) space $Y$ is finite-dimensional.

## Proof

Let $\dim X\leq d$ and take a finite open cover $(U_i)$ of $X\times Y$.
For each $y\in Y$ shrink the traces of this cover on $X\times\{y\}$
to an open cover $(V_{y,i})$ of $X$ of multiplicity at most $d+1$.
Write $N_y$ for the least open neighbourhood of $y$ in $Y$. Then
$V_{y,i}\times N_y\subseteq U_i$, since every open neighbourhood of
$(x,y)$ contains $\{x\}\times N_y$.

The sets $\bigcup_{y\in Y}V_{y,i}\times N_y$ give an open shrinking.
For any $(x,z)$ and any fixed $y$ there are at most $d+1$ indices $i$
with $x\in V_{y,i}$. Hence the multiplicity is at most $|Y|(d+1)$.
$\blacksquare$
