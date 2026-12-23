---
name: A Baire closed-point wedge has a Baire left summand when the left summand has no isolated point
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, arg1.has-isolated-point, ~result.baire, arg1.baire]
exchange: true
status: lean
lean: TopologyByExample.SatX2.Wedge.baireSpace_left_of_wedge
lean_proof: "fun hX hY h ↦ by let := hX; let := hY; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun hi ↦ TopologyByExample.SatX2.Wedge.baireSpace_left_of_wedge hi h"
---
## Statement

Let $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md) and suppose that $X$ has no [isolated point](../properties/has-isolated-point.md). If the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is a [Baire space](../properties/baire.md), then so is $X$.

The same holds with the two summands exchanged.

## Proof

Let $x_0$ be the closed point of $X$ at which the wedge is formed. The set $A = X \setminus \{x_0\}$ is open in $X$, and it is dense in $X$ because $\{x_0\}$ is not open. The image of $A$ in $X \vee Y$ is open and homeomorphic to $A$, so $A$ is a Baire space as an open subspace of a Baire space. Now let $(D_n)$ be dense open subsets of $X$. The sets $D_n \cap A$ are dense open in $A$, so their intersection is dense in $A$, hence dense in $X$ since $A$ is dense in $X$. This intersection is contained in $\bigcap_n D_n$, which is therefore dense.

Exchanging the two summands changes the wedge sum only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
