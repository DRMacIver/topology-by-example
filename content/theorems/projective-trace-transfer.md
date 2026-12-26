---
name: Traces from a map to complex projective space
kind: general
concerns: {properties: [rationally-acyclic, fixed-point-property]}
status: lean
lean: TopologyByExample.BlowUp.CP.trace_of_map
---
## Statement

Let $1\le k\le n$ and let $X$ be a nonempty space with
$H_2(X;\mathbb Q)$ and $H_{2k}(X;\mathbb Q)$ both one-dimensional.
Suppose $p:X\to\mathbb{CP}^n$ is continuous and induces a surjection
on $H_{2k}(-;\mathbb Q)$. For every continuous self-map $f$ of $X$,
$$
\operatorname{tr}(f_*|H_{2k}(X;\mathbb Q))
=\bigl(\operatorname{tr}(f_*|H_2(X;\mathbb Q))\bigr)^k.
$$

## Proof

Work over $\mathbb Q$. Choose a nonzero class
$u\in H^2(\mathbb{CP}^n)$. We first show $u^k\ne 0$.

Regard a point in [complex projective space](../families/complex-projective-spaces/index.md)
as a nonzero polynomial of degree at most $n$ up to nonzero scalar,
using the coefficients as coordinates. Multiplication of $k$ linear
polynomials, followed by multiplication by $T^{n-k}$, gives a map
$$
\mu:(\mathbb{CP}^1)^k\longrightarrow \mathbb{CP}^n.
$$
Here linear factors may be nonzero constants. The product is nonzero
and scaling the factors scales the product. The coefficient formulas
are continuous and the quotient maps to projective spaces are open,
so the product map descends continuously.

Fix all factors but the $i$th at $[T]$. The resulting map is the
inclusion of the coordinate projective line on the last two
coordinates. It induces an isomorphism on second homology. Indeed,
start the [cell filtration](../families/complex-projective-spaces/values/cw.md)
with those coordinates, so all remaining cells have dimension at
least four.

By the Künneth formula, $\mu^*u=u_1+\cdots+u_k$ with $u_i$ pulled
back from the $i$th factor. Each $u_i$ is nonzero by the restriction
just computed. All $u_i^2$ vanish, and $u_1\cdots u_k\ne 0$ by
Künneth. The classes commute since their degrees are even, so
$\mu^*(u^k)=k!\,u_1\cdots u_k\ne 0$.

Surjectivity of $p_*$ in degree $2k$ implies injectivity of $p^*$
there by duality over a field. Thus $(p^*u)^k\ne0$. The two classes
$p^*u$ and $(p^*u)^k$ span the respective cohomology groups.
If $f^*$ multiplies the first by $t$, it multiplies the second by
$t^k$. The traces agree with those on homology. $\blacksquare$
