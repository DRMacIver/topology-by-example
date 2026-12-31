---
name: 'Automatic continuity for pseudocompact semitopological groups'
kind: general
concerns:
  properties: [pseudocompact, completely-regular, admits-topological-group-structure, separable, countable-tightness, countably-compact, k1-space, pseudoradial]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.topological_of_pseudocompact
---
## Statement

Suppose a group $G$ has a [completely regular](../properties/completely-regular.md)
[pseudocompact](../properties/pseudocompact.md) topology in which
multiplication is separately continuous. If $G$ satisfies one of the
five [countable trace hypotheses](real-function-countable-traces.md),
then $G$ is a topological group.

## Proof

For an open neighbourhood $U$ of $1$, choose a continuous
$\varphi:G\to[0,1]$ with $\varphi(1)=0$ and $\varphi=1$ off $U$.
Apply [uniform control of sections](pseudocompact-product-oscillation.md)
to $f(a,y)=\varphi(ay)$. We obtain a nonempty open $A$ with
$|\varphi(ay)-\varphi(by)|<1$ for all $a,b\in A$ and $y\in G$.
Taking $y=b^{-1}$ gives $ab^{-1}\in U$.

For $c\in A$, the set $V=Ac^{-1}$ is an open neighbourhood of $1$
and $VV^{-1}=AA^{-1}\subseteq U$. Thus division is continuous at
$(1,1)$. Translations give continuity everywhere, and inversion
and multiplication follow.
$\blacksquare$
