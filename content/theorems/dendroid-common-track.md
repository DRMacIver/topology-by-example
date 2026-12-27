---
name: A common arc in every track between disjoint images
kind: general
concerns:
  properties: [arc-connected, compact, connected]
status: lean
lean: TopologyByExample.Dendroids.common_track
---
## Statement

Let $f,g:Y\to X$ be continuous maps with disjoint images from a
nonempty compact connected space into a
[dendroid](dendroid-endpoints-exist.md). There is a nondegenerate
arc in $X$ contained in the track of every $y\in Y$ in every
homotopy from $f$ to $g$.

## Proof

Put $A=f(Y)$, $B=g(Y)$ and choose $a\in A$, $b\in B$. The arc
$[a,b]$ cannot be covered by the disjoint closed sets $A,B$,
so it contains a nondegenerate closed subarc missing both.
For $a'\in A$, $b'\in B$ we have
$$
[a,b]\subseteq [a,a']\cup[a',b']\cup[b',b],
$$
since every subcontinuum is arc convex by hereditary unicoherence.
The first and last pieces lie in $A$ and $B$, respectively, so the
chosen subarc lies in $[a',b']$. Each track is a subcontinuum
containing $f(y)$ and $g(y)$, and therefore contains this subarc.
$\blacksquare$
