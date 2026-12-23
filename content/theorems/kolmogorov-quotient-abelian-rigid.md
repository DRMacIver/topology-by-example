---
name: Rigid Kolmogorov quotients from abelian homeomorphism groups
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.r0, ~arg1.abelian-homeomorphism-group, arg1.has-closed-point, result.rigid]
status: lean
lean: TopologyByExample.DoubleRecognition.rigid
lean_proof: "fun _ _ ↦ or_iff_not_imp_left.mpr fun h ↦ TopologyByExample.DoubleRecognition.rigid h"
---
## Statement

Let $X$ be an [R₀](../properties/r0.md) space with no [closed
point](../properties/has-closed-point.md) whose [homeomorphism group is
abelian](../properties/abelian-homeomorphism-group.md). Then the [Kolmogorov
quotient](../operators/kolmogorov-quotient.md) of $X$ is [rigid](../properties/rigid.md).

## Proof

Two points of $X$ are indistinguishable if they lie in the same open sets. Every open set is a union
of indistinguishability classes, so any bijection of $X$ that maps each class onto itself is a
homeomorphism.

In an R₀ space the closure of a point is its indistinguishability class. Since $X$ has no closed
point, every class has at least two points. No class has three points $x,y,z$, because the
transpositions exchanging $x$ with $y$ and $y$ with $z$ would be homeomorphisms that do not commute.
So every class has exactly two points. For a class $c$ let $s_c$ be the homeomorphism of $X$ that
exchanges the two points of $c$.

Let $h$ be a homeomorphism of the Kolmogorov quotient. As all classes have two points, there is a
bijection $\tilde h$ of $X$ mapping each class $c$ onto $h(c)$. The open sets of $X$ are the inverse
images of those of the quotient, so $\tilde h$ is a homeomorphism. Now $\tilde h s_c\tilde
h^{-1}=s_{h(c)}$, and commutativity gives $s_{h(c)}=s_c$. Hence $h(c)=c$ for every class $c$.
$\blacksquare$
