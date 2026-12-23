---
name: A closed discrete family with a Cantor set of restrictions
status: lean
lean: TopologyByExample.ParameterizedHL.madPsiSpace_discrete_cantor_codes
---
## Statement

There is an injection $F\colon 2^{\mathbb N}\to C_p(\Psi)$ with closed,
discrete, nowhere dense range such that $r\circ F$ is a closed embedding
into $\mathbb R^{\mathbb N}$ and its image is analytic.

## Proof

For $x\in 2^{\mathbb N}$ let $A_x$ be the set of codes of its initial
segments in the [construction of $\Psi$](../../mad-psi-space/index.md).
Take $F(x)$ to be the characteristic function of
$\{p_{A_x}\}\cup A_x$. This set is open. Its complement is open too,
since any other member of the almost-disjoint family meets $A_x$ in
only finitely many points. Thus $F(x)$ is continuous. Evaluation at
$p_{A_x}$ distinguishes $F(x)$ from all other members of the family
and isolates it in the range.

For each $n$, membership of $n$ in $A_x$ depends on a finite initial
segment of $x$. Distinct branches have distinct sets of initial segments.
Thus $r\circ F$ is a continuous injection of a compact space into a
Hausdorff space, hence a closed embedding. Its image is analytic,
meaning a continuous image of Baire space in this nonempty case.
Indeed $2^{\mathbb N}$ is such an image by taking each coordinate
modulo two.

The isolated points are [dense in $\Psi$](../../mad-psi-space/separable.md).
Two continuous real functions agreeing there agree everywhere, so $r$
is injective. It is continuous by the definition of the pointwise topology.
Consequently the range of $F$ is the inverse image under $r$ of the
closed range of $r\circ F$. It has empty interior since adding arbitrarily
small positive constants to a member gives functions outside the family.
$\blacksquare$
