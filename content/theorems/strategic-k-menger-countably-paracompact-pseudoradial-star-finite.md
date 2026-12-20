---
name: Star-finite refinements in pseudoradial spaces from the $k$-Menger game
kind: implication
hypotheses: [countably-paracompact, pseudoradial, strategically-k-menger]
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.CoverGames.stronglyParacompact_of_pseudoradial
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md),
[strategically $k$-Menger](../properties/strategically-k-menger.md)
[pseudoradial space](../properties/pseudoradial.md)
is [strongly paracompact](../properties/strongly-paracompact.md).

## Proof

Use the construction for [$k_1$-spaces](strategic-k-menger-countably-paracompact-k1-space-star-finite.md)
up to the sets $D_n=\bigcup_j E(j,f(n+j))$. Each is a countable
union of closed sets of which only finitely many meet any given
compact set. It suffices to show that $D_n$ is closed, since the
rest of the construction then applies unchanged.

If $D_n$ were not closed, pseudoradiality would give a transfinite
sequence in $D_n$ converging to a point outside it. This sequence
eventually escapes each finite initial union of the closed sets.
Choose successively later indices beyond the corresponding escape
stages. The chosen indices are cofinal, since any upper bound would
give a term outside every closed set in the union. Thus the ordinary
subsequence still converges. Together with its limit it forms a
compact set meeting infinitely many terms of the union, a contradiction. $\blacksquare$
