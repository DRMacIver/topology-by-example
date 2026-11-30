---
name: If the space is completely normal, then $2^{\mathfrak{t}} \le \mathfrak{c}$
status: lean
lean: TopologyByExample.FranklinRajagopalan.two_pow_towerNumber_le_continuum
order: 10
---
## Statement

If $X$ is [completely normal](../../../properties/completely-normal.md), then
$2^{\mathfrak{t}} \le \mathfrak{c}$.

## Proof

The set $S$ of indices $\beta + 1$, $\beta < \tau$, is
[discrete as a subspace](successor-indices-discrete.md), and $|S| = |\tau| = \mathfrak{t}$,
since $\beta \mapsto \beta + 1$ is injective and $\tau$ has no greatest element.
The space $X$ is [separable](../separable.md). So if $X$ is completely normal,
then $2^{\mathfrak{t}} = 2^{|S|} \le \mathfrak{c}$, by the theorem that
[in a separable completely normal space every discrete subspace has at most continuum many subsets](../../../theorems/jones-lemma-completely-normal-separable.md).
$\blacksquare$
