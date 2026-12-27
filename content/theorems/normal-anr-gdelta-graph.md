---
name: Dense embeddings with a Gδ graph
kind: general
concerns: {properties: [normal, t1, gdelta-diagonal]}
status: lean
lean: TopologyByExample.IsNormalANR.isGδ_range_of_graph
---
## Statement

Let $Y$ be an [absolute neighbourhood retract for normal spaces](normal-anr-extensor.md).
If $e:Y\to K$ embeds $Y$ densely in a [T₁](../properties/t1.md)
space and its graph is a $G_\delta$ in $Y\times K$, then $e(Y)$ is
a $G_\delta$ in $K$. The graph condition holds in particular if
$K$ has a [Gδ diagonal](../properties/gdelta-diagonal.md).

## Proof

Disjoint closed sets of $Y$ have disjoint open neighbourhoods
in $Y$ by [normality](../properties/normal.md). Write these
neighbourhoods as traces of open sets in $K$. The open sets
are disjoint since $e(Y)$ is dense. Take a
[left inverse](normal-anr-left-inverse.md) $f:K\to Y$ continuous
at all points of $e(Y)$.

Write the graph of $e$ as $\bigcap_n U_n$ with each $U_n$ open.
For $g(x)=(f(x),x)$ we have
$$
e(Y)=\bigcap_n\operatorname{int}(g^{-1}(U_n)).
$$
Indeed, $g$ is continuous at each point of $e(Y)$ and takes that
point into every $U_n$. Conversely, membership on the right gives
$e(f(x))=x$. The last assertion follows by taking the inverse image
of the diagonal under $(y,x)\mapsto(e(y),x)$. $\blacksquare$
