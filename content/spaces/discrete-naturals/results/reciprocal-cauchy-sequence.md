---
name: An incomplete inherited metric on a discrete subspace
status: lean
lean: TopologyByExample.BookIllustrations.reciprocal_sequence
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 1, p. 60'}
---
## Statement

Give $H = \{1/n : n \ge 1\} \subseteq \mathbb{R}$ its inherited Euclidean metric. The sequence
$1, 1/2, 1/3, \dots$ is Cauchy in $H$ but has no cluster point in $H$. Consequently, this
metric on the [discrete reciprocal subspace](../../../theorems/reciprocal-sequence-discrete.md)
is incomplete.

## Proof

In the ambient real line $\mathbb{R}$, the sequence $(1/n)_{n \ge 1}$ converges to $0$ and is
therefore Cauchy, so it is also Cauchy in the subspace $H$ with the inherited metric. If a
Cauchy sequence in a metric space has a cluster point, it converges to that point. Any limit
of $(1/n)_{n \ge 1}$ in $H$ would also be its limit in $\mathbb{R}$ and hence would equal $0$,
which is impossible since $0 \notin H$. Thus $(1/n)_{n \ge 1}$ has no cluster point in $H$, and
in particular does not converge in $H$, so the inherited metric on $H$ is incomplete.
$\blacksquare$
