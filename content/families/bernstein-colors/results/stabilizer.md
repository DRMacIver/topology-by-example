---
name: 'Countable point stabilizers'
order: 29
when: [higher, splits]
status: lean
lean: TopologyByExample.BernsteinGroup.stabilizer
---
## Statement

Suppose $\dim_{\mathbb R}V>1$ and $X$ splits every eligible closed
relation. For every $a\in X$ there are only countably many
self-homeomorphisms of $X$ fixing $a$.

## Proof

By the [affine formula](affine.md), each such homeomorphism is
$x\mapsto qx+(1-q)a$ for some nonzero rational $q$. $\blacksquare$
