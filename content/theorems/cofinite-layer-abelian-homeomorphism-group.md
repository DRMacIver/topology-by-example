---
name: 'Noncommuting homeomorphisms of a cofinite layer extension'
kind: transfer
operator: cofinite-layer
clauses:
  - [~result.abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.CofiniteLayer.not_abelianHomeomorphismGroup
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$
has a [nonabelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

Identify the added layer with $\mathbb R$. The permutations $t\mapsto -t$
and $t\mapsto t+1$ extend by the identity on $X$ to homeomorphisms,
since both the maps and their inverses are
[continuous](cofinite-layer-maps.md). Composing in the two orders sends
$0$ to $1$ and to $-1$. $\blacksquare$
