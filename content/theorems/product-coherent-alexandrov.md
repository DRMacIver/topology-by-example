---
name: Products of coherent Alexandrov spaces
kind: transfer
operator: product
clauses:
  - [~arg1.alexandrov, ~arg1.coherent, ~arg2.alexandrov, ~arg2.coherent, result.coherent]
status: lean
lean: TopologyByExample.coherentSpace_prod_of_alexandrov
lean_proof: "fun ha hc hb hd ↦ @TopologyByExample.coherentSpace_prod_of_alexandrov X Y _ _ ha hc hb hd"
---
## Statement

If $X$ and $Y$ are [coherent](../properties/coherent.md)
[Alexandrov](../properties/alexandrov.md) spaces, then $X\times Y$ is coherent.

## Proof

Write $U_x$ for the least open neighbourhood of $x\in X$ and $V_y$
for that of $y\in Y$. Each is compact, since a cover member containing
the point contains its least open neighbourhood. Each is also saturated.

The least open neighbourhood of $(x,y)$ is $U_x\times V_y$.
A saturated set contains these rectangles for all its points, so if
it is compact it is a finite union of them. Two such rectangles meet in
$$
(U_x\cap U_{x'})\times (V_y\cap V_{y'}).
$$
Both factors are compact by coherence, so the rectangle is compact.
The intersection of two compact saturated sets is a finite union of
these compact intersections. $\blacksquare$
