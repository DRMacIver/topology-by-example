---
name: Extending an arc to an endpoint of a dendroid
kind: general
concerns:
  properties: [compact, metrizable, arc-connected]
status: lean
lean: TopologyByExample.Dendroids.exists_isEnd
---
## Statement

A **dendroid** is a nondegenerate metrizable continuum that is arc
connected and hereditarily unicoherent. The latter condition means
that the intersection of any two subcontinua is connected or empty.
For $a,b$ in a dendroid write $[a,b]$ for the unique arc between
them, with $[a,a]=\{a\}$. An **endpoint** is a point $e$ for which
$e\in[a,b]$ implies $e=a$ or $e=b$.

For every $p,b$ in a dendroid there is an endpoint $e$ with
$b\in[p,e]$.

## Proof

Every subcontinuum containing $a,b$ contains the whole arc between
them, since its intersection with the arc is connected. This also
gives uniqueness of the arc. The relation $x\le y$ defined by
$x\in[p,y]$ is a partial order. Each initial segment $[p,y]$ carries
its usual arc order.

A chain in this order has an upper bound. Here is the argument
for a nonempty chain $C$. For $v\in C$ let
$$
K_v=\overline{\bigcup_{w\in C,\ v\le w}[v,w]}.
$$
These are nested subcontinua. Take $q$ in their intersection.
If some $v_0\in C$ does not precede $q$, then every $v\in C$
above $v_0$ belongs to every $K_w$. For $w\le v$ this is immediate.
For $v\le w$, the arc $[p,w]$ lies in $[p,q]\cup[q,w]$ and $v$
cannot be on $[p,q]$, so $v\in[q,w]\subseteq K_w$.

Consequently $K_{v_0}=K_v$ for every $v\ge v_0$ in the chain.
This common continuum is nondegenerate since it contains $v_0,q$.
In a decomposition into two subcontinua one of them must contain
a cofinal part of the chain, and hence the whole closure of some
tail of arcs. This would make $K_{v_0}$ indecomposable. Yet every
subcontinuum is arc connected, contradicting
[indecomposability](indecomposable-not-path-connected.md).

By Zorn's lemma there is a maximal $e$ above $b$. If $e$ lies on
$[x,y]\subseteq[x,p]\cup[p,y]$, it precedes $x$ or $y$. Maximality
makes it equal to one of them. $\blacksquare$
