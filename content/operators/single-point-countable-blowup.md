---
name: Countable single-point indiscrete blow-up
arity: 1
lean: TopologyByExample.SinglePointCountableBlowUp {arg1}
notation: '\operatorname{BlowUp}_1^{\aleph_0}({arg1})'
phrase: "the countable single-point indiscrete blow-up of {arg1}"
---
## Definition

For a nonempty topological space $X$, the **countable single-point indiscrete blow-up** $\operatorname{BlowUp}_1^{\aleph_0}(X)$ chooses a point $x_0 \in X$ and adjoins a countably infinite indiscrete fibre $I_{\aleph_0}$ carrying the topology induced by the retraction $r : \operatorname{BlowUp}_1^{\aleph_0}(X) \to X$ collapsing the adjoined fibre to $x_0$ and fixing every other point. If $X$ is empty, $\operatorname{BlowUp}_1^{\aleph_0}(X)$ is empty.

## Notes

The retraction $r$ induces a homeomorphism between the [Kolmogorov quotient](kolmogorov-quotient.md) of $\operatorname{BlowUp}_1^{\aleph_0}(X)$ and the Kolmogorov quotient of $X$, so $\operatorname{BlowUp}_1^{\aleph_0}(X)$ preserves and reflects every Kolmogorov-invariant property.

Unlike taking a product with an indiscrete space, blowing up a single point preserves and reflects [limit point compactness](../properties/limit-point-compact.md) while destroying [T₀](../properties/t0.md), [anticompactness](../properties/anticompact.md), and [biconnectedness](../properties/biconnected.md) whenever $X$ is nonempty.
