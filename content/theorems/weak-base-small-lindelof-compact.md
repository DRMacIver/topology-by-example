---
name: 'Counting compact sets via hereditarily Lindelöf subspaces'
kind: general
concerns:
  properties: [weakly-first-countable, hereditarily-paracompact, hereditarily-lindelof]
status: lean
lean: TopologyByExample.RadialMore.Weak.countable_of_small_lindelof
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md)
and [hereditarily paracompact](../properties/hereditarily-paracompact.md).
Suppose also that every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
subspace is countable and that the intersection of the open neighbourhoods
of each point is countable. If every open cover of $X$ has a finite
subfamily covering $K\subseteq X$, then $K$ is countable.

## Proof

Every Noetherian subspace is hereditarily Lindelöf since all its subsets
are compact. Also the closure of any countable subset is separable and
hereditarily paracompact, hence
[hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).
Both kinds of subspaces are therefore countable. The
[tree argument at condensation points](weak-base-countable-compact-tree.md)
applies. $\blacksquare$
