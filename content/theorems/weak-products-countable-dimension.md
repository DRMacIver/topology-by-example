---
name: 'Countable dimension of weak products'
kind: general
concerns: {properties: [countable-dimensional, t1]}
status: lean
lean: TopologyByExample.WeakProduct.countable_dimensional_iff
---
## Statement

A [weak product](weak-products-normality.md) $\sigma_b$ of T₁ spaces
is [countable-dimensional](../properties/countable-dimensional.md)
if and only if every factor is countable-dimensional.

## Proof

*From the factors to the weak product.* For each finite set $F$ of
indices choose a cover $(U_{F,m})_{m\in\mathbb N}$ of the
$F$-subproduct by zero-dimensional subspaces. Indeed, take products
of members of the given covers of the factors. Only countably many
choices occur, and products of clopen base sets give clopen bases
for the pieces.

Writing $S(x)=\{i:x_i\ne b_i\}$, cover $\sigma_b$ by the sets
$$
 Y_{n,m}=\{x:|S(x)|=n,\ x|_{S(x)}\in U_{S(x),m}\}.
$$
On $Y_{n,m}$ the support $S(x)$ is locally constant. Requiring a
nearby tuple to differ from the centre at each of these $n$ coordinates
is an open condition by the T₁ hypothesis and leaves no room for
another difference. Thus $Y_{n,m}$ has a clopen partition by supports.
The piece of support $F$ embeds in $U_{F,m}$ by restriction, with
inverse on its image given by filling the other coordinates from $b$.
Clopen bases of the pieces together form one for $Y_{n,m}$.

*From the weak product to each factor.* Varying a single coordinate at
the centre embeds its factor. A countable cover by zero-dimensional
subspaces restricts to one on this copy. $\blacksquare$
