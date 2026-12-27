---
name: Compact subsets of ray spaces
kind: general
concerns: {operators: [ray-resolution], properties: [compact]}
status: lean
lean: TopologyByExample.RayResolution.isCompact_iff
---
## Statement

Let $K$ be a subset of a [ray space](../operators/ray-resolution.md).
Write $K_r=\{(p,t)\in K:t\geq r\}$. Then $K$ is
[compact](../properties/compact.md) if and only if both of the
following hold.

- For every $r>0$, $K_r$ meets only finitely many rays and meets
  each of them in a compact set.
- There are a finite subset $A\subseteq K$ and a number $b>0$
  such that every point of $K$ of height less than $b$ has label
  strictly above the label of some point of $A$.

## Proof

*Necessity.* The points of height less than $r$ form an open
set, so $K_r$ is compact. Its parts on the different rays are
relatively open, by taking basic neighbourhoods with bound $r$.
Each is also relatively closed since all the others are open.
Compactness gives only finitely many nonempty parts and makes
each of them compact.

For every $x=(p,t)\in K$ take the basic neighbourhood
$B(p,(t/2,\infty),1)$. Choose finitely many such neighbourhoods
covering $K$ and let $A$ consist of their centres. Take $b>0$
smaller than half the height of each centre. A point below
height $b$ can be covered only on a strictly higher ray of
one of the chosen neighbourhoods.

*Sufficiency.* Given an open cover, select one member at each
point of $A$ and a basic neighbourhood inside it. Take $r>0$
no larger than $b$ or any of the finitely many neighbourhood
bounds. All points of $K$ below height $r$ are covered. The
remaining set $K_r$ is a finite union of compact sets, so
finitely many more cover members suffice. $\blacksquare$
