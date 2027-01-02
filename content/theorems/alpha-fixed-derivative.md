---
name: 'Four $\alpha$-profiles with the same Cantor–Bendixson derivatives'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, compact, t2, separable, hereditarily-realcompact, finite-cantor-bendixson-rank, strongly-frechet-urysohn]
  operators: [one-point-compactification]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Labelled.chain
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There is a chain of closed subspaces
$$
K_0\subsetneq K_1\subsetneq K_2\subsetneq K_3
$$
where each $K_i$ is a
[compactified Ψ-space with Cantor labels](labelled-psi-compactification.md).
The four first [Cantor–Bendixson derivatives](../glossary/cantor-bendixson-derivative.md)
coincide as sets of points, and so do the four second derivatives.
Their $\alpha$-properties are as follows.

| Space | $\alpha_1$ | $\alpha_{1.5}$ | $\alpha_2$ | $\alpha_3$ | $\alpha_4$ |
|---|---|---|---|---|---|
| $K_0$ | Yes | Yes | Yes | Yes | Yes |
| $K_1$ | No | Yes | Yes | Yes | Yes |
| $K_2$ | No | No | Yes | Yes | Yes |
| $K_3$ | No | No | No | Yes | Yes |

## Proof

**Joining two labelled families.** Write $A_x,B_x$ for their traces
over $x\in 2^{\mathbb N}$. Keep the two countable sets of isolated
points disjoint and take $A_x\cup B_x$ as the new trace over $x$.
The old labellings together converge to $x$ on this union. In the
new compactum each old compactum occurs as a closed subspace, by
retaining its own isolated points and all the tips and infinity.
Indeed the trace on each old ground set gives exactly the old
neighbourhoods of its tips. The omitted points are isolated, so the
inclusion of Ψ-spaces is a closed embedding. Its inverse image of
every compact set is compact, so the inclusion extends continuously
at infinity. A continuous injection from a compact space to a
Hausdorff space is a closed embedding.

The two images cover the new space. They meet in precisely the
tips and infinity, the first derivative of each space. Each tip is
a limit of its infinite trace, and each neighbourhood of infinity
contains all but finitely many tips by the
[convergence test](compact-psi-convergence.md). Thus the derivative
has size $\mathfrak c$. Every tip is isolated among these points,
so the second derivative is precisely $\{\infty\}$.
By the [closed cover theorem](alpha-closed-cover.md), an
$\alpha$-property holds in the join exactly when it holds in both
summands.

**Choosing the four families.** For the first two take the constructions
with [$\alpha_1$](alpha-1-labelled-psi.md) and with
[$\alpha_{1.5}$ but not $\alpha_1$](alpha-1-5-labelled-psi.md).
For the last two use the [interval traces](q-set-middle-alpha-gaps.md)
with $r(k)=k$ and $r(k)=0$, respectively. Here
[$\mathfrak p=\mathfrak t$](pseudo-intersection-number-eq-tower-number.md),
[$\mathfrak t\le\mathfrak b$](tower-number-le-bounding-number.md)
and [$\mathfrak b\le\mathfrak c$](bounding-number-bounds.md),
so $\mathfrak t=\mathfrak b=\mathfrak c$. The
[unbounded enumerations with almost decreasing ranges](unbounded-almost-decreasing-enumerations.md)
can therefore be indexed bijectively by all Cantor labels. The
interval argument deciding $\alpha_2$ and ruling out $\alpha_{1.5}$
uses only distinctness of the labels. The labels on isolated points
are arbitrary extensions of their finite strings, giving convergence
on each trace and hence $\alpha_3$ in both compacta.

Start with the first family and join the remaining families to it
in order. Each step keeps all non-isolated points and adds exactly
one more failure in the $\alpha$-chain. The inclusions must be strict
because the profiles differ. $\blacksquare$

The common first derivative has size $\mathfrak c$ and the common
second derivative is a singleton, so the third derivatives are
empty. By the [labelling theorem](labelled-psi-compactification.md)
each compactum is Hausdorff, separable,
[hereditarily realcompact](../properties/hereditarily-realcompact.md)
and [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

These are all possible patterns on **any** subspace of $K_3$, since
[$\alpha_3$ passes to subspaces](alpha-properties-hereditary.md).
