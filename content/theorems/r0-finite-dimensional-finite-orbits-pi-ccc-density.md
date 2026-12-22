---
name: Density of finite-dimensional R₀ spaces with finitely many orbits under the ccc
kind: implication
hypotheses: [r0, finite-dimensional, finitely-many-orbits, countable-pi-character, countable-chain-condition]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.OrbitIntersections.dimension_finite_ccc
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md)
[R₀](../properties/r0.md) space of
[countable $\pi$-character](../properties/countable-pi-character.md)
satisfying the [countable chain condition](../properties/countable-chain-condition.md).
If $X$ has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md),
it has [density at most $\mathfrak c$](../properties/density-at-most-c.md).

## Proof

Choose one representative of each class of topologically indistinguishable
points. The set $D$ of representatives is dense since open sets are
unions of classes. We bound the number of representatives in each orbit.

*Separating finitely many representatives.* The
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) is $T_1$
by the R₀ condition and has the [same covering dimension](kolmogorov-quotient-covering-dimension.md)
as $X$, say at most $d$. For $d+2$ distinct representatives, their
images in this quotient are distinct. Form an open cover with one set
for each image, obtained by omitting all the other selected images.
Shrink it to an open cover of multiplicity at most $d+1$. Each image
must still lie in its corresponding set. Pulling back gives open
neighbourhoods $V_i$ of the representatives with empty common intersection.

*Counting an orbit.* Fix $p$ in the orbit, and enumerate a local
$\pi$-base $(B_n)$ there, repeating members as necessary. For each
$x\in D$ in this orbit choose a homeomorphism $f_x$ taking $p$ to $x$.
Assign $x$ the box $\prod_n f_x[B_n]$. Given $d+2$ distinct such
points $x_i$, the intersection of $f_{x_i}^{-1}[V_i]$ over $i$
contains $p$, hence contains some $B_n$. At coordinate $n$ the sets
$f_{x_i}[B_n]$ have empty common intersection.

The [bound on boxes of finite multiplicity](ccc-boxes-finite-multiplicity.md)
therefore gives at most $\mathfrak c$ representatives per orbit.
Taking the finite union gives $|D|\le\mathfrak c$. $\blacksquare$
