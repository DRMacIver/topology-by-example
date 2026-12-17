---
name: Double-power-continuum single-point indiscrete blow-up
arity: 1
lean: TopologyByExample.SinglePointSuperBlowUp {arg1}
notation: '\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}({arg1})'
phrase: "the double-power-continuum single-point indiscrete blow-up of {arg1}"
---
## Definition

For a nonempty topological space $X$, the **double-power-continuum single-point indiscrete blow-up** $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ chooses a point $x_0 \in X$ and adjoins an indiscrete fibre $I_{2^{2^{\mathfrak{c}}}}$ of cardinality $2^{2^{\mathfrak{c}}}$ carrying the topology induced by the retraction $r : \operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X) \to X$ collapsing the adjoined fibre to $x_0$ and fixing every other point. If $X$ is empty, $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ is empty.

## Notes

The retraction $r$ induces a homeomorphism between the [Kolmogorov quotient](kolmogorov-quotient.md) of $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ and the Kolmogorov quotient of $X$, so $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ preserves and reflects every Kolmogorov-invariant property.

Unlike taking a product with an indiscrete space, blowing up a single point preserves and reflects [limit point compactness](../properties/limit-point-compact.md) while destroying [T₀](../properties/t0.md), [anticompactness](../properties/anticompact.md), and [biconnectedness](../properties/biconnected.md) whenever $X$ is nonempty.
