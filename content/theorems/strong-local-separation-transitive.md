---
name: Having no disjoint neighbourhoods is transitive in strongly locally homogeneous R₀ spaces
kind: general
concerns:
  properties: [r0, strongly-locally-homogeneous, r1]
status: lean
lean: TopologyByExample.StrongLocalSeparation.trans
---
## Statement

Let $X$ be [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
and [R₀](../properties/r0.md). Write $x\,R\,y$ if $x$ and $y$ have
no disjoint open neighbourhoods. Then $R$ is transitive.

## Proof

Suppose $x\,R\,y$ and $y\,R\,z$. If $x$ and $y$ have the same open
neighbourhoods, then $x\,R\,z$ follows directly. Otherwise
$R(x)=\{t\in X:x\,R\,t\}$ is a
[neighbourhood of $y$](strong-local-separation-neighbourhood.md).

The set $R(x)$ is closed. Indeed, for any $t\notin R(x)$ take
disjoint open neighbourhoods of $x$ and $t$. The latter misses
$R(x)$ entirely. If $z\notin R(x)$, the disjoint open sets
$X\setminus R(x)$ and $\operatorname{int}R(x)$ would separate
$z$ and $y$, contradicting $y\,R\,z$. $\blacksquare$
