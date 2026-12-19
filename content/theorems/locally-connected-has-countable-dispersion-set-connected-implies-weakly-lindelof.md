---
name: Connected locally connected spaces with a countable dispersion set are weakly Lindelöf
kind: implication
hypotheses: [locally-connected, has-countable-dispersion-set, connected]
conclusion: weakly-lindelof
status: lean
lean: TopologyByExample.DispersionOpenCovers.weaklyLindelof
---
## Statement

Every [connected](../properties/connected.md)
[locally connected](../properties/locally-connected.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

Let $D$ be a countable dispersion set. Each open set missing $D$
consists of isolated points. Indeed, each of its points lies in a
connected open neighbourhood inside it, which must be a singleton.

Assume $X$ has at least two points, the other cases being immediate.
If $x$ is isolated and outside $D$, its singleton cannot be closed by
connectedness. Choose $y\ne x$ in $\overline{\{x\}}$. The pair
$\{x,y\}$ is connected, since every neighbourhood of $y$ contains $x$.
Hence $y\in D$.

From any open cover select countably many members covering $D$.
Their union contains all isolated points by the preceding observation.
It is therefore dense. $\blacksquare$
