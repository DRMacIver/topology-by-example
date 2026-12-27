---
name: 'Open copies in all nonempty open sets'
status: lean
lean: TopologyByExample.SplitPower.SplitSet.copies
order: 11
---
## Statement

Every nonempty open subset of $X^I$ contains an open copy of
$X^I$.

## Proof

In one factor every nonempty open set contains a
[clopen piece over a binary cylinder](exchange.md). Prepending
the specified prefix and retaining the side over a split base
is an order isomorphism of $X$ onto this piece by saturation.

Take a nonempty basic open box inside the given open set. Embed
each of the finitely many restricted factors onto such a piece
inside its restriction and use the identity elsewhere. The
resulting product map is a homeomorphism onto a clopen box. $\blacksquare$
