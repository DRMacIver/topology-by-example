---
name: Kolmogorov quotient
arity: 1
lean: SeparationQuotient {arg1}
notation: '\operatorname{KQ}({arg1})'
phrase: "the Kolmogorov quotient of {arg1}"
---
## Definition

The **Kolmogorov quotient** (or **$T_0$ quotient**) $\operatorname{KQ}(X)$ of a
topological space $X$ is the quotient of $X$ by the equivalence relation of
topological indistinguishability: $x \sim y$ if and only if $x$ and $y$ belong
to the same open sets. It carries the quotient topology induced by the
canonical surjection $q : X \to \operatorname{KQ}(X)$.

## Notes

Every open set and every closed set of $X$ is saturated under $\sim$, so $q$
is simultaneously an open map, a closed map, and an inducing map whose preimage
establishes an order isomorphism between the open-set lattices of
$\operatorname{KQ}(X)$ and $X$. Every right inverse
$s : \operatorname{KQ}(X) \to X$ of $q$ is a continuous topological embedding.

Consequently, $\operatorname{KQ}(X)$ is always [T₀](../properties/t0.md), and
it preserves and reflects every topological property determined by the lattice
of open sets, including compactness, connectedness, path connectedness,
separability, countability axioms, regularity, normality, paracompactness,
metacompactness, Fréchet–Urysohn, sequentiality, and zero-dimensionality.
