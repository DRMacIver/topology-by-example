---
name: Open embeddings lift to level refinements
kind: general
concerns:
  properties: [t2, countable-chain-condition]
status: lean
lean: TopologyByExample.LevelRefinement.openEmbedding
---
## Statement

Let $f:Y\to Z$ be an open embedding and $k:Z\to\mathbb N$ a function.
Then $f$ is an open embedding from the [level refinement](level-ideal-closure.md)
of $Y$ for $k\circ f$ to that of $Z$ for $k$.

## Proof

*Small sets pull back and push forward.*
Injectivity preserves finiteness on each level in both directions. For
a small set in $Z$, pull the witnessing neighbourhoods back by $f$.
At $y\in Y$ only the finitely many indices counted at $f(y)$ can occur.
For a small set in $Y$, take the images of its witnessing neighbourhoods.
These images are open, and a point of $Z$ belongs to none of them outside
$f[Y]$ and to only finitely many inside it.

*The map remains continuous and open.*
The preimage of a basic difference is the difference of the preimages,
so is open in the refined domain. Since $f$ is injective, the image of
a basic difference is the difference of the images, so is open in the
refined codomain. $\blacksquare$
