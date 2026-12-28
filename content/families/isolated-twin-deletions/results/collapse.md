---
name: 'Which pairs can a second countable space distinguish?'
order: 10
when: [selective]
status: lean
lean: TopologyByExample.IsolatedTwins.Data.collapse
---
## Statement

Let $K$ be selective. For every continuous map $f:K\to Z$
into a second countable Urysohn space there are at most
countably many $a\in A$ with $f(a,0)\ne f(a,1)$.

## Proof

Choose a countable base for $Z$. If $f(a,0)\ne f(a,1)$ then
some two basic neighbourhoods of these points have disjoint
closures. Fix such a pair of basic sets and take the inverse
images $F,G$ of their closures. These are disjoint closed
subsets of $K$.

By the [common limit bound](common.md) applied to $F$ and $G$,
the set $p[F]\cap p[G]$ is countable. Thus each pair of basic
sets detects only countably many codes $a$. Take the union over
all pairs with disjoint closures. $\blacksquare$
