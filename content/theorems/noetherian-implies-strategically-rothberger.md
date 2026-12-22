---
name: Every Noetherian space is strategically Rothberger
kind: implication
hypotheses: [noetherian]
conclusion: strategically-rothberger
status: lean
lean: TopologyByExample.CoverGames.noetherian_strategic
---
## Statement

Every [Noetherian](../properties/noetherian.md) space is
[strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

On each turn, if some points remain uncovered, choose a member of the
current cover containing at least one of them. Otherwise choose any member.
Fix the choices in advance for each cover and each possible closed remainder.
As long as the remainder is nonempty it strictly decreases at every turn.
Since a descending chain of closed sets stabilises, the chosen sets cover
the space after finitely many turns. $\blacksquare$
