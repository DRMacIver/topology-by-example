---
name: 'Eventual selections for finite words'
kind: general
concerns:
  operators: [short-words]
  properties: [strategically-k-menger, strategically-k-rothberger]
status: lean
lean: TopologyByExample.ShortWord.eventualCovers
---
## Statement

In each round one player presents a family of open sets containing
every finite set in some member. The whole space may occur. The
second player selects finitely many members. Require that each fixed
finite set lie in one of the selected members in every sufficiently
late round.

A strategy for the second player achieving this on $X$ gives one
on the [space of finite words](../operators/short-words.md) $W(X)$.
If the original strategy selects at most one set in each round, the
new one can do the same.

## Proof

In round $n$, given a family $\mathcal U_n$ on $W(X)$, pass to
the family of open $V\subseteq X$ such that $W_n(V)$ lies in some
member of $\mathcal U_n$. Every finite $E\subseteq X$ lies in such
a $V$. Indeed, $W_n(E)$ is finite, so some member contains it.
Then [enlarge the alphabet](short-words-thicken.md).

Apply the strategy on $X$ to the families presented so far. For
each selected $V$, choose a member of $\mathcal U_n$ containing
$W_n(V)$, using a fixed choice function. A finite set of words has
a maximum length bound $m$ and uses only finitely many letters.
In all sufficiently late rounds $n\ge m$ the strategy catches these
letters in a single $V$, so the corresponding member catches all
the given words. $\blacksquare$
