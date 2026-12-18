---
name: Product of the Khalimsky fan and the binary prefix tree
construction:
  operator: product
  args: [khalimsky-fan, binary-prefix]
lean:
  type: TopologyByExample.KhalimskyFan × TopologyByExample.BinaryPrefix
  module: TopologyByExample.Theorems.CoherentAlexandrovProduct
forms:
  subject: the product of the Khalimsky fan and the binary prefix tree
---
## Definition

Give the [Khalimsky fan](../khalimsky-fan/index.md) and the
[binary prefix tree](../binary-prefix/index.md) their
[product topology](../../operators/product.md). A neighbourhood
basis at $(x,w)$ consists of sets $U\times C_w$, where $U$ runs
through neighbourhoods of $x$ in the fan and $C_w$ consists of all
words extending $w$, including $w$ itself.
