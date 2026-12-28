---
value: true
status: lean
lean: TopologyByExample.GoodDowker.ordinal_compact_strictlyFrechet
lean_proof: by exact TopologyByExample.GoodDowker.ordinal_compact_strictlyFrechet
  required_pos_club_2d_guessing_2d_star
---
## Proof

The points of [Good’s ordinal space](../good-ordinal-dowker-space/index.md)
have countable local bases, so only $\infty$ needs attention.
Let $\infty\in\overline{A_n}$ for every $n$ and put
$S_n=A_n\cap\omega_1$.

Choose a point $\delta$ of level zero satisfying two conditions for every
$n$. If $S_n$ is countable, then $S_n\subseteq[0,\delta]$. If $S_n$ is
uncountable, then the ladder at $\delta$ meets $S_n$ cofinally. Indeed,
each countable trace is bounded, and for each uncountable trace
[club guessing](../../axioms/club-guessing-star.md) provides a club of
suitable stages. A countable intersection of clubs is club, so it meets
the stationary level zero.

List the countably many compact open sets $B(\beta,0)$ for $\beta\le\delta$.
Choose $a_n\in A_n\cap([0,\delta]\cup\{\infty\})$ outside the first $n$
sets in this list. For a countable trace this is possible since the
complement of the first $n$ sets is a neighbourhood of $\infty$.
For an uncountable trace take a sufficiently late ladder point in $S_n$.
Each $B(\beta,0)$ for $\beta<\delta$ lies below or at $\beta$,
and $B(\delta,0)=\{\delta\}$.

Every compact subset of the ordinal space has compact intersection with
the clopen segment $[0,\delta]$. Finitely many sets in the list cover
that intersection. Thus $a_n$ eventually avoids each such compact set,
which proves $a_n\to\infty$. $\blacksquare$
