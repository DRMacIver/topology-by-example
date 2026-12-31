---
name: 'Condensation points in hereditarily paracompact spaces with weak bases'
kind: general
concerns:
  properties: [weakly-first-countable, hereditarily-paracompact]
status: lean
lean: TopologyByExample.RadialMore.Weak.countable_of_condensation
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md)
and [hereditarily paracompact](../properties/hereditarily-paracompact.md),
and the intersection $\uparrow x$ of all open neighbourhoods of $x$
is countable for each $x\in X$.
Let $A\subseteq X$ be uncountable, with every open cover of $X$ having
a finite subfamily covering $A$. Then uncountably many points of $X$
are condensation points of $A$, meaning that each of their open
neighbourhoods meets $A$ uncountably.

## Proof

Suppose the set $H$ of condensation points of $A$ is countable.
Then $Z=\bigcup_{x\in H}{\uparrow x}$ is countable.
On $Y=X\setminus H$ refine the cover by relatively open sets meeting $A$
countably to a locally finite open cover. Keep the members $V_i$ meeting
$A\setminus Z$ and choose $d_i\in V_i\cap(A\setminus Z)$.

Use the [decreasing sets detecting finiteness](weak-base-finite-intersections-compact.md)
for $A$. For each $i$ choose $f_i:H\to\mathbb N$ such that
$d_i\notin B_{f_i(x)}(x)$ for every $x\in H$. This is possible since
$d_i\notin{\uparrow x}$.

For any $g:H\to\mathbb N$ the set $S=\{d_i:f_i\le g\}$ is finite.
Indeed, at $x\in H$ it misses $B_{g(x)}(x)$. At $x\in Y$ some open
neighbourhood in $X$ has trace on $Y$ meeting just finitely many $V_i$
and contains a $B_n(x)$. This proves finiteness by the cited criterion.
Each point belongs to only finitely many $V_i$, so just finitely many
indices satisfy $f_i\le g$.

It follows that the set of indices is countable. The map $i\mapsto f_i$
has finite fibres, and its range is discrete in the second countable
space $\mathbb N^H$ with the product of discrete topologies. Otherwise
a sequence of distinct members would converge, giving a pointwise
bounded infinite family. Thus $A\setminus Z$ is covered by countably
many sets meeting $A$ countably, contradicting uncountability of $A$. $\blacksquare$
