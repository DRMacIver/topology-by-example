---
name: 'Disjoint families of incompatible pairs for $\alpha_4$'
kind: general
concerns:
  properties: [alpha-3, alpha-4, strongly-frechet-urysohn, frechet-urysohn, sequential, countable-strong-fan-tightness, almost-discrete, countable, t2]
  operators: [product, countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Arity.incompatible_classes
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Let $U$ and $V$ each have size at most $2^{\mathfrak c}$.
There are pairwise nonhomeomorphic countable
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
spaces $X_{u,v}$ for $(u,v)\in U\times V$, each failing
[$\alpha_3$](../properties/alpha-3.md).

For any $f:J\to U\times V$, write $f(j)=(u_j,v_j)$ and
$X_f=\prod_{j\in J}X_{u_j,v_j}$. Say that $f$ *avoids conflicts*
if $u_i=u_j$ implies $v_i=v_j$ for all $i,j\in J$.

* $X_f$ has [$\alpha_4$](../properties/alpha-4.md) if and only if
  $|J|<\mathfrak c$ and $f$ avoids conflicts.
* $X_f$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
  if and only if $J$ is countable.
* Each of [sequentiality](../properties/sequential.md), the
  [Fréchet–Urysohn property](../properties/frechet-urysohn.md)
  and the strong Fréchet–Urysohn property holds in $X_f$ if and
  only if $J$ is countable and $f$ avoids conflicts.

## Proof

For each $u\in U$ take a copy of the
[family of mutually incompatible spaces](alpha-4-incompatible-family.md)
restricted to $|V|$ members. Its product criterion has a
[description by common answers](alpha-4-arbitrary-families.md).
Use the [independent families theorem](alpha-4-independent-families.md).
For $|J|<\mathfrak c$ the subproduct with first index $u$ has
$\alpha_4$ exactly when all second indices in this subproduct agree.
Requiring this for every $u$ gives precisely the absence of conflicts.
Thus all three criteria hold.

The resulting pattern on $U\times V$ also admits a description by
common answers. Since $|U\times V|\le 2^{\mathfrak c}$ we can
[require the spaces to be pairwise nonhomeomorphic](alpha-4-distinct-factors.md).
$\blacksquare$

With $V=\{0,1\}$ this gives $|U|$ disjoint pairs
$(X_{u,0},X_{u,1})$. A product with fewer than $\mathfrak c$ factors
fails $\alpha_4$ exactly when it includes both spaces in at least one
of the pairs.
