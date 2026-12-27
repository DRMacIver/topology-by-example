---
name: 'Lindelöf degrees for the four support rules'
order: 9
status: lean
lean: TopologyByExample.RankedSigma.degrees
---
## Statement

The Lindelöf degrees are
$$
L(X_c)=L(X_s)=L(X_\sigma)=\mathfrak c,\qquad L(X_f)=\mathfrak c^+.
$$

## Proof

The [closed discrete set of size $\mathfrak c$](../values/closed-discrete-continuum.md)
gives the common lower bound. Cover the space by open sets
meeting it in at most one point.

The [bound by stages](stage-covers.md) gives the upper bounds
for $X_c$ and $X_f$. For $X_c$ take $R=\omega_1$ and
$\kappa=\mathfrak c$. For $X_f$ take $R$ the initial ordinal of
$\mathfrak c^+$ and $\kappa=\mathfrak c^+$. The required strict
bounds follow from regularity of the successor cardinals.
For $X_s$ use the [sparse cover bound](sparse-cover.md).
For $X_\sigma$ use the [cover bound for pieces](piece-cover.md)
with the identity map.

Finally $|\Gamma|>\mathfrak c$ by the
[cardinality calculation](cardinals.md). The sets
$\{S\in X_f:d\notin S\}$ for $d\in\Gamma$ cover $X_f$.
Any selection of at most $\mathfrak c$ of these open sets
misses the point consisting of the selected labels. $\blacksquare$
