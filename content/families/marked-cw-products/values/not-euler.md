---
property: euler-characteristic-zero
value: false
when: [no-odd-sphere]
status: lean
lean: TopologyByExample.CWProducts.euler
lean_proof: "fun h ↦ h_no_odd_sphere ((TopologyByExample.CWProducts.euler m).mp h)"
---
The factors $A,K,R,T$ have Euler characteristic one, $S^2$ has Euler
characteristic two and $P$ has Euler characteristic three. Multiply the factors
present and use the [deformation retraction](../index.md). $\blacksquare$
