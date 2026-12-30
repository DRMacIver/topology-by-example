---
name: 'Preserving short detours inside a smaller neighbourhood'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, path-connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.stable_open
---
## Statement

Let $K$ be a nonempty plane
[continuum](../properties/continuum-space.md), let $U$ be any open
neighbourhood of $K$, and let $a>0$. There is a connected open
neighbourhood $W$ of $K$ with $\overline W\subseteq U$ such that for
every $p,q\in K$ joined by a path in $U\cap B(p,a/2)$, there is
a path between them in $W\cap B(p,a)$.

## Proof

Choose $0<c\le a/16$ so small that the closure $H$ of the open
$c$-neighbourhood of $K$ lies in $U$. The open neighbourhood is
connected, since every disc forming it meets $K$. Thus $H$ is a
compact connected set.

Choose a finite set $F\subseteq K$ whose open $c$-balls cover $K$.
For every ordered pair $x,y\in F$ that can be joined by a path in
$U\cap B(x,3a/4)$, choose one such path. The union of $H$ with
these finitely many path images is compact, connected and contained
in $U$. Take $W$ to be a sufficiently thin open neighbourhood of
constant width of this union. It is connected and its closure lies
in $U$.

Given the original path from $p$ to $q$, choose $x,y\in F$ within
$c$ of $p,q$ respectively. Attach the segments $[x,p]$ and $[q,y]$,
which lie in $H$. The resulting path from $x$ to $y$ lies in
$U\cap B(x,3a/4)$ since its points have distance less than
$a/2+2c$ from $x$. Use the chosen path from $x$ to $y$ with those
segments reversed. It stays in $W\cap B(p,a)$ because $3a/4+c<a$.
$\blacksquare$
