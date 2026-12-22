---
name: A disjoint sum is Rothberger iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: rothberger
axioms: []
status: lean
lean: TopologyByExample.SumMenger.rothberger_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[Rothberger](../properties/rothberger.md) if and only if
both summands are Rothberger.

## Proof

*From the summands to the sum.*
Use the even terms of a sequence of open covers for $X$ and the odd
terms for $Y$. Apply the Rothberger property to the corresponding traces
on each summand. For each chosen trace take one original member inducing
it. The even choices cover $X$ and the odd ones cover $Y$.

*From the sum to the summands.*
Enlarge each member of a cover of $X$ by $Y$.
From each extended cover choose one member so that the choices cover
the sum. Their traces cover $X$. Interchanging the two spaces proves the
assertion for $Y$. $\blacksquare$
