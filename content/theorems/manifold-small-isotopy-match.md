---
name: Matching nearby embeddings on chart lines by small ambient isotopies
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.OnChartLines.match_nearby
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space and
$P$ a compact space. Fix $m\ge 4$. Say an embedding $b\colon P\to X$
lies on *chart lines* if $b=e\circ a$ for an open embedding
$e\colon\mathbb R^m\to X$ and a map $a$ whose image lies on finitely
many affine lines in the open cube $(-1,1)^m$.

Fix such a $b$ and an open $O\supseteq b(P)$. For every
$\varepsilon>0$ there is a $\delta>0$ with the following property.
If $c\colon P\to X$ is an embedding on chart lines with $c(P)\subseteq O$
and $d(c(x),b(x))<\delta$ for all $x\in P$, there is an isotopy
$H_t$ from the identity such that
$$
H_1\circ b=c,\qquad H_t(y)=y\quad(y\notin O),\qquad
d(H_t(y),y)<\varepsilon\quad(y\in X).
$$
Here $H_t$ is a homeomorphism of $X$ for each $t\in[0,1]$, and
$H_t(y)$ and $H_t^{-1}(y)$ are continuous in $(t,y)$. The chart
and lines for $c$ can be different from those for $b$.

## Proof

*Local approximation.* Let $E$ be the space of isotopies from the
identity fixing $X\setminus O$ pointwise. Give it the larger of
the uniform distances on forward and inverse maps, including all
times. This metric is complete. Indeed, uniform limits preserve the
two inverse identities, continuity, the prescribed starting map and
the condition off $O$.

Consider
$$
f\colon E\longrightarrow C(P,X),\qquad f(F)=F_1\circ b,
$$
using the uniform metric on the right. This map is continuous, and
for every $F\in E$ and $r>0$ the closure of $f(B(F,r))$ contains
a neighbourhood of $f(F)$.

To prove this, note that $F_1\circ b$ lies on the same lines in
the chart $F_1\circ e$, and its image is still in $O$. For a
sufficiently small uniform bound on the motion of $K\in E$ the
isotopy $K_tF_t$ belongs to $B(F,r)$. The forward estimate is
immediate. For the inverse use uniform continuity of
$(t,y)\mapsto F_t^{-1}(y)$ and the identical motion bound for
$K_t^{-1}$. By the
[nearby target approximation](manifold-homotopy-on-lines.md)
every continuous map sufficiently close to $F_1\circ b$ can be
approximated arbitrarily well by $K_1F_1b$ under that bound. This
step uses only the one chart containing the embedding.

*Alternating corrections.* Let $r=\varepsilon/8$ and let
$F^0=G^0$ be the stationary isotopy. Choose $\delta$ so that
the $\delta$-ball about $b$ lies in the closure of $f(B(F^0,r))$.
Now take $c$ as in the statement. Compactness makes its uniform
distance from $b$ strictly less than $\delta$. The map
$g(G)=G_1\circ c$ has the same local approximation property
as $f$.

Write $r_n=2^{-n}r$. Starting with $n=0$, maintain
$$
g(G^n)\in\overline{f(B(F^n,r_n))}.
$$
Choose $F^{n+1}\in B(F^n,r_n)$ with $f(F^{n+1})$ in the closure
of $g(B(G^n,r_n))$. This is possible since that closure contains
a neighbourhood of $g(G^n)$. In turn choose $G^{n+1}\in B(G^n,r_n)$
with $g(G^{n+1})$ within $r_n$ of $f(F^{n+1})$ and in the closure
of $f(B(F^{n+1},r_{n+1}))$. Again this closure contains a
neighbourhood of the point being approximated.

The two sequences are Cauchy and have limits $F,G$ at distance at
most $2r$ from the stationary isotopy. The error tends to zero, so
$f(F)=g(G)$. The isotopy $H_t=G_t^{-1}F_t$ therefore matches $b$
to $c$ and moves each point by at most $4r<\varepsilon$.
$\blacksquare$
