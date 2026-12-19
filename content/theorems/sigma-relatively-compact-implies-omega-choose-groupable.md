---
name: Groupable ω-subcovers from a relatively compact exhaustion
kind: general
concerns:
  properties: [sigma-relatively-compact, omega-choose-groupable]
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.of_sigmaRelative
---
## Statement

Every [σ-relatively compact](../properties/sigma-relatively-compact.md) space
has the [groupable ω-subcover property](../properties/omega-choose-groupable.md).

## Proof

Write $X$ as the union of an increasing sequence $(A_n)$ such that
each open cover of $X$ has a finite subfamily covering $A_n$ for each $n$.
Taking successive finite unions gives the required monotonicity.

Fix an open $\omega$-cover. At stage $n$ discard the finitely many
members used in earlier blocks. The remaining family is still an
$\omega$-cover. Indeed, enlarge any finite set by one point missed by
each discarded member. A member containing the enlarged set must be unused.

Choose a finite block of unused members such that each subset of $A_n$
of size at most $n$ lies in a single member of the block. This is the
[finite selection for relatively compact sets](sigma-relatively-compact-implies-omega-menger.md).
For $n>0$, the $n$th powers of unused members cover $X^n$, so finitely
many suffice to cover $A_n^n$. Include an unused member if the block
would otherwise be empty.

Each finite set $F\subseteq X$ satisfies $F\subseteq A_n$ and $|F|\le n$
for all large $n$. The disjoint blocks therefore give the required
groupable $\omega$-subcover. $\blacksquare$
