---
name: Compact closures on open orbits from the Menger game
kind: implication
hypotheses: [open-orbits, baire, countably-paracompact, strategically-menger]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CoverGames.locallyRelative_of_openOrbits_menger
---
## Statement

A [Baire](../properties/baire.md),
[countably paracompact](../properties/countably-paracompact.md),
[strategically Menger](../properties/strategically-menger.md) space with
[open orbits](../properties/open-orbits.md) is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

The winning strategy implies the Lindelöf property by repeating a
single cover. Hence countable paracompactness gives paracompactness.

Fix a point $x$. Its orbit is open and closed, since all other orbits
are open. It is therefore Baire and paracompact. Sending everything
outside the orbit to $x$ gives a continuous retraction, so the orbit
inherits a winning strategy by pulling back covers and playing the
corresponding selections.

As the orbit is nonempty and Baire it is of second category. The
[Menger game argument](paracompact-strategically-menger-second-category-implies-not-nowhere-locally-compact.md)
gives a closed compact set with nonempty interior in the orbit, namely
an intersection of closures of possible responses. The set is closed
in the whole space and its interior there is still nonempty. A
homeomorphism taking an interior point to $x$ gives a closed compact
neighbourhood of $x$. Its interior has compact closure. $\blacksquare$
