---
name: 'Ideals generated from finite sets are countably separated from their orthogonals'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.Generated.bipolar_and_separated
references:
  - source: guevara-uzcategui-2018-orthogonal
    locator: '§§2–3, pp. 4–6'
    note: 'The class generated from the finite-set ideal on the natural numbers and the formula for direct sums.'
  - source: uzcategui-aylwin-2019-ideals
    locator: '§9.2, pp. 20–21, following Question 9.23'
    note: 'The survey credits F. Guevara with countable separation in the single-ideal sense for the class on the natural numbers.'
---
## Statement

The [class $\mathcal G$](transversal-orthogonal-ideal.md) is the
smallest class containing the ideal of finite subsets of each
countable set and closed under bijections,
[orthogonals](transversal-single-ideal.md) and countable direct sums.
This allows finite ground sets and the empty sum. In a *direct sum*
$\mathcal I=\bigoplus_{i\in E}\mathcal I_i$ on disjoint sets $D_i$,
a set belongs to $\mathcal I$ exactly when its intersection with
each $D_i$ belongs to $\mathcal I_i$.

Every $\mathcal I\in\mathcal G$ satisfies
$\mathcal I^{\perp\perp}=\mathcal I$, and the pair
$\mathcal I,\mathcal I^\perp$ is
[countably separated](transversal-separated-pair.md).

## Proof

*Finite-set ideals.* The orthogonal of the finite-set ideal on $D$ is
the power set of $D$. Its orthogonal consists of the finite sets,
as one sees by testing against $D$. The empty set separates every
finite set from every subset of $D$.

*Orthogonals and bijections.* Suppose the conclusions hold for
$\mathcal I$. Taking orthogonals in the identity
$\mathcal I^{\perp\perp}=\mathcal I$ gives
$\mathcal I^{\perp\perp\perp}=\mathcal I^\perp$. Complementing the
separators exchanges $\mathcal I$ and $\mathcal I^\perp$.
A bijection preserves the sizes of intersections and differences,
so it carries orthogonals to orthogonals and separators to separators.

*Direct sums.* Suppose the conclusions hold for each $\mathcal I_i$.
By the [orthogonal formula for a sum](transversal-orthogonal-sums.md)
the sum equals its double orthogonal. For each $i$, take a countable family
$\mathcal L_i$ separating $\mathcal I_i$ from $\mathcal I_i^\perp$.

Given $A\in\mathcal I$ and $B\in\mathcal I^\perp$, the same formula
shows that $B$ meets just finitely many columns $D_i$ and that
$B\cap D_i\in\mathcal I_i^\perp$ in each. In those columns choose
$W_i\in\mathcal L_i$ separating $A\cap D_i$ from $B\cap D_i$.
In every other column take $W_i=D_i$. Then $W=\bigcup_i W_i$
separates $A$ from $B$, since both $A\setminus W$ and $B\cap W$
are finite unions of finite sets.

Only countably many such $W$ are possible. Their complements are
finite unions from the countable family
$$
 \{D_i\setminus L\mid i\in E,\ L\in\mathcal L_i\}.
$$
This proves both conclusions throughout $\mathcal G$. $\blacksquare$

Each ground set is countable, since the operations preserve
countability. Thus every member of $\mathcal G$ is also
[countably separated as a single ideal](transversal-single-ideal.md).
$\blacksquare$

## Applications to convergence

Both transversal dichotomies follow by testing for membership
in $\mathcal G$ [on countable subspaces](transversal-generated-dichotomies.md)
using the converging sets or their orthogonal. In a countable
[Fréchet–Urysohn](../properties/frechet-urysohn.md)
[T₁](../properties/t1.md) space it suffices to test
[either of the two ideals off each point](transversal-generated-punctured.md).
