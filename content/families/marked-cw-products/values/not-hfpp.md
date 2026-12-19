---
property: homeomorphism-fixed-point-property
value: false
when: [moving]
status: lean
lean: TopologyByExample.CWProducts.hfpp
lean_proof: "fun h ↦ h_moving ((TopologyByExample.CWProducts.hfpp m).mp h)"
---
On $S^2$ choose coordinates with the marked direction on the first axis.
Rotate the first two coordinates through $\pi s$ and negate the last coordinate.
On $S^3\subset\mathbb C^2$ instead multiply by $e^{i\pi s}$. Acting trivially
on the other factors gives homeomorphisms $g_s$ of $Y$ with $g_0(v)=v$
and $g_1$ fixed-point-free. On the prism use
$(x,t)\mapsto(g_{1-|2t-1|}(x),1-t)$. The inverse uses the inverse motions.
This exchanges the marked ends and extends by swapping any two attached cylinders.
A fixed point would lie at height $1/2$, where $g_1$ acts. $\blacksquare$
