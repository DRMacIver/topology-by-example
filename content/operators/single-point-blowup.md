---
name: Single-point indiscrete blow-up
arity: 1
lean: TopologyByExample.SinglePointBlowUp {arg1}
notation: '\operatorname{BlowUp}_1({arg1})'
phrase: "the single-point indiscrete blow-up of {arg1}"
---
## Definition

For a nonempty topological space $X$, the **single-point indiscrete blow-up**
$\operatorname{BlowUp}_1(X)$ chooses a point $x_0 \in X$ and adjoins a single
duplicate point $x_0'$ carrying the topology induced by the retraction
$r : \operatorname{BlowUp}_1(X) \to X$ sending $x_0'$ to $x_0$ and fixing every
other point. If $X$ is empty, $\operatorname{BlowUp}_1(X)$ is empty.

## Notes

The retraction $r$ induces a homeomorphism between the
[Kolmogorov quotient](kolmogorov-quotient.md) of $\operatorname{BlowUp}_1(X)$
and the Kolmogorov quotient of $X$, so $\operatorname{BlowUp}_1(X)$ preserves
and reflects all Kolmogorov-invariant properties.

Unlike the [indiscrete double](indiscrete-double.md), duplicating only a single
point also preserves and reflects
[limit point compactness](../properties/limit-point-compact.md) and having a
[countable dispersion set](../properties/has-countable-dispersion-set.md), in
addition to [anticompactness](../properties/anticompact.md) and cardinality
classes, while destroying [T₀](../properties/t0.md) whenever $X$ is nonempty.
