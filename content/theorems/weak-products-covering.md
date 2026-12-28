---
name: 'Covering properties of weak products from their finite subproducts'
kind: general
concerns: {properties: [t1, regular, lindelof, meta-lindelof, metacompact, paracompact]}
status: lean
lean: TopologyByExample.WeakProduct.cover_tests
---
## Statement

Let $\sigma_b$ be a [weak product](weak-products-normality.md) of
[T₁](../properties/t1.md) spaces $X_i$. Each of the following
properties holds in $\sigma_b$ if and only if it holds in every
finite subproduct.

- [Lindelöf](../properties/lindelof.md)
- [Meta-Lindelöf](../properties/meta-lindelof.md)
- [Metacompact](../properties/metacompact.md)

If the factors are also [regular](../properties/regular.md), the
same holds for [paracompactness](../properties/paracompact.md).

## Proof

*From finite subproducts to the weak product.* Fix an open cover
$\mathcal U$ of $\sigma_b$. For each finite set $F$ of indices
identify the $F$-subproduct with the face where all entries off
$F$ equal their central values. Denote projection to this face by
$\pi_F$.

Cover the face by traces of basic cylinders refining $\mathcal U$.
Choose an open refinement on the face that is countable,
point-countable, point-finite or locally finite according to the
property in question. Pull back this refinement by $\pi_F$. For
each resulting open set $V$ fix a cylinder $C$ and $U\in\mathcal U$
with $\pi_F(V)\subseteq C\subseteq U$. Let $H$ be $F$ together
with all the coordinates tested in $C$. These data depend on
the chosen member $V$ of the indexed refinement.

Construct open families $\mathcal A_n(F)$ on the whole weak
product simultaneously for all finite $F$. For each $V$ put
$V\cap U$ in $\mathcal A_0(F)$. For each
$W\in\mathcal A_n(H)$ put in $\mathcal A_{n+1}(F)$ the set
$$
    V\cap W\cap\{x:x_i\ne b_i\text{ for some }i\in H\setminus F\}.
$$
The last condition is open by the T₁ hypothesis. Each set at
every level refines $\mathcal U$.

For $x\in V\setminus U$ that last condition must hold, since
$\pi_F(x)\in C$ and $x\notin C$. The number $r$ of noncentral
entries of $x$ outside $F$ then strictly decreases on passing to
$H$. Induction on $r$ proves that some level covers $x$. Conversely
membership at level $n$ requires $r\ge n$, by induction on $n$.

Each level retains the chosen family condition. In particular, in
the locally finite case first take a neighbourhood meeting only
finitely many parent sets $V$, then shrink it for each such parent
to meet only finitely many members of the corresponding child
family. For the pointwise conditions count the parents and then
the children at the point itself.

Take the union of the levels at $F=\varnothing$. This still gives
a countable or point-countable refinement in the first two cases.
In the point-finite case only finitely many levels can contain any
given point. In the last case the refinement is a countable union
of locally finite open families. The weak product is regular as a
subspace of a regular product, so the
[open refinement criterion](sigma-locally-finite-open-refinements.md)
applies.

*From the weak product to finite subproducts.* Each face is closed
by the T₁ hypothesis. All four properties pass to closed subspaces.
Extend each relatively open set to an open set, add the open
complement of the face and restrict the resulting subcover or
refinement back to the face. $\blacksquare$
