---
name: Convergent play from finite approximations in first countable d-spaces
kind: general
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.of_finite_approx
concerns:
  properties: [convergently-strongly-choquet, d-space, first-countable]
---
## Statement

Let $X$ be a [first countable](../properties/first-countable.md)
[$d$-space](../properties/d-space.md). Write $\uparrow F$ for the
upward closure of $F$ in the
[specialisation order](../glossary/specialisation-preorder.md).
Suppose every open set $U$ and every $x\in U$ admit a finite
$F\subseteq U$ with $x\in\operatorname{int}(\uparrow F)$.
Then $X$ is [convergently strongly Choquet](../properties/convergently-strongly-choquet.md).

## Proof

First $X$ is sober by the
[maximal upper set argument](countable-core-compact-scott-d-space-implies-sober.md).
Indeed, the only approximation needed there is precisely the hypothesis
here. Given an irreducible closed set $A$ meeting $U$, choose $x\in A\cap U$
and $F$ as above. Any upper set containing $A\cap F$ contains
$A\cap\operatorname{int}(\uparrow F)$, since $A$ is a lower set.
This gives the chain bound in that argument. It produces a dense
directed subset of $A$, whose supremum in $A$ is a generic point.

Now $K=\uparrow F$ is compact, since any family of open sets covering
$F$ also covers $\uparrow F$ and $F$ is finite. It is a neighbourhood
of $x$. Each member of $F$ has a countable neighbourhood base, so the
[countable approximation criterion](convergent-choquet-countable-approximation.md)
applies with $C=F$. $\blacksquare$
