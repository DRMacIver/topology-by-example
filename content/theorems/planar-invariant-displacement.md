---
name: 'Restricting a displacement argument to an invariant subcontinuum'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.Displacement.restrict
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
and let $f:K\to K$ be continuous without fixed points. Suppose the
[displacement data](planar-displacement-scale.md) $a,R,A$ exist.
In particular $A$ is a continuous real argument in turns for
$x-f(x)$, and $a$ is one eighth of the minimum displacement.

Let $S\subseteq K$ be a nonempty subcontinuum with $f(S)\subseteq S$.
Then $f|_S$ has displacement data $a',R,A|_S$ with $a'\ge a$.
The complement of $S$ may be disconnected.

## Proof

The minimum of $|x-f(x)|$ on $S$ is attained by compactness
and is at least the minimum on $K$. Let $a'$ be one eighth of
the former minimum. The argument already defined on $K$ restricts
to $S$. Whenever $x,y\in S$ and $|x-y|<2R$,
$$
 |f(x)-f(y)|<a\le a',\qquad |A(x)-A(y)|<1/4.
$$
Also $16R\le a\le a'$ and $R\le1$. $\blacksquare$
