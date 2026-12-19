---
name: Regions covered in one turn and Markov strategies
kind: general
concerns:
  properties: [markov-menger, markov-rothberger, markov-k-menger, markov-k-rothberger]
status: lean
lean: TopologyByExample.CoverGames.Selection.markov_iff
---
## Statement

Assign a subset $B_a$ of a set $Y$ to each label $a\in D$. In each
of countably many innings the first player offers a nonempty
$C\subseteq D$ with $\bigcup_{a\in C}B_a=Y$. The second player
chooses one label per turn, or finitely many per turn, aiming to cover
$Y$ by the corresponding sets.

For either response size the second player has a winning strategy
depending only on the current offer and inning number exactly when
there are sets $E_n$ with $Y=\bigcup_{n\in\mathbb N} E_n$ such that
each $E_n$ can be covered in one turn against every offer with that
response size.

## Proof

*From the sets to the strategy.* For each $n$ and each legal offer
fix a response covering $E_n$. Use this response at turn $n$.

*From the strategy to the sets.* Let $E_n$ consist of all points
covered in inning $n$ against every offer. If some point belonged to
none of these sets, choose at each turn an offer whose answer misses
it. The answer depends only on the inning number and that offer, so
these offers together defeat the strategy. Thus the $E_n$ cover
$Y$, and each can be covered in one turn by its defining responses.
$\blacksquare$
