---
name: A left inverse continuous at an embedded copy
kind: general
concerns: {properties: [normal, t1]}
status: lean
lean: TopologyByExample.IsNormalANR.leftInverse_continuousAt
---
## Statement

Let $Y$ be an [absolute neighbourhood retract for normal spaces](normal-anr-extensor.md)
and $e:Y\to K$ an embedding in a [T₁](../properties/t1.md) space.
Suppose the images of any two disjoint closed sets of $Y$ have disjoint
open neighbourhoods in $K$. Then there is a map $f:K\to Y$ with
$f(e(y))=y$ for all $y$ which is continuous at every point of $e(Y)$.

## Proof

Isolate the points of $K\setminus e(Y)$, retaining the old
neighbourhoods at every point of $e(Y)$. This finer topology is T₁
and makes $e(Y)$ a closed copy of $Y$.

For disjoint closed sets $S,T$ in the finer topology, choose
disjoint open sets $U,V$ in the original topology containing
$S\cap e(Y)$ and $T\cap e(Y)$ respectively. Then
$$
S\cup(U\setminus T),\qquad T\cup(V\setminus S)
$$
are disjoint open neighbourhoods in the finer topology. Indeed,
at retained points the first set contains the neighbourhood
$U\setminus T$ and the second contains $V\setminus S$.

This proves [normality](../properties/normal.md) of the finer
topology. Take a neighbourhood retraction there and compose with
$e^{-1}$. Define its values arbitrarily off its domain. The resulting
map is continuous in the original topology at every point of $e(Y)$
because the neighbourhoods there are unchanged. $\blacksquare$
