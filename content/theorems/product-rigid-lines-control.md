---
name: Control from a rigid factor with a middle point
kind: general
concerns: {properties: [rigid, connected, alexandrov, artinian, t0]}
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.controlled_of_rigid_lines
---
## Statement

Let $F$ be a connected [rigid](../properties/rigid.md)
[Alexandrov space](../properties/alexandrov.md) containing a point
$a$ that is neither isolated nor closed. Let $X$ be an Artinian
T₀ space. Suppose each homeomorphism of $F\times X$ maps vertical
lines $\{b\}\times X$ to vertical lines. Then every point of the
product is [controlled](commuting-marked-indiscrete-fibres.md).

## Proof

The [action on vertical lines](product-parallel-chain-actions.md)
induces a homeomorphism of $F$, hence the identity. The action on
the second coordinate is locally constant in the first, so it is
the same on every line. Thus fixing $(a,x)$ forces $(b,x)$ to be
fixed for each $b$. The singleton of $(a,x)$ is neither open nor
closed, as one sees by restricting to $F\times\{x\}$.
$\blacksquare$
