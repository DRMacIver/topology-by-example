---
name: First-countable regular $k$-Menger spaces are weakly locally compact
kind: implication
hypotheses: [first-countable, regular, k-menger]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.weaklyLocallyCompact_of_kMenger
lean_proof: TopologyByExample.ForbiddenTriples.weaklyLocallyCompact_of_kMenger _ h3
---
## Statement

Every [first-countable](../properties/first-countable.md)
[regular](../properties/regular.md) [$k$-Menger](../properties/k-menger.md)
space is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Suppose a point $x$ has no compact neighbourhood. Take a decreasing
neighbourhood base $(U_n)_{n\in\mathbb N}$ at $x$. Each $\overline{U_n}$
is noncompact. By the [closure argument for relatively compact sets](regular-sigma-relatively-compact-implies-sigma-compact.md)
there is an open cover of the space no finite part of which covers $U_n$.
The finite unions of its members form a $k$-cover $\mathcal V_n$.
Indeed, they are proper and each compact set is covered by finitely many
members of the original cover.

For any finite selections from the $\mathcal V_n$, choose $x_n\in U_n$
outside the union selected at stage $n$. Then $x_n\to x$, so
$\{x\}\cup\{x_n:n\in\mathbb N\}$ is compact. No selected member
contains this set, contrary to the $k$-Menger property. $\blacksquare$
