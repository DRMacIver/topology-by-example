---
name: Continuity of first-point retractions
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.continuous_gateMap
references:
- source: nadler-continuum-theory
  locator: 10.24–10.26, pp. 175–176
---
## Statement

Let $X$ be a locally path-connected Hausdorff arc-connected space containing
no simple closed curve, and let $K\subseteq X$ be nonempty, closed and
connected. Write $[x,y]$ for the unique arc between distinct points, and
$[x,x]=\{x\}$. Define $r_K(x)$ to be the point $p\in K$ satisfying
$$[x,p]\cap K=\{p\}.$$
Then $r_K:X\to X$ is continuous and takes its values in $K$.

## Proof

An arc from $x$ to a chosen point of $K$ has a first intersection with $K$:
the inverse image of $K$ is a nonempty closed subset of $I$, so has a least
parameter. The initial subarc gives the required point. It is unique.
Indeed, [connected sets contain their joining arcs](no-circle-connected-sets-contain-arcs.md).
If $p$ and $q$ are first points, then $[p,q]\subseteq K$ and
$[p,q]\subseteq[p,x]\cup[x,q]$. The first-point conditions would therefore
give $[p,q]\subseteq\{p,q\}$, forcing $p=q$ by connectedness.
The same argument shows that $r_K(x)$ lies on every
arc from $x$ to a point of $K$. For $x\in K$, it gives $r_K(x)=x$.

On a connected subset of $X\setminus K$, the first-point map is constant:
two distinct values would force the arc between the original points to
meet $K$. Local path connectedness therefore makes $r_K$ locally constant
off $K$. At $x\in K$, let $U$ be an open neighbourhood of $x$ and choose a
connected open neighbourhood $W$ of $x$ contained in $U$. For $y\in W$,
the arc $[y,x]$ lies in $W$ and contains $r_K(y)$. Hence $r_K(W)\subseteq U$.
This proves continuity at every point. $\blacksquare$
