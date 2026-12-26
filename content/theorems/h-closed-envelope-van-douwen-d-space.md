---
name: D-spaces and refined Stone–Čech products
kind: transfer
operator: h-closed-envelope
clauses:
  - [~arg1.tychonoff-space, ~result.van-douwen-d-space, arg1.van-douwen-d-space]
status: lean
lean: TopologyByExample.HClosedEnvelope.vanDouwenD
---
## Statement

Let $X$ be [Tychonoff](../properties/tychonoff-space.md). If its
[refined Stone–Čech product](../operators/h-closed-envelope.md) is a
[D-space](../properties/van-douwen-d-space.md), then $X$ is a D-space.

## Proof

Identify $X$ with its [closed copy](h-closed-envelope-embedding.md)
in the product. Extend a neighbourhood assignment on $X$ by lifting each
assigned open set to an open representative in the product and assigning
the open complement of $X$ to every point outside $X$. Take a closed discrete
set whose assigned neighbourhoods cover the product. Its intersection with
$X$ is closed discrete there, and the original neighbourhoods assigned to
this intersection cover $X$. $\blacksquare$
