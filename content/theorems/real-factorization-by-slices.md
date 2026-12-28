---
name: 'Real factorisation from a locally constant family of slices'
kind: general
status: lean
lean: TopologyByExample.TaggedRows.Factor.descent
concerns: {properties: [admits-topological-group-structure, p-space, t2]}
---
## Statement

Let $G$ be a Lindelöf P-group and $H$ an
[$\mathbb R$-factorizable group](real-factorization-narrow.md).
If $f:G\times H\to\mathbb R$ is continuous and
$F(x)=f(x,-)$ is locally constant as a function of $x$,
then $f$ factors continuously through a continuous homomorphism
onto a second countable Hausdorff group.

## Proof

*The first factor.* Put
$$
N=\{u\in G:F(aub)=F(ab)\text{ for every }a,b\in G\}.
$$
This is a normal subgroup. One may delete two successive
elements of $N$ one at a time. For the inverse of $u$ apply
the defining equality with $au^{-1}$ in place of $a$.
For conjugation replace $a,b$ by $ag,g^{-1}b$.

The equality defining $N$ is open in $(a,b,u)$ by local
constancy. It holds on $G^2\times\{1\}$. Since
[$G^2$ is Lindelöf](p-space-lindelof-product.md), choose
countably many open rectangles about points there on which
the equality holds and whose first factors cover $G^2$.
Intersect their last factors. This gives a neighbourhood of
$1$ contained in $N$ by the P-space property. Thus $G/N$ is
discrete, and countable by Lindelöfness. The function $F$ is
constant on each coset.

*The second factor.* For every coset $c$ choose a representative
$x_c$. Factor $f(x_c,-)=g_c\circ q_c$ using real factorisation
of $H$. Combine the $q_c$ into a homomorphism $q$ onto a
subgroup $A$ of the product of their target groups. The
subgroup is second countable and Hausdorff since there are
only countably many cosets. Use the product of the quotient
map $G\to G/N$ with $q$. The required function on
$(G/N)\times A$ sends $(c,z)$ to $g_c(z_c)$ and is continuous
because $G/N$ is discrete. $\blacksquare$
