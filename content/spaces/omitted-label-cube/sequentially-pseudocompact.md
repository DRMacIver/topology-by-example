---
value: true
status: lean
lean: TopologyByExample.OmissionCube.sequentiallyPseudocompact
---
Every nonempty open set contains a nonempty cylinder on a finite
level. Indeed, at level $\infty$ a basic neighbourhood allows all
sufficiently large finite levels and fixes only finitely many entries.
For large $n$ the number $2^{n+1}$ of labels exceeds the number of
these entries. We may therefore prescribe those entries freely on
level $n$ and keep the defaults everywhere else.

Given nonempty open sets $U_k$, choose inside each one such a
cylinder on level $n_k$. Pick an array $x_k$ in its trace on $R_{n_k}$.
Reset all entries outside the cylinder's finite set of restrictions
to their defaults. This can only reduce the set of exceptions, so
$x_k$ remains admissible.

Only countably many blocks occur among the cylinder restrictions.
Write $C$ for their set. Thin to a subsequence on which the arrays
converge on all blocks in $C$. For this, record the default bits
$b(n_k)$ for $b\in C$ and the entries in those blocks which are
exceptional for at least one $k$. There are only countably many
resulting sequences of bits, so a diagonal subsequence makes each
eventually constant. All other entries in the blocks in $C$ follow
the corresponding defaults.

Pass to a further subsequence on which the levels are constant or
tend to infinity. In the constant case all untouched blocks use
fixed defaults, so the points converge in the
[closed subspace](compact.md) $X$.

In the other case take a point at level $\infty$ with the limiting
entries on $C$ and zeros elsewhere. Given a basic neighbourhood,
all sufficiently late terms satisfy its level restriction and the
finitely many requirements in $C$. In the other blocks we may set
the finitely many required entries to zero while retaining the
defaults elsewhere, since eventually these entries miss a label.
This leaves the chosen cylinders' restrictions intact. Thus every
neighbourhood of the point meets all sufficiently late open sets
of the subsequence. $\blacksquare$
