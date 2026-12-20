---
name: Single replies on countable unions of continuous images
kind: general
concerns:
  properties: [rothberger, strategically-rothberger, markov-rothberger]
status: lean
lean: TopologyByExample.SumMenger.one_countable_images
---
## Statement

Suppose continuous maps $f_i:Z_i\to X$, for $i\in\mathbb N$, have
images covering $X$. Each of the following properties passes from all
the $Z_i$ to $X$.

* [Rothberger](../properties/rothberger.md)
* [Strategically Rothberger](../properties/strategically-rothberger.md)
* [Markov Rothberger](../properties/markov-rothberger.md)

## Proof

Partition the innings into infinite sets $I_i$ and enumerate each $I_i$
in increasing order. In the innings of $I_i$, pull the covers back
along $f_i$ and play the given rule on $Z_i$. Lift the chosen member
to one member of the original cover by a fixed choice of representative
as in the [finite-reply argument](menger-countable-images.md).

There is exactly one active rule per inning. Every point of $X$ lies
in the image of some $f_i$, and the choices in $I_i$ cover that image.
For the selection principle the sequence of covers is given in advance.
For a strategy, the previous moves of the active rule lie in the
available history. For a Markov strategy the inning determines both
the rule and its local inning, so only the current cover is needed.
$\blacksquare$
