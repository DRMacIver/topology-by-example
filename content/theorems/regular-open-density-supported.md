---
name: 'Regular open sets test density in strongly locally homogeneous Hausdorff spaces'
kind: general
concerns:
  properties: [strongly-locally-homogeneous, t2, semiregular]
status: lean
lean: TopologyByExample.SplitLuzin.dense_of_supported
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) and
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
A subset $D$ meeting every nonempty
[regular open set](../glossary/regular-open-set.md) is dense in $X$.

## Proof

In any Hausdorff space a homeomorphism $h$ fixing $D$ pointwise must
fix every point. Otherwise choose disjoint open neighbourhoods $U,V$
of $x,h(x)$. Put $W=U\cap h^{-1}(V)$ and
$R=\operatorname{int}\overline W$. Then $R$ is a nonempty regular
open set. Choose $d\in D\cap R$. Since $h(d)=d$, the open set
$h^{-1}(R)$ contains $d$ and hence meets $W$. This would give a
point in $R\cap V$, impossible since $R\subseteq\overline U$.

If some nonempty open set misses $D$, strong local homogeneity
gives a nonempty open subset on which homeomorphisms supported
there act transitively. These homeomorphisms fix $D$ and hence are
identities. The subset must be a singleton, itself regular open in
a Hausdorff space, a contradiction. $\blacksquare$
