---
name: Products of Markov strategies
kind: general
status: lean
lean: TopologyByExample.CoverGames.Rule.markov_prod
concerns:
  operators: [product]
  properties: [markov-menger, markov-rothberger]
references:
  - source: caruvana-clontz-holshouser-2024-selection
    locator: 'Preprint, Corollary 4.19'
---
## Statement

Use the [ordinary game with nonempty open covers](scheduled-upper-vietoris.md).
Suppose the second player has a winning Markov strategy on each factor,
with [one choice](../properties/markov-rothberger.md) in both games
or [finite choices](../properties/markov-menger.md) in both games.
Then the second player has a winning Markov strategy with the same
response size on the product.

## Proof

Call a subset a *region* if it can be covered by an allowed reply to
every nonempty open cover. A winning Markov strategy gives a sequence
of regions covering the space. For each turn take the points covered
against every offer.
If a point were missed by all these regions, one could choose offers
turn by turn defeating the strategy at that point.

Let $D,E$ be regions in $X,Y$ respectively. If a factor is empty the
product is empty, so any singleton reply suffices. Otherwise fix a
product cover. At each $x$ cover $Y$ by the vertical sides of open
rectangles whose horizontal sides contain $x$ and which lie in cover
members. Choose an allowed family of these vertical sides covering $E$.
For each choose a witnessing rectangle and intersect their horizontal
sides, obtaining a neighbourhood $U_x$ with $U_x\times E$ covered
by one allowed reply. An empty intersection means $X$. Now choose an
allowed family from the $U_x$ covering $D$ and combine its witnessing
replies. This covers $D\times E$ and respects the size restriction.

Schedule all pairs of regions and fix one witnessing
reply for each pair and each possible cover. $\blacksquare$
