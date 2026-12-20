---
name: Indistinguishable points in weakly quasi-minimal spaces
kind: general
concerns:
  properties: [t0, indiscrete, finite, toronto]
status: lean
lean: TopologyByExample.WeaklyQuasiMinimal.class_cardinal
references:
  - {source: matthews-mcmaster-1994, locator: "pp. 8–9", note: "Weak and strong quasi-minimality"}
---
## Statement

Suppose $X$ is infinite, neither [T₀](../properties/t0.md) nor
[indiscrete](../properties/indiscrete.md), and weakly quasi-minimal,
meaning that $X$ embeds into every subspace of cardinality
$\kappa=|X|$. Let $p:X\to I$ be a surjection such that $p(x)=p(y)$
exactly when $x$ and $y$ belong to the same open sets. Then
$|I|=\operatorname{cf}(\kappa)<\kappa$ and every fibre of $p$
has size less than $\kappa$.

## Proof

Every [fibre is smaller than the space](weak-quasi-minimal-small-class.md)
and [there are fewer than $\kappa$ fibres](weak-quasi-minimal-few-classes.md).

If the union over $D\subseteq I$ of the corresponding fibres has
cardinality $\kappa$, then [the union meets as many classes as $X$](weak-quasi-minimal-full-classes.md).
Thus the [cofinality of a small cover](cofinality-of-small-cover.md)
gives $|I|=\operatorname{cf}(\kappa)$. $\blacksquare$
