---
name: Finite replies on countable unions of continuous images
kind: general
concerns:
  properties: [menger, strategically-menger, 2-markov-menger, markov-menger]
status: lean
lean: TopologyByExample.SumMenger.finite_countable_images
---
## Statement

Let $f_i:Z_i\to X$ be continuous for $i\in\mathbb N$ and suppose
$X=\bigcup_i f_i[Z_i]$. Each of the following properties passes from
all the $Z_i$ to $X$.

* [Menger](../properties/menger.md)
* [Strategically Menger](../properties/strategically-menger.md)
* [2-Markov Menger](../properties/2-markov-menger.md)
* [Markov Menger](../properties/markov-menger.md)

The images may overlap and need not be closed.

## Proof

For each open cover of $X$, pull it back along $f_i$. Fix a representative
from the original cover for each member of the pullback, depending only on
$i$, the cover and the member. A finite reply on $Z_i$ now gives a finite
reply on $X$ which covers the image of every point covered by that reply.

Start the play on $Z_i$ at inning $i$. For the Menger property the
entire sequence of covers is given in advance, so choose the finite
selections for each tail all at once. For the strategic properties fix
a winning strategy of the specified kind on each $Z_i$. In inning $n$
take the union of the replies at local inning $n-i$ for $i\le n$.
This is a finite reply. Each $Z_i$ sees a complete sequence of covers,
so every $x=f_i(z)$ is covered when the local reply covers $z$.

Shifting to a tail respects each information restriction. In particular,
if a rule uses only its last two covers, these come from the current and
preceding innings of the original play. On its first turn it uses just
the current cover. $\blacksquare$
