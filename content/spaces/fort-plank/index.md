---
name: Fort plank
construction:
  operator: product
  args: [opc-discrete-naturals, fort-uncountable]
lean:
  type: OnePoint ℕ × OnePoint (WithDiscreteTopology ℝ)
  module: TopologyByExample.Spaces.FortPlank
forms:
  subject: the Fort plank
---
## Definition

Take the product $K\times L$ of the
[convergent sequence with its limit](../opc-discrete-naturals/index.md)
and the [uncountable Fort space](../fort-uncountable/index.md).
Write $K=\mathbb N\cup\{p\}$ and $L=D\cup\{q\}$, where $D$ is the
discrete real line. In each factor the added point has the cofinite
sets containing it as its neighbourhoods.

## Description

Both factors are one-point compactifications of discrete spaces.
Their product is [Eberlein compact](../../theorems/product-eberlein-compact.md).
Deleting the corner $(p,q)$ gives a subspace that
[fails to be realcompact](hereditarily-realcompact.md).
