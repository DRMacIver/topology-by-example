---
name: Productively Lindelöf
aliases: [productive Lindelöfness]
role: secondary
counted: false
lean: (TopologyByExample.ProductivelyLindelof X)
lean_invariant: TopologyByExample.ProductivelyLindelof.invariant
forms:
  adjective: productively Lindelöf
  predicate: is productively Lindelöf
  negation: is not productively Lindelöf
  plural: are productively Lindelöf
  plural_negation: are not productively Lindelöf
---
## Definition

A space $X$ is **productively Lindelöf** if the [product](../operators/product.md)
$X\times Y$ is [Lindelöf](lindelof.md) for every Lindelöf space $Y$.

## Motivation

Taking successive finite powers as partners gives
[Lindelöfness of all finite powers](../theorems/productively-lindelof-implies-omega-lindelof.md).
The [Alster condition](../theorems/alster-implies-productively-lindelof.md)
suffices for productive Lindelöfness. It applies both to
[σ-compact spaces](../theorems/sigma-compact-implies-alster.md)
and to [Lindelöf P-spaces](../theorems/lindelof-p-space-implies-alster.md).
