---
name: 'Testing integral homology over fields'
kind: general
concerns: {properties: [torsion-free-homology, finitely-generated-homology]}
status: lean
lean: TopologyByExample.singularHomology_subsingleton_of_fields
---
## Statement

Let $X$ be a space and $n\ge1$. If $H_n(X;\mathbb Q)=0$ and
$H_{n+1}(X;\mathbb F_p)=0$ for every prime $p$, then
$H_n(X;\mathbb Z)=0$.

## Proof

A rational bounding chain for an integral cycle can be multiplied
by a common denominator, so every integral class has finite order.
A nonzero class would have a multiple of some prime order $p$.

Represent this multiple by $z$ and write $pz=\partial w$. Then
$w$ is a cycle modulo $p$. The second hypothesis shows that
$w=\partial u+pv$ for integral chains $u,v$, by lifting a bounding
chain modulo $p$. Thus $pz=p\partial v$, and the integral chain
groups are free abelian. Cancelling $p$ contradicts the choice of $z$. $\blacksquare$
