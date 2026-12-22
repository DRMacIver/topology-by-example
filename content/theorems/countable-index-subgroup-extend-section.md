---
name: Extending continuous choices of coset representatives
kind: general
concerns:
  properties: [admits-topological-group-structure, first-countable, countable, zero-dimensional]
status: lean
lean: TopologyByExample.DispersionCosets.extend_coset_section
---
## Statement

Let $H$ be a closed [first-countable](../properties/first-countable.md)
subgroup of countable index in a
[topological group](../properties/admits-topological-group-structure.md)
$G$.
Every continuous section of $q:G\to G/H$ over a closed set of
left cosets extends to a continuous section over $G/H$.

## Proof

The quotient is [regular](regular-coset-space.md) with closed points
because cosets are closed. As a countable regular $T_1$ space it is
[normal](regular-lindelof-implies-normal.md), hence
[completely regular](normal-r0-implies-completely-regular.md) and
[zero-dimensional](countable-completely-regular-implies-zero-dimensional.md).
The projection is open, since $q^{-1}(q(U))$ is the union of $Uh$
over $h\in H$.

Take neighbourhoods $V_i$ of the identity in $G$ whose traces on $H$
give a countable neighbourhood base at the identity in $H$. Fix $x\in G$
and choose neighbourhoods $B_i$ of $x$ so small that $a^{-1}b\in V_i$
whenever $a,b\in B_i$. Given a neighbourhood $W$ of $x$, choose
neighbourhoods $U$ of $x$ and $D$ of the identity with $UD\subseteq W$.
Take $i$ such that $V_i\cap H\subseteq D$.

For $b\in B_i$ with $q(b)\in q(U\cap B_i)$, choose $a\in U\cap B_i$
with $q(a)=q(b)$. Then $a^{-1}b\in H\cap V_i$, so $b\in UD\subseteq W$.
Thus
$$B_i\cap q^{-1}(q(U\cap B_i))\subseteq W.$$
Since $q(U\cap B_i)$ is a neighbourhood of $q(x)$, the
[extension theorem for open surjections](countable-open-surjection-extend-section.md)
applies. $\blacksquare$
