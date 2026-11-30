---
name: 'If the space is completely normal, then $2^{\aleph_1} \le \mathfrak{c}$'
status: lean
lean: TopologyByExample.FranklinRajagopalanInitial.two_pow_aleph_one_le_continuum
order: 7
---
## Statement

If $X_1$ is [completely normal](../../../properties/completely-normal.md), then
$2^{\aleph_1} \le \mathfrak{c}$.

## Proof

The indices $\beta + 1$, $\beta < \omega_1$, form a subspace $S$ of $X_1$ of
cardinality $\aleph_1$. It is discrete: by the result that
[the indices form a closed copy of $\omega_1$](indices-closed-copy-of-omega-one.md),
each $\beta + 1$ has a neighbourhood in $X_1$ whose indices are those of the open
set $\{\beta + 1\} = \{s : \beta < s < \beta + 2\}$ of $\omega_1$, so it meets $S$ only
in $\beta + 1$. The space $X_1$ is [separable](../separable.md). So if $X_1$ is
completely normal, then $2^{\aleph_1} = 2^{|S|} \le \mathfrak{c}$, by the theorem that
[in a separable completely normal space every discrete subspace has at most continuum many subsets](../../../theorems/jones-lemma-completely-normal-separable.md).
$\blacksquare$
