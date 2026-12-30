---
name: Noetherian spaces with open orbits are extremally disconnected
kind: implication
hypotheses: [open-orbits, noetherian]
conclusion: extremally-disconnected
status: lean
lean: TopologyByExample.OpenOrbitsSpace.extremallyDisconnected_of_noetherian
---
## Statement

Every [Noetherian](../properties/noetherian.md) space with
[open homeomorphism orbits](../properties/open-orbits.md) is
[extremally disconnected](../properties/extremally-disconnected.md).

## Proof

Every closed set is a finite union of
[irreducible closed sets](../glossary/irreducible-closed-set.md).
Otherwise the descending chain condition gives a minimal counterexample.
It is nonempty, since the empty set is the empty union. It must be a
union of two proper closed subsets, each of which has such a finite
decomposition by minimality, a contradiction.

Cover the space by finitely many irreducible closed sets and discard
redundant members. For a point $x$, choose a member $C$ containing it.
The complement $V$ of the union of all the other members is nonempty,
open and contained in $C$. The orbit of $x$ and $V$ are open and both
meet $C$, so by irreducibility they meet each other in $C$.

The open subspace $V$ of $C$ is itself irreducible. Moving a point of
$V$ in the orbit of $x$ to $x$ by a homeomorphism gives an irreducible
open neighbourhood $W$ of $x$. If $x\in\overline U$ for an open set
$U$, then $W\cap U$ is nonempty and hence dense in $W$. Thus
$W\subseteq\overline U$, proving that $\overline U$ is open.
$\blacksquare$
