---
name: From $k$-covers to $\omega$-covers under maps with finite compact images
kind: general
concerns:
  properties: [k-rothberger, omega-rothberger, k-menger, omega-menger]
status: lean
lean: TopologyByExample.CoverGames.Wins.omega_of_finite_images
---
## Statement

Let $f:X\to Y$ be a continuous surjection such that $f[K]$ is finite
for every compact $K\subseteq X$. A winning selection rule for
[$k$-covers](../properties/k-rothberger.md) of $X$ gives one for
[$\omega$-covers](../properties/omega-rothberger.md) of $Y$ with
the same restrictions on choices and information.

In each case a rule selects one member per cover, or finitely many
members per cover, from a sequence indexed by $\mathbb N$. It wins
if the selected sets together form a cover of the given kind.
Besides the turn number, the rule may use one of four kinds of
information — the current cover, the current cover and its immediate
predecessor when available, all covers up to and including the current
turn, or the whole sequence.

## Proof

Replace each $\omega$-cover of $Y$ by the family of inverse images
of its members. These sets are open and proper by continuity and
surjectivity. Each compact $K\subseteq X$ lies in one of them, since
$f[K]$ lies in some member of the $\omega$-cover.

Apply the rule on $X$ to the resulting $k$-covers. Return the images
of the chosen sets, which recover the original members by surjectivity.
These operations act on one cover at a time, preserving the restrictions
on choices and information.

Given a finite subset of $Y$, lift each of its points to $X$. The
resulting finite set is compact, so it lies in a single chosen set.
Its image contains the given finite subset. Thus the returned sets
form an $\omega$-cover. $\blacksquare$
