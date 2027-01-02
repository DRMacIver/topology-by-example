---
name: Countable convergently strongly Choquet spaces are first-countable
kind: implication
hypotheses: [countable, convergently-strongly-choquet]
conclusion: first-countable
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.firstCountable_of_countable
---
## Statement

Every [countable](../properties/countable.md)
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md)
space is [first countable](../properties/first-countable.md).

## Proof

Fix $x$ and enumerate the points of $\overline{\{x\}}$. For each
such point $z$ which is distinguishable from $x$, choose an open
neighbourhood of $x$ missing $z$. This is possible since every
neighbourhood of $z$ contains $x$.

Against a convergent strategy mark $x$ throughout, intersecting each
reply with the next chosen neighbourhood and using the whole reply if
the list runs out. The moves form a neighbourhood base at some $y$.
Since all moves contain $x$, we have $y\in\overline{\{x\}}$. By the
choice of neighbourhoods, $y$ is indistinguishable from $x$. The same
moves therefore give a countable neighbourhood base at $x$. $\blacksquare$
