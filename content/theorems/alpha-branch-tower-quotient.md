---
name: 'A closed quotient destroying $\alpha_2$ at the size of a generalised tower'
kind: general
concerns:
  properties: [alpha-1-5, alpha-2, alpha-3, pseudonormal, compact, t2]
  operators: [one-point-compactification]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Branch.generalized_tower_quotient
---
## Statement

Let $X\subseteq\mathbb N^{\mathbb N}$ be an
[$\aleph_1$-generalised tower](alpha-interval-lower.md).
Identify subsets of $\mathbb N$ with their characteristic
functions in [Cantor space](../spaces/cantor-set/index.md). Put
$$
Y=\{x[\mathbb N]:x\in X\},\qquad L=\mathrm{Fin}\cup Y,
$$
where $\mathrm{Fin}$ consists of all finite subsets of $\mathbb N$.
Write $\Psi(T)$ for the [Ψ-space of the branches](../families/psi-spaces/index.md)
of $T$, with tip $p_z$ for label $z$, and $K(T)$ for its
[one-point compactification](../operators/one-point-compactification.md).

Then $|L|=|Y|=|X|$ and $L$ has the
[Gerlits–Nagy property](selection-principles.md).

* $K(L)$ has [$\alpha_2$](../properties/alpha-2.md) and fails
  [$\alpha_{1.5}$](../properties/alpha-1-5.md).
  The puncture $\Psi(L)$ [fails pseudonormality](../properties/pseudonormal.md).
* $K(Y)$ has [$\alpha_3$](../properties/alpha-3.md) and fails
  $\alpha_2$. The puncture $\Psi(Y)$ is pseudonormal.

There is a closed continuous surjection $q:K(L)\to K(Y)$
fixing $\infty$, all nodes and all tips $p_z$ with $z\in Y$,
and sending every $p_z$ with $z\in\mathrm{Fin}$ to $\infty$.
The fibre over $\infty$ is homeomorphic to the one-point
compactification of discrete $\mathbb N$. Every other fibre
is a singleton.

## Proof

The [cardinality calculation](alpha-branch-tower-size.md) gives
both equalities. The
[selection theorem for open $\omega$-covers](alpha-branch-tower-gerlits-nagy.md)
gives the Gerlits–Nagy property of $L$. The assertions about the
compacta and their punctures follow from the
[effect of deleting the finite sets](alpha-branch-tower-transition.md).

Every element of $X$ is strictly increasing, so its range is
infinite. Hence $L\setminus Y=\mathrm{Fin}$. This set is
countably infinite, being the union of the finite power sets
of $[0,k)$ for $k\in\mathbb N$ and containing every singleton.
Apply the [countable deletion theorem](alpha-branch-delete-quotient.md)
to $Y\subseteq L$. It gives $q$ with the stated action and
singleton fibres away from $\infty$.

In the remaining fibre the deleted tips are isolated, and the
neighbourhoods of $\infty$ contain all but finitely many of
them. Every cofinite set of tips together with $\infty$ is
open in the fibre. Enumerating these tips therefore identifies
the fibre with the one-point compactification of discrete
$\mathbb N$. $\blacksquare$
