---
name: Finite arc hulls approximate a dendrite uniformly
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.exists_finiteTreeRetraction_close
references:
- source: nadler-continuum-theory
  locator: 10.27, pp. 176–177
---
## Statement

Let $X$ be a compact metric locally path-connected arc-connected space
containing no simple closed curve, and fix $a\in X$. For a finite set $F$,
put
$$H(F)=\{a\}\cup\bigcup_{y\in F}[a,y],$$
and let $r_F$ be its first-point retraction. For every $\varepsilon>0$,
there is a finite $F\subseteq X$ such that every finite $G\supseteq F$
satisfies
$$d(r_G(x),x)<\varepsilon\qquad(x\in X).$$

## Proof

Compactness and local path connectedness give a number $\delta>0$ such
that points at distance less than $\delta$ are joined by a path lying in
the $\varepsilon$-ball about the first point. Take a finite $\delta$-net
$F$. For $x\in X$, choose $y\in F$ with $d(x,y)<\delta$.

The finite hull $H(G)$ is compact and connected: it is a finite union
of arcs with common point $a$. The first point $r_G(x)$ lies on $[x,y]$.
This arc is contained in the small joining path, since connected sets
[contain their joining arcs](no-circle-connected-sets-contain-arcs.md).
Consequently $d(r_G(x),x)<\varepsilon$. $\blacksquare$
