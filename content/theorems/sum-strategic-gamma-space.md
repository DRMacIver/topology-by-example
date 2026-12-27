---
name: A strategically Rothberger summand preserves the γ property
kind: transfer
operator: sum
clauses:
  - [~arg1.gamma-space, ~arg2.strategically-rothberger, result.gamma-space]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.sum_strategic
---
## Statement

If $X$ has [the γ property](../properties/gamma-space.md) and
$Y$ is [strategically Rothberger](../properties/strategically-rothberger.md), then the
[sum](../operators/sum.md) $X\sqcup Y$ has the γ property.
The same holds with the summands exchanged.

## Proof

For an open $\omega$-cover of the sum, use the
[countable test on the strategic summand](omega-cover-strategic-summand-test.md).
This applies because a γ-space is
[ω-Rothberger](gamma-space-implies-omega-rothberger.md) and hence ω-Lindelöf.
The sum of $X$ with the countable test set has
[the γ property](sum-countable-gamma-space.md). Choose a γ-subcover of
the test cover and list distinct members in a sequence. Pull them back
and enlarge each preimage to a member of the original cover. Every point
belongs to all but finitely many terms. Since the terms are proper, no
one set can occur infinitely often, so their range is a γ-cover. $\blacksquare$
