---
name: Cancelling a source and a sink when no point returns higher on its vertical
kind: general
concerns: {properties: [locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.Tent.remove
---
## Statement

Let $f$ be a homeomorphism of a metric space $X$. In the
coordinates of an open embedding $\mathbb R^3\to X$ put
$C(s)=(s,0,0)$ for $0\le s\le 1$, $p=C(0)$ and $q=C(1)$.
Let $O$ be an open neighbourhood of the arc with $f(O)\subseteq O$.
Suppose the only fixed points of $f$ in $O$ are $p,q$, with
$$
 f(x)=2x\quad\text{near }p,\qquad
 f(x)=q+(x-q)/2\quad\text{near }q.
$$

Let $0<a<b<1$ and let $l\colon\mathbb R\to\mathbb R$ be
continuous, positive on $(a,b)$ and zero elsewhere. Write
$B(s)=(s,0,l(s))$. Suppose
$$
 f C(s)=B(\tau(s)),\qquad
 \tau\colon[0,1]\to[0,1],\qquad \tau(s)>s\quad(0<s<1).
$$
Assume $D=\{(s,0,z):a\le s\le b,\ 0\le z\le l(s)\}$ lies in
$O$ and
$$
 f(s,0,z)\ne(s,0,v)
 \qquad(a\le s\le b,\ 0\le z\le v\le l(s)).
$$

There is an isotopy $K_t$ from the identity supported in $O$
such that $K_1$ is the identity near every fixed point of $f$
other than $p,q$ and
$$
 \operatorname{Fix}(K_1f)=\operatorname{Fix}(f)\setminus\{p,q\}.
$$

## Proof

Consider the closed relation on coordinate space given by
$$
 f(s,w,z)=(s',w',v),\qquad s=s',\quad w=w',\quad z\le v.
$$
It is closed because the chart map into $X$ is continuous and
the diagonal of $X$ is closed. Its complement contains
$D\times D$. Compactness and the tube lemma give an open
neighbourhood $W$ of $D$ whose square still misses the relation.
Shrink $W$ to have compact closure in the chart and in
$O\setminus\{p,q\}$.

Use a [vertical motion](manifold-single-crossing.md)
supported in $W$ carrying $C(s)$ to $B(s)$. It preserves the
first two coordinates and weakly increases the last. Extend by
the identity outside the chart and call the end map $J$.
For $x\in W$ we have $J(x)\in W$, so the exclusion on $W\times W$
gives $J(x)\ne f(x)$. Elsewhere $J(x)=x$.

Thus $J^{-1}f$ has the original fixed points with unchanged
germs and takes $C(s)$ to $C(\tau(s))$. Now
[cancel the pair along this invariant arc](three-dimensional-source-sink-cancellation.md)
and compose the two isotopies.
$\blacksquare$
