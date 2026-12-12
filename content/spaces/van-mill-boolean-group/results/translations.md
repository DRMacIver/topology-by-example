---
name: All homeomorphisms are translations
status: lean
lean: TopologyByExample.VanMill.translations
order: 30
references:
- {source: van-mill-1983-translations, locator: "Theorem 3.1"}
---
## Statement

For each homeomorphism $h:H\to H$ there is an $a\in H$ such that
$h(x)=x+a$ for all $x\in H$.

## Proof

Every fibre is a singleton. Apply the [extension theorem](extension.md)
with $A=\varnothing$. $\blacksquare$
