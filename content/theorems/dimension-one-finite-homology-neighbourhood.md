---
name: "Finitely generated first homology excludes arbitrarily small circles"
kind: general
concerns: {properties: [t2, normal, dim-at-most-one, finitely-generated-homology], spaces: [circle]}
status: lean
lean: TopologyByExample.PolishSpaces.locally_no_circle_of_finite_first_homology
---
## Statement

Let $X$ be a normal Hausdorff space of
[dimension at most one](../properties/dim-at-most-one.md). Suppose
$H_1(X;R)$ is a finitely generated module over a nonzero commutative
Noetherian ring $R$. Each point of $X$ has a neighbourhood containing
no embedded circle.

## Proof

Fix $x\in X$. For each continuous $r:X\to S^1$ equal to $1$ near $x$
take the homomorphism $r_*:H_1(X;R)\to H_1(S^1;R)\cong R$.
The dual of a finitely generated module embeds in a finite power of
$R$ by evaluation on generators, so it is Noetherian. The submodule
spanned by these homomorphisms is therefore spanned by finitely many
of them. Choose a neighbourhood $U$ of $x$ on which the corresponding
maps all equal $1$.

If an embedded circle $C$ lay in $U$, all the homomorphisms above
would vanish on its fundamental class. Separate a point of $C$ other
than $x$ from $x$ by disjoint open sets $V,W$, respectively.
On $C$ take a [degree-one map](circle-supported-degree-one.md)
equal to $1$ outside $V$. Set it equal to $1$ on $X\setminus V$.
The two definitions agree on the overlap of these closed sets.
By [circle extension](circle-extension-dimension-one.md) the map
extends to $X$. It is constant with value $1$ on $W$ but sends the
class of $C$ to $1\in R$, a contradiction. $\blacksquare$
