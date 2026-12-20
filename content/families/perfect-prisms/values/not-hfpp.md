---
property: homeomorphism-fixed-point-property
value: false
when: [symmetric]
status: lean
lean: TopologyByExample.CWPerfect.hfpp
lean_proof: "fun h ↦ h_symmetric ((TopologyByExample.CWPerfect.hfpp odd torsion o hf).mp h)"
---
With the [chosen homeomorphism](../index.md) $g$ of $Y$, send
$(z,t)$ to $(g(z),1-t)$. This homeomorphism of the prism has no
fixed point. It exchanges $(x,0)$ and $(y,1)$, so in the case of two
attachments it extends by exchanging the two cylinders by the identity
in their respective coordinates. No point off the prism can then be
fixed. $\blacksquare$
