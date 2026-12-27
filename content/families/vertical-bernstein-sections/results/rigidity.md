---
name: 'One motion on the whole open section'
order: 25
status: lean
lean: TopologyByExample.VerticalBernstein.Complete.restricted
when: [controlled]
---
## Statement

For a [complete triple](construction.md) with $X=P$, every
self-homeomorphism $h$ of $Y$ is the restriction of a single
member of $G$.

## Proof

Apply the [graph argument](graph.md) with $S=\mathbb C\setminus\{0\}$.
Take the resulting $G_0$ and $A$ and choose $p$ in the
[remainder](lines.md) $T$. There is a unique $g\in G_0$ with
$g(p)=h(p)$.

For any other $q\in Y$, let $L$ be the complex line through $p,q$.
The trace $T\cap L$ is Bernstein in a complex line and hence
[$\sigma$-connected](../../bernstein-colors/values/sigma-connected.md).
The sets on which $h$ agrees with the individual members of $G_0$
form a countable disjoint closed cover of this trace. Thus $h$ agrees
throughout the trace with $g$, the motion identified at $p$.
The trace is dense in $L$, so continuity on $Y$ gives $h(q)=g(q)$. $\blacksquare$
