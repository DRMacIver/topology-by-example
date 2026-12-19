---
name: Positive selections for compact traces in $k$-Menger spaces
kind: general
concerns:
  properties: [k-menger, compact]
status: lean
lean: TopologyByExample.CoverGames.compactTraces.select_of_kMenger
---
## Statement

Let $f\colon\mathbb N\to X$ be a sequence in a
[$k$-Menger](../properties/k-menger.md) space. Call $P\subseteq\mathbb N$
positive if $f[P]$ lies in no compact set. From any sequence of positive
sets $P_n$ one can choose $i_n\in P_n$ with $\{i_n:n\in\mathbb N\}$
positive.

## Proof

For each $n$ take the family of all open sets missing at least one
point of $f[P_n]$. This is a $k$-cover, since otherwise every open
superset of some compact $K$ would contain $f[P_n]$. Then $f[P_n]$
would lie in the saturation of $K$, which is compact since any open
union covering $K$ covers its saturation too.

Use the $k$-Menger property to select finitely many members of each
family so that all selected sets together form a $k$-cover.
For each set selected at stage $n$ take an index in $P_n$ whose
image it misses. The resulting finite sets $F_n$ of indices have
positive union. Otherwise some selected open set would contain a
compact set containing all the chosen images, including the very
point it misses.

Since $X$ is [$k$-Lindelöf](k-menger-implies-k-lindelof.md),
the [finite block lemma](compact-traces-select-blocks.md) now gives
the desired choices. $\blacksquare$
