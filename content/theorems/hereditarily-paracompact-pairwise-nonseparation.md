---
name: 'Sets of points that cannot be separated in hereditarily paracompact spaces'
kind: general
concerns:
  properties: [hereditarily-paracompact, noetherian, compact, t2]
status: lean
lean: TopologyByExample.WeakLimits.noetherian_of_meeting
---
## Statement

Let $X$ be [hereditarily paracompact](../properties/hereditarily-paracompact.md)
and $A\subseteq X$. If no two points of $A$ have disjoint neighbourhoods
in $X$, then $A$ is a [Noetherian](../properties/noetherian.md) subspace.

In particular the set of limits of any proper filter on $X$ is Noetherian.

## Proof

The hypothesis passes to subsets of $A$, so it suffices to prove
that $A$ is compact. Assume $A\ne\varnothing$. Put
$$Z=A\cup(X\setminus\overline A).$$
This is dense in $X$, and $A$ is closed in $Z$. Thus neighbourhoods
in $Z$ of any two points of $A$ still meet, since their ambient open
representatives have a nonempty open intersection.

Start with a cover of $A$ by open subsets of $X$. Restrict them to $Z$
and adjoin $Z\setminus A$ to each member. Take a locally finite open
refinement in $Z$. Fix $a\in A$ and a neighbourhood of $a$ meeting only
finitely many members of the refinement. Every member that meets $A$
must meet this neighbourhood. The corresponding finitely many original
open sets therefore cover $A$.

Two neighbourhoods of limits of the same proper filter belong to the
filter, so they meet. $\blacksquare$
