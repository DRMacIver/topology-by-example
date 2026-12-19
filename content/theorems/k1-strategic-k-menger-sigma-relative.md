---
name: A countable relatively compact cover from a $k$-Menger strategy
kind: implication
hypotheses: [k1-space, strategically-k-menger]
conclusion: sigma-relatively-compact
status: lean
lean: TopologyByExample.CoverGames.sigmaRelative_of_kOne
---
## Statement

Every [strategically $k$-Menger](../properties/strategically-k-menger.md)
[$k_1$-space](../properties/k1-space.md) is
[σ-relatively compact](../properties/sigma-relatively-compact.md).

## Proof

Fix a winning strategy for the second player. After a finite history
$h$, let $B_h$ consist of the points covered by the reply to every
possible next move. Every open cover of $X$ has a finite subfamily
covering $B_h$. Indeed, if there is no finite subcover of $X$, the
finite unions form a $k$-cover. The reply to that cover uses only
finitely many members of the original cover.

For each $x\notin B_h$ fix a next move forcing the reply to miss $x$.
Suppose no countable family of the sets $B_h$ covers $X$. Recursively
choose $x_\alpha$ for $\alpha<\omega_1$. At stage $\alpha$, consider
all histories obtained from the empty history by finitely many of the
fixed moves using previously chosen points. There are only countably
many such histories, so choose $x_\alpha$ outside all their $B_h$.

Each compact set $K$ contains $x_\alpha$ for only finitely many
indices. Otherwise take a strictly increasing sequence of those
indices and play the fixed moves for the corresponding points in turn.
Each reply misses a point of $K$, so no selected open set contains
$K$, contradicting the winning strategy.

The saturation of $K$ is also compact, since every open union covering
$K$ covers its saturation. Thus only finitely many of the closed sets
$F_\alpha=\overline{\{x_\alpha\}}$ meet $K$. Indeed, any such meeting
puts $x_\alpha$ in the saturation. Every union of the $F_\alpha$ now
has closed trace on each compact set and hence is closed by the $k_1$
property.

For each $p$ remove the union of all $F_\alpha$ missing $p$. What
remains is an open neighbourhood of $p$ containing $x_\alpha$ for
only finitely many indices, since only finitely many $F_\alpha$
meet $\{p\}$. But the strategy gives the
[$k$-Menger property](strategically-k-menger-implies-k-menger.md),
hence the [Menger property](k-menger-implies-menger.md) and thus
[Lindelöfness](menger-implies-lindelof.md). Countably many of these
neighbourhoods cover $X$, contradicting the uncountability of
$\omega_1$. $\blacksquare$
