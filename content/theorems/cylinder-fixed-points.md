---
name: 'Fixed points on mapping cylinders with totally disconnected labels'
kind: general
concerns: {properties: [fixed-point-property, totally-disconnected]}
status: lean
lean: TopologyByExample.IsMappingCylinder.fixedPointProperty_iff
---
## Statement

Let $q:[0,1]\times K\to X$ present a
[mapping cylinder](cylinder-deformation.md) with base $A$.
If $K$ is totally disconnected, $X$ has the fixed point property
if and only if $A$ does.

## Proof

*From $X$ to $A$.* The base is a retract. Compose a continuous self-map of
$A$ with the projection $r:X\to A$ and the inclusion into $X$.
Any fixed point of the composite is a fixed point in $A$.

*From $A$ to $X$.* Let $F:X\to X$ be continuous. Choose $b\in A$
with $r(F(b))=b$. Write $F(b)=q(a,s)$, so $b=q(0,s)$.
If $a=0$ we are done. Otherwise follow
$p(t)=F(q(t,s))$ and write $f(t)$ for its height. Height is
continuous since it pulls back to the first coordinate.

By the [first fixed point lemma](cylinder-first-fixed.md), $f(u)=u$
for some $u$ with $f>0$ on $[0,u]$. The positive part of the
cylinder is homeomorphic to $(0,1]\times K$ since the restriction
of $q$ to this saturated open set is a bijective quotient map.
The label of $p(t)$ therefore varies continuously on $[0,u]$.
It must be constant, equal to $s$. Thus $F(q(u,s))=q(u,s)$. $\blacksquare$
