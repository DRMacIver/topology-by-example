---
name: Commutativity of the fundamental group at an H-space unit
kind: general
concerns:
  properties: [h-space, abelian-fundamental-group]
status: lean
lean: TopologyByExample.CWComplexes.exists_abelian_fundamentalGroup_of_hSpace
---
## Statement

Every [H-space](../properties/h-space.md) $X$ has a point $e$ with
abelian fundamental group $\pi_1(X,e)$.

## Proof

Take the unit $e$ of an H-space structure. Pointwise multiplication
of loops based at $e$ induces an operation $\star$ on $\pi_1(X,e)$.
The homotopies relative to $e$ make the constant loop class $1$ a
two-sided unit for $\star$. Concatenating two pairs of loops before
multiplying gives the same loop as multiplying each pair before
concatenating. Hence, writing concatenation by juxtaposition,
$$a\star b=(a1)\star(1b)=(a\star 1)(1\star b)=ab.$$
Using $(1a)\star(b1)$ instead gives $ba$, proving commutativity. $\blacksquare$
