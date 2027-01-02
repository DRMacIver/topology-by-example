---
name: "Countably compact, Perfectly normal implies Weight at most $\\mathfrak{c}$"
kind: implication
hypotheses: [countably-compact, perfectly-normal]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace
---
## Statement

Every [countably compact](../properties/countably-compact.md) [perfectly normal](../properties/perfectly-normal.md) space has [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md).

## Proof

Let $X$ be countably compact and perfectly normal, and let $Y$ be its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md). Then $Y$ is
[T₀](kolmogorov-quotient-t0.md),
[countably compact](kolmogorov-quotient-countably-compact.md) and
[perfectly normal](kolmogorov-quotient-perfectly-normal.md). A
[perfectly normal space is R₀](perfectly-normal-implies-r0.md), and an
[R₀ T₀ space is T₁](r0-t0-implies-t1.md), so points of $Y$ are closed. As $Y$ is normal, it
is Hausdorff.

Being countably compact and perfectly normal, $Y$ satisfies the
[countable chain condition](countably-compact-perfectly-normal-implies-countable-chain-condition.md)
and is [first countable](countably-compact-perfectly-normal-implies-first-countable.md). So
[$Y$ has at most $\mathfrak{c}$ points](first-countable-ccc-hausdorff-cardinality.md), and a
[first-countable space with at most $\mathfrak{c}$ points has weight at most $\mathfrak{c}$](first-countable-cardinality-at-most-c-implies-weight-at-most-c.md).
Finally, [$X$ has weight at most $\mathfrak{c}$ because $Y$ does](kolmogorov-quotient-weight-at-most-c.md).
$\blacksquare$
