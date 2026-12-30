---
name: Two extension tests for reflecting a relation on pairs of nodes
kind: general
concerns: {properties: [countable-chain-condition]}
status: lean
lean: TopologyByExample.ProjectiveParity.reflect_rel
---
## Statement

Consider an [integer tree reflecting pairs](diamond-reflection-for-pairs-of-tree-nodes.md),
with nodes represented by names. For a relation $R$ on pairs of
names there are arbitrarily high levels $\alpha$ with the following
property. Let $u,v$ have heights at least $\alpha$ and suppose

* some pair of extensions of $u,v$ belongs to $R$, and
* each common predecessor of $u,v$ has an extension $w$ with
  $(w,w)\in R$.

Then $u,v$ have predecessors $s,t$ of heights below $\alpha$
with $(s,t)\in R$. Extensions and predecessors may include the
original nodes.

## Proof

First choose a level $\beta$ reflecting the set of nodes
$\{w:(w,w)\in R\}$, using
[single-node reflection](diamond-binary-tree-reflecting-pairs.md).
Take a higher level $\alpha$ reflecting $R$ on pairs.

If $u,v$ differ before $\alpha$, apply reflection to the pair
of extensions in the first hypothesis. The resulting witnesses
are low enough to be predecessors of $u,v$ themselves.

Otherwise take their common predecessor at level $\alpha$ and
apply the second hypothesis. Single-node reflection gives a
predecessor $r$ of $w$ below $\beta$ with $(r,r)\in R$.
It precedes both $u$ and $v$. $\blacksquare$
