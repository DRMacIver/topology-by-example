---
name: Testing injectivity on homology by maps on compact subsets
kind: general
concerns:
  properties: [compact, trivial-first-homology, torsion-free-homology]
status: lean
lean: TopologyByExample.CompactReturns.injective
---
## Statement

Let $i:X\to Y$ be continuous. Suppose that for every compact $K\subseteq Y$
there is a function $r:Y\to X$ continuous on $K$ such that $r\circ i$
is continuous and homotopic to the identity of $X$. Then
$i_*:H_n(X;R)\to H_n(Y;R)$ is injective in every degree over every
commutative ring $R$.

## Proof

If a singular cycle $z$ in $X$ becomes a boundary in $Y$, write
$i_\#z=\partial c$. The finitely many simplices occurring in $c$
have images contained in a compact set $K$. Choose $r$ as in the
hypothesis for this $K$. Postcomposition by $r$ sends these simplices
and all their faces to continuous simplices and commutes with taking
faces. Thus $(r\circ i)_\#z$ bounds the chain obtained by composing
the simplices of $c$ with $r$. Since $r\circ i$ is homotopic to the
identity, the class of $z$ vanishes. $\blacksquare$
