---
name: Strongly Fréchet–Urysohn spaces are Fréchet–Urysohn
kind: implication
hypotheses: [strongly-frechet-urysohn]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.StronglyFrechetUrysohn.frechet
---
## Statement

Every [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
space is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Given $x\in\overline A$, apply strong selection to the constant sequence
$A_n=A$. This yields a sequence in $A$ converging to $x$. $\blacksquare$
