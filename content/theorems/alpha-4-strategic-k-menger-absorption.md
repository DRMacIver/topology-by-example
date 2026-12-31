---
name: 'A relatively compact set absorbing convergence in the $k$-Menger game'
kind: general
concerns:
  properties: [alpha-4, strategically-k-menger]
status: lean
lean: TopologyByExample.CoverGames.relative_absorption
---
## Statement

Let $X$ be [strategically $k$-Menger](../properties/strategically-k-menger.md)
and have [$\alpha_4$](../properties/alpha-4.md). For each $x\in X$ there
is a set $V$ with the following properties.

* Every open cover of $X$ has a finite subfamily covering $V$.
* $V$ contains the intersection of all neighbourhoods of $x$.
* If every neighbourhood of $x$ misses only finitely many points of
  $S$, then $V$ misses only finitely many points of $S$.

## Proof

Call a set satisfying the first condition relatively compact. The
intersection $P$ of all neighbourhoods of $x$ is compact since any
open set containing $x$ covers $P$.

Fix a winning strategy for the second player. At any finite history
$h$ following it, let $B_h$ consist of the points covered by the reply
to every possible next move. Then $B_h$ is relatively compact. Indeed,
if an open cover has no finite subcover, the finite unions of its
members form a $k$-cover. The reply to this move covers $B_h$ using
only finitely many original members. For each $y\notin B_h$ fix a
one-round continuation $T(h,y)$ whose reply misses $y$.

Suppose no $V$ works. For every finite family $F$ of histories the
set $P\cup\bigcup_{h\in F}B_h$ is relatively compact. Its complement
must contain a countably infinite set $S(F)$ converging to $x$.
Starting with the empty history, repeatedly adjoin $T(h,y)$ whenever
$F$ is a finite family of histories already obtained, $h\in F$ and
$y\in S(F)$. The union over countably many stages is countable and
closed under these continuations.

Exhaust this collection by increasing finite families $F_n$.
By $\alpha_4$ a set converging to $x$ meets infinitely many $S(F_n)$.
Adjoining $x$ gives a compact set $K$. At each current history $h$,
choose $n$ with $h\in F_n$ and $y\in K\cap S(F_n)$, and continue to
$T(h,y)$. No selected open set ever contains $K$. This contradicts
the winning property. $\blacksquare$
