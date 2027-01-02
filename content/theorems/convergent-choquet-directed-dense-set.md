---
name: Points of countable character in irreducible closed sets
kind: general
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.directed_dense
concerns:
  properties: [convergently-strongly-choquet, d-space, sober]
---
## Statement

Let $F$ be a nonempty irreducible closed subset of a
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md)
space $X$. The points of $F$ with a countable neighbourhood base in
$X$ form a dense subset $D$ of $F$ which is directed in the
[specialisation preorder](../glossary/specialisation-preorder.md).

## Proof

Fix a convergent strategy. If $x\in F$ belongs to countably many
prescribed open sets $U_n$, keep marking $x$, intersecting the previous
reply with $U_n$ at step $n$. The moves form a neighbourhood base at
some $y\in\bigcap_n U_n$. Each neighbourhood of $y$ contains $x$, so
$y\in\overline{\{x\}}\subseteq F$. In particular $y\in D$. Taking
$U_n$ constant shows that $D$ is dense in $F$.

Given $a,b\in D$, combine countable open neighbourhood bases at $a$
and $b$ in one list. Each member meets $F$ in a dense open subset of
$F$ by irreducibility. Now $F$ is Baire by
[complete Baireness](convergently-strongly-choquet-implies-completely-baire.md),
so some $x\in F$ lies in every member of the list. The preceding play
produces $y\in D$ in all of them. Every neighbourhood of either $a$ or
$b$ contains $y$, as required. $\blacksquare$
