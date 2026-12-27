---
name: An arc with interior from nontrivial limiting sets
kind: general
concerns:
  properties: [contractible, t2, second-countable, baire, homogeneous]
  spaces: [circle]
status: lean
lean: TopologyByExample.ContinuumArcs.interior_arc
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md)
[contractible](../properties/contractible.md) second-countable
Hausdorff [Baire space](../properties/baire.md) without a
[circle](../spaces/circle/index.md). Write $D(x)$ for the
[limiting set](contractible-limiting-arcs.md) of the arcs $[x,y]$ as
$y$ approaches $x$.
If each $D(x)$ contains a point distinct from $x$, some arc has nonempty interior.

## Proof

We find two nonempty open sets such that every arc joining them passes
through a specified point. Homogeneity will then give a countable arc cover.

*Finding the point.* Choose $p$, take $z\in D(p)$ with
$D(p)\subseteq[p,z]$ by the [single arc property](homogeneous-limiting-arcs.md),
and choose $x\in D(z)\setminus\{z\}$ and $q\in D(x)\setminus\{x\}$.
By the [intersection of successive arcs](homogeneous-limiting-arcs-no-turn.md),
$x\notin[p,z]$, so $x\notin D(p)$. Also $x\notin D(q)$, since otherwise
the successive arcs $[x,q]$ and $[q,x]$ would coincide. The two arcs
$[z,x]$ and $[x,q]$ have just $x$ in common, so their union is $[z,q]$.
Now $x\in[z,q]\subseteq[z,p]\cup[p,q]$ forces $x\in[p,q]$.

*Finding the open sets.* As $x\notin D(p)$, there is an open neighbourhood
$U$ of $p$ with $x\notin[p,u]$ for every $u\in U$. Likewise there is an open
neighbourhood $V$ of $q$ with $x\notin[v,q]$ for all $v\in V$. For
$u\in U$ and $v\in V$, the inclusion
$$
 [p,q]\subseteq[p,u]\cup[u,v]\cup[v,q]
$$
gives $x\in[u,v]$.

*Covering the space.* A homeomorphism taking $x$ to any given point
transports these two open sets to a pair with the corresponding property
at that point. Fix a countable dense set and choose an endpoint in each
of the two images from this set. Thus the arcs with endpoints in the dense
set cover $X$. They are compact and hence closed. By the Baire property
one has nonempty interior. $\blacksquare$
