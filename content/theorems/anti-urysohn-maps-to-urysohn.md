---
name: "Maps from anti-Urysohn spaces to Urysohn spaces"
kind: general
concerns: {properties: [anti-urysohn, urysohn]}
status: lean
lean: TopologyByExample.AntiUrysohnSpace.apply_eq_apply
---
## Statement

Every continuous map from an [anti-Urysohn](../properties/anti-urysohn.md) space to a [Urysohn](../properties/urysohn.md) space is constant.

## Proof

If $f(x)\ne f(y)$ choose neighbourhoods $U,V$ of these two values
with disjoint closures. The inverse images of their interiors are nonempty
open sets. Their closures are contained in $f^{-1}(\overline U)$ and
$f^{-1}(\overline V)$, respectively, so they are disjoint. $\blacksquare$
