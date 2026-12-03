---
name: Finite products of Lindelöf P-spaces are Lindelöf
kind: general
status: lean
lean: TopologyByExample.PSpace.lindelofSpace_pi
references:
- source: misra-1972
  locator: Proposition 4.2(h), iterated
concerns:
  properties:
  - p-space
  - lindelof
  operators:
  - product
---
## Statement

For any finite index set $J$ and family $(X_i)_{i \in J}$ of [Lindelöf](../properties/lindelof.md) [P-spaces](../properties/p-space.md), the product $\prod_{i \in J} X_i$ is Lindelöf.

## Proof

We proceed by induction on $|J|$. If $J = \emptyset$, the product is a one-point space, hence Lindelöf. If $J = J' \cup \{j_0\}$ with $j_0 \notin J'$, then $\prod_{i \in J'} X_i$ is Lindelöf by the inductive hypothesis and is a [P-space](p-space-finite-products.md); therefore $\prod_{i \in J} X_i$, being homeomorphic to $\bigl(\prod_{i \in J'} X_i\bigr) \times X_{j_0}$, is Lindelöf because [the product of a Lindelöf P-space with a Lindelöf space is Lindelöf](p-space-lindelof-product.md). $\blacksquare$
