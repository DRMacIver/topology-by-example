---
name: 'The initial part is the whole space exactly when $\mathfrak{t} = \aleph_1$'
status: lean
lean: TopologyByExample.FranklinRajagopalan.initialSet_eq_univ_iff
order: 3
---
## Statement

$X_1 = X$ if and only if $\mathfrak{t} = \aleph_1$.

## Proof

$X_1 = X$ exactly when every index is countable, that is, when $\tau \le \omega_1$.
Since $\tau \ge \omega_1$ (see the definition), this means $\tau = \omega_1$. By the
theorem that
[the least ordinal that indexes a tower is the initial ordinal of the tower number](../../../theorems/tower-length-initial-ordinal.md),
$\tau = \omega_1$ if and only if $\mathfrak{t} = \aleph_1$. $\blacksquare$
