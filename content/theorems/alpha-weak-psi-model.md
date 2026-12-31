---
name: 'The five local $\alpha$-properties at a point are realised by a Ψ-space with two additional points'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, weakly-first-countable, has-focal-point, compact, countable]
status: lean
lean: TopologyByExample.Alpha.UnderPsi.local_model
---
## Statement

Let $x$ be a point of a countably infinite space $X$. There is an
almost disjoint family $\mathcal B$ of infinite subsets of $\mathbb N$
such that the five local properties at $x$ from [$\alpha_1$](../properties/alpha-1.md)
to [$\alpha_4$](../properties/alpha-4.md) agree with the corresponding
global properties of the [Ψ-space with two additional points](../families/focal-psi-spaces/index.md)
built from $\mathcal B$.

## Proof

Identify $X$ with $\mathbb N$. Let $I$ consist of the sets converging
to $x$, including finite sets. Then $I=I^{\perp\perp}$, where the
orthogonal of a family consists of the sets meeting each member
finitely. Indeed $I\subseteq I^{\perp\perp}$ by symmetry. A set outside
$I$ has infinite intersection with the complement of some neighbourhood
of $x$, and this complement lies in $I^\perp$.

By Zorn's lemma choose a maximal almost disjoint family $\mathcal B$
among the infinite sets in $I$. A union of a chain is again eligible.
Then $\mathcal B^\perp=I^\perp$. Otherwise a set in $\mathcal B^\perp$
has infinite intersection with a member of $I$, and the intersection
can be added to $\mathcal B$. Hence $\mathcal B^{\perp\perp}=I$.

In the Ψ-space with a point $p$ added below the tips, a set
[converges to $p$](convergence-below-psi-tips.md) exactly when its
natural part belongs to $I$. Thus the [injection test](alpha-injection-test.md)
identifies the local properties at $p$ with those at $x$. All other
points are first countable. At such a point, intersect row $n$ with
the $n$th member of a decreasing neighbourhood base and take the
union. This gives $\alpha_1$. Finally
[adjoining the focal point](focal-point-alpha-equivalence.md)
preserves all five properties. $\blacksquare$
