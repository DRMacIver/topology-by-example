---
name: Products of Baire spaces with compact Hausdorff spaces
kind: transfer
operator: product
clauses:
  - [~arg1.compact, ~arg1.t2, ~arg2.baire, result.baire]
exchange: true
status: lean
lean: TopologyByExample.baireSpace_prod_of_compactSpace_left
lean_proof: "fun _ _ _ ↦ TopologyByExample.baireSpace_prod_of_compactSpace_left"
---
## Statement

The [product](../operators/product.md) of a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space $K$ and a [Baire space](../properties/baire.md) $Y$ is a
Baire space.

The same holds with the two factors exchanged.

## Proof

Let $O_0,O_1,\ldots$ be dense open subsets of $K\times Y$, and let $U\subseteq K$ and $V\subseteq Y$
be nonempty open sets. We find a point of $U\times V$ in all $O_n$.

We construct families $\mathcal V_n$ of disjoint nonempty open subsets of $V$ with dense union in
$V$, and for each $G\in\mathcal V_n$ a nonempty open set $U_G\subseteq K$ with $\overline{U_G}\times
G\subseteq O_n$. For $n\ge1$ each $G\in\mathcal V_n$ is contained in a member $G'$ of $\mathcal
V_{n-1}$ with $\overline{U_G}\subseteq U_{G'}$. For $n=0$ we require $\overline{U_G}\subseteq U$.

To carry out one step, let $G'\in\mathcal V_{n-1}$, or for $n=0$ take $G'=V$ and $U_{G'}=U$. Let
$G''$ be a nonempty open subset of $G'$. The open set $O_n$ meets $U_{G'}\times G''$, so it contains
a product $A\times G$ of nonempty open sets with $A\subseteq U_{G'}$ and $G\subseteq G''$. As $K$ is
regular, there is a nonempty open set $U_G$ with $\overline{U_G}\subseteq A$. A maximal disjoint
family of sets $G\subseteq G'$ obtained in this way has dense union in $G'$. Let $\mathcal V_n$ be
the union of these families over all $G'$.

The open subspace $V$ of $Y$ is a Baire space, so some $y\in V$ lies in the union of $\mathcal V_n$
for every $n$. Let $G_n\in\mathcal V_n$ contain $y$. By disjointness $G_n\subseteq G_{n-1}$ is the
inclusion used in the construction, so the nonempty compact sets $\overline{U_{G_n}}$ decrease. A
point $x$ in their intersection lies in $U$, and $(x,y)\in\overline{U_{G_n}}\times G_n\subseteq O_n$
for all $n$.

Exchanging the two factors changes the product only by a homeomorphism, which gives the same for the
other order. $\blacksquare$
