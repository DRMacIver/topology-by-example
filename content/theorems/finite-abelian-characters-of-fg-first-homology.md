---
name: Finite generation of first homology bounds the number of finite abelian characters
kind: general
concerns:
  properties: [finitely-generated-homology, finitely-generated-fundamental-group, trivial-first-homology]
status: lean
lean: TopologyByExample.finite_characters_of_fg_firstHomology
---
## Statement

Let $X$ be a space whose first integral singular homology group
$H_1(X;\mathbb Z)$ is finitely generated. For every $x\in X$ and every
finite abelian group $A$, there are only finitely many homomorphisms
from the fundamental group $\pi_1(X,x)$ to $A$.

## Proof

Let $C$ be the path component of $x$. Every singular simplex lies
in a single path component. Sending the simplices outside $C$ to
zero commutes with taking boundaries, so $H_1(C;\mathbb Z)$ is
a direct summand of $H_1(X;\mathbb Z)$. In particular it is
finitely generated.

Since $A$ is abelian, each homomorphism to $A$ factors uniquely
through the abelianisation of $\pi_1(X,x)$. Loops and homotopies
of loops based at $x$ stay in $C$, so the [degree-one Hurewicz
theorem](degree-one-hurewicz.md) identifies this abelianisation with $H_1(C;\mathbb Z)$.
Only finitely many choices of the images of a finite generating
set are possible. $\blacksquare$
