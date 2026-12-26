---
name: "Locally second countable spaces are first countable"
kind: implication
hypotheses: [locally-second-countable]
conclusion: first-countable
status: lean
lean: TopologyByExample.LocallySecondCountableSpace.firstCountable
---
## Statement

Every [locally second countable](../properties/locally-second-countable.md)
space is [first countable](../properties/first-countable.md).

## Proof

Take a second countable neighbourhood $S$ of $x$. The members of a
countable base of $S$ containing $x$ are neighbourhoods of $x$ in $X$.
Every neighbourhood of $x$ in $X$ has trace on $S$ containing one of them. $\blacksquare$
