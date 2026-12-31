---
name: 'A Markov strategy in countably tight pseudoradial spaces from reaping, grouping and the $P$-ideal dichotomy'
kind: implication
hypotheses: [countable-tightness, pseudoradial, k-rothberger]
conclusion: markov-menger
axioms: [reaping-grouping-dichotomy]
status: lean
lean: TopologyByExample.CoverGames.ReapingGroupingDichotomy.markov_of_tight_pseudoradial
lean_proof: "TopologyByExample.CoverGames.ReapingGroupingDichotomy.markov_of_tight_pseudoradial (X := X) a1 h3"
---
## Statement

Assume [reaping, grouping and the $P$-ideal dichotomy](../axioms/reaping-grouping-dichotomy.md).
Every [pseudoradial](../properties/pseudoradial.md)
[$k$-Rothberger](../properties/k-rothberger.md) space of
[countable tightness](../properties/countable-tightness.md) is
[Markov Menger](../properties/markov-menger.md).

## Proof

Let $X$ be such a space. Reaping and grouping give eventual finite
selections for compact covers, as in the
[compactly coherent case](reaping-grouping-dichotomy-markov.md).
Also $X$ is [Lindelöf](k-lindelof-implies-lindelof.md).

Each set meeting every compact set finitely is
[locally finite](compact-finite-tight-pseudoradial.md), hence
countable by Lindelöfness. Local finiteness is precisely what the
[selection argument](eventual-compact-p-ideal.md) uses to make the
compact-finite sets a $P$-ideal. Applying the
[dichotomy to this ideal](compact-finite-p-ideal-dichotomy.md)
now gives a countable cover by relatively compact sets, yielding
[a Markov winning strategy](sigma-relatively-compact-implies-markov-menger.md).
$\blacksquare$
