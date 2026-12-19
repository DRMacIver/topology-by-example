---
name: From finite responses to single choices in covering games
kind: general
concerns:
  properties: [strategically-menger, strategically-rothberger, strategically-k-menger, strategically-k-rothberger, omega-rothberger]
status: lean
lean: TopologyByExample.CoverGames.strategic_one_of_adaptive
---
## Statement

Use nonempty open covers, [$\omega$-covers](../properties/omega-rothberger.md)
or [$k$-covers](../properties/k-rothberger.md) throughout. Suppose that
the second player has a winning strategy in the game where the first
player presents a cover on each turn, the second player chooses finitely
many members, and the chosen members must together form a cover of
the same kind.

Assume also that for countable covers one can make *adaptive selections*.
This means that if a countable cover is specified at each state, with an
initial state and a rule taking the current state and the chosen index
to the next state, there is a play choosing one member of each successive
cover so that the chosen members form a cover of the same kind.

Then the second player has a winning strategy in the game where only
one member can be chosen on each turn.

## Proof

Fix a winning strategy $M$ for finite selections. Each cover has a
countable subcover of the required kind, by playing against $M$ with
the same cover every turn. If there are no legal covers the result
is immediate.

Fix a finite history for $M$. Write $H(\mathcal U)$ for the finite
response to the next cover $\mathcal U$ after this history. We show
that the second player can collect all the members of some
$H(\mathcal U)$ in finitely many turns of the single-choice game.
The cover $\mathcal U$ need not be one of the covers presented.

Call a family $\mathcal P$ *good* if the second player can achieve
this goal when credited with the members of $\mathcal P$ at the start.
In particular, any family already containing some $H(\mathcal U)$ is
good. For every family $\mathcal P$ that is not good, there is a cover
$\mathcal C$ such that adjoining any one of its members still leaves
a family that is not good. Otherwise, make a choice on the first turn
that leaves a good family and continue with its strategy.

Suppose the empty family were not good. Use the families that are not
good as states, starting with the empty family. At each state take a
countable subcover of the corresponding $\mathcal C$ and pass to the
family obtained by adjoining the selected member. By adaptive selection
the members collected in some play form a cover $\mathcal U$ of the
required kind. All of $H(\mathcal U)$ therefore appears within some
finite initial segment of that play, giving a good state. This
contradiction proves the claim.

Run the collecting strategy in successive blocks, starting with the
empty history for $M$. End a block at the first positive number of
turns when its choices contain some $H(\mathcal U)$. Pick a witness
$\mathcal U$ by a fixed choice rule, append it to the history for
$M$, and start the next block. Each block is finite and nonempty,
and its endpoint and witness depend only on the history up to that
turn. The witnesses give a full play against $M$. Every member chosen
by $M$ appears among the single choices, so these choices form the
required cover. $\blacksquare$
