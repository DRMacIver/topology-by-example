---
value: true
status: lean
lean: TopologyByExample.Homeomorph.homogeneousSpace_iff
lean_proof: >-
  (TopologyByExample.Homeomorph.homogeneousSpace_iff TopologyByExample.RationalTree.quotientHomeomorph).mpr inferInstance
---
Write $o_n$ for the vertex at level $n$ with every label zero.
A shift by $d\in\mathbb Z$ adds $d$ to the level and replaces $a_i$
by $a_{i-d}$. It sends sectors to sectors and carries $o_n$ to $o_{n+d}$.

Given a finitely supported family $(c_i)$ of rationals, translate each
label $a_i$ at or below the vertex's level by $c_i$, keeping all higher
labels zero. This again sends sectors to sectors, translating the allowed
set of last labels by $c_n$ at level $n$. The inverse uses $-c_i$.
Choosing $c=a$ carries $o_n$ to $(n,a)$. Composing these homeomorphisms
and their inverses takes any vertex to any other. $\blacksquare$
