---
value: false
status: lean
lean: TopologyByExample.HyperconnectedTelophase.not_injectivelyPathConnectedSpace
---
Suppose an injective path $p:I\to X$ joined the two copies of the
right endpoint of $T$. Let $j_t$ be the index of $p(t)$ when this is
an added point and put $j_t=\varnothing$ otherwise. Since $j_t$ is
finite, choose $a(t)\in\mathbb N$ different from $f(t)$ for every
$f\in j_t$. Then $a\in\mathbb N^I$ belongs to none of the $j_t$.

The union of $T$ with all added points whose index contains $a$ is
open. Its inverse image under $p$ is exactly $p^{-1}(T)$. Thus $p$
stays in $T$ on two disjoint intervals $[0,u]$ and $[v,1]$ with
$0<u<v<1$.

On each interval project to $I$ by identifying the two copies of $1$.
The coordinates of $p(u)$ and $p(v)$ are both less than $1$, since
injectivity precludes visiting either endpoint again. By the intermediate
value theorem both projected paths attain the larger of these coordinates.
Only one point of $T$ lies over it, contradicting injectivity. $\blacksquare$
