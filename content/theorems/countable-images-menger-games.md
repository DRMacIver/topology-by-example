---
name: 'Countable unions of continuous images in the Menger game'
kind: general
status: lean
lean: TopologyByExample.CoverGames.Wins.countable_images
concerns:
  properties: [menger, strategically-menger, 2-markov-menger, markov-menger]
---
## Statement

Let $X$ be the union of the images of continuous maps $f_i:Y_i\to X$,
$i\in\mathbb N$. Each of the following properties passes from all
$Y_i$ to $X$.

* [Menger](../properties/menger.md)
* [Strategically Menger](../properties/strategically-menger.md)
* [2-Markov Menger](../properties/2-markov-menger.md)
* [Markov Menger](../properties/markov-menger.md)

## Proof

Given the successive open covers of $X$, start a game on $Y_i$
at turn $i$ and keep it running on every later turn. At turn $n$
each active game receives the preimages of the current cover
under its map. Use its winning response on turn $n-i$, and for
each selected preimage take an original member giving that
preimage. Make these last choices by a fixed rule depending only
on the current cover, map and preimage.

Only finitely many games are active at each turn, so we have
chosen finitely many members of the cover. Each game covers its
domain and thus the choices cover $X$. A strategy using only
the current cover, or the current and preceding covers, still has
that restriction because each active game runs on consecutive
turns. Full history and unrestricted selection work in the same
way. $\blacksquare$
