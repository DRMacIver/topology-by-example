---
name: Finite responses and single choices for an upward closed winning condition
kind: general
concerns:
  properties: [strategically-menger, strategically-rothberger, strategically-k-menger, strategically-k-rothberger]
status: lean
lean: TopologyByExample.CoverGames.Selection.single_iff
---
## Statement

Let $D$ be a set and $P$ a property of subsets of $D$ preserved by
enlargement. In each inning the first player offers a nonempty
$C\subseteq D$ with $P(C)$. The second player selects either one
element of $C$ in the single-choice game or a finite subset of $C$
in the finite-choice game. After countably many innings the second
player wins if the set of all elements selected has property $P$.

An *adaptive rule* specifies a legal offer at each state, an initial
state and a next state for each choice at each state.

The second player has a winning strategy in the single-choice game
if and only if both of the following hold.

* The second player has a winning strategy in the finite-choice game.
* Every adaptive rule for the first player admits a play of single
  choices winning for the second player.

## Proof

*From the two conditions to a single-choice strategy.* If no offer
is legal the result is vacuous. Fix a winning finite-choice strategy.
After any fixed history let $H(C)$ be its next response to $C$.
Call $Q\subseteq D$ good if the second player can force the union
of $Q$ and the next finitely many single choices to contain $H(C)$
for some legal $C$. The number of choices may depend on the play
and may be zero.

If every offer permits a choice $a$ with $Q\cup\{a\}$ good, then
$Q$ is good by using the corresponding continuation. Thus from
a bad $Q$ the first player can offer a set all of whose choices leave
a bad set. If $\emptyset$ were bad, these offers would give an
adaptive rule, with states the bad sets and transition by adjoining
the chosen element. Take a winning play against this rule. The set
$C$ of choices is itself a legal offer. The finite set $H(C)$ has
already been collected at some finite stage, when the state must
therefore be good, a contradiction.

Starting with the empty history, use the strategy for
$Q=\emptyset$. Stop at the first positive number of turns when the
choices contain some $H(C)$. Append a witnessing $C$ to the history
of the finite-choice strategy, using a fixed choice rule, and repeat
with an empty collection. Every block is finite and nonempty and its
endpoint and witness depend only on the history so far. The witnesses
give an infinite play against the finite-choice strategy. Its choices
are among the actual choices, so preservation by enlargement gives
the win.

*From a single-choice strategy to both conditions.* Singletons are
finite. Against any adaptive rule, recursively play the strategy's
answer to the offers seen so far and pass to the resulting next
state. This play wins. $\blacksquare$
