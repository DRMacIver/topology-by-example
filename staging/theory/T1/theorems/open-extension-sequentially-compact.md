---
name: An open extension is sequentially compact
kind: transfer
operator: open-extension
clauses:
  - [result.sequentially-compact]
status: lean
lean: TopologyByExample.OpenExtension.seqCompactSpace
---
## Statement

$X^{\triangledown}$ is [sequentially compact](../properties/sequentially-compact.md).

## Proof

The only neighbourhood of $p$ is $X^{\triangledown}$, which contains every term of every sequence. So every sequence converges to $p$. $\blacksquare$
