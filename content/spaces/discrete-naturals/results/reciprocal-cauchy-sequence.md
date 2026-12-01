---
name: An incomplete inherited metric on a discrete subspace
status: lean
lean: TopologyByExample.BookIllustrations.reciprocal_sequence
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 1, p. 60'}
---
## Statement

Give $H=\{1/n:n\geq1\}\subseteq\mathbb R$ its inherited Euclidean metric.
The sequence $1,1/2,1/3,\dots$ is Cauchy, but has no cluster point in $H$.
Consequently this metric on the [discrete reciprocal subspace](../../../theorems/reciprocal-sequence-discrete.md)
is incomplete.

## Proof

In the ambient real line the sequence converges to zero, so it is Cauchy.
If a Cauchy sequence in a metric space has a cluster point, it converges to
that point. Any limit in $H$ would also be its limit in $\mathbb R$, hence
would be zero. But $0\notin H$. $\blacksquare$
