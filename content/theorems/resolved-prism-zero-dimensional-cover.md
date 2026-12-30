---
name: 'Four zero-dimensional pieces cover every resolved prism'
kind: general
concerns:
  properties: [zero-dimensional, finite-dimensional, countable-dimensional]
status: lean
lean: TopologyByExample.LuzinResolution.ZeroLayers.cover
---
## Statement

For every set of sites $E\subseteq[-1,1]$, the
[resolved prism](resolved-prism.md) $X_E$ is covered by four
[zero-dimensional](../properties/zero-dimensional.md) subspaces.

## Proof

For a zero-dimensional $A\subseteq\mathbb R$, take the points
with $t,u,v\in A$. Also require $z_x\in A$ whenever that coordinate
is free, meaning that the point lies over $(x,0,0)$.
Call this subspace $T(A)$.

To see that $T(A)$ is zero-dimensional, fix a site $x$.
Write $b=(t,u,v)\in A^3$, $d(b)=v+|t-x|$, and
$f(b)=u+g_x(t)$. In $A^3\times\mathbb R$ take the graph
$$
G_x=\{(b,z):d(b)z=f(b),\quad d(b)=0\ \Longrightarrow\ z\in A\}.
$$
Its closed part with $d=0$ is a subspace of $A^3\times A$.
The closed pieces $|d|\ge 1/n$, $n\ge1$, embed in $A^3$
by projection, since $z=f/d$ there. Each piece is zero-dimensional.
The [countable closed sum theorem](zero-dimensional-countable-closed-sum.md) for zero-dimensional separable
metric spaces gives zero-dimensionality of $G_x$. Now $T(A)$
embeds in $A^3\times\prod_{x\in E}G_x$ by keeping the base
and each pair $(b,z_x)$. All the original coordinates can be
read off continuously. Thus $T(A)$ is zero-dimensional.

Take the four pairwise disjoint dense sets
$D_i=\mathbb Q+i\sqrt 2$ for $0\le i\le3$.
Their complements $A_i$ are zero-dimensional, since intervals
with endpoints in $D_i$ give a clopen basis on $A_i$.
At an ordinary point only $t,u,v$ must be tested. At a point with
a free coordinate the values to test are $t,0,z_x$, since $u=v=0$.
One of the four dense sets misses all three. This proves
$X_E=\bigcup_{i=0}^3 T(A_i)$. $\blacksquare$
