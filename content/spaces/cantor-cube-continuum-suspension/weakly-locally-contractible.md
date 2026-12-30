---
value: true
status: lean
lean: TopologyByExample.CantorFan.suspension_weaklyLocallyContractible
lean_proof: >-
  TopologyByExample.CantorFan.suspension_weaklyLocallyContractible ℝ
---
Write $q(b,t)$ for the image of $(b,t)$ in the suspension. Delete
the upper pole. On this open set the homotopy
$$
 H(s,q(b,t))=q(b,(1-s)t)
$$
contracts this open set to the lower pole. The only ambiguous choice
of $b$ occurs at $t=0$, where the homotopy fixes the pole.

The product of the identity on the interval with $q$ is a
quotient map, being a continuous surjection from a compact space
onto the product of the interval with a [Hausdorff space](t2.md).
It remains a quotient map over the open set where the upper pole
is deleted. The formula before taking the quotient is continuous,
so the homotopy is continuous.

Deleting the lower pole instead and replacing $t$ by $1-t$ as
the height gives a contraction to the upper pole. The two open
sets cover the suspension. $\blacksquare$
