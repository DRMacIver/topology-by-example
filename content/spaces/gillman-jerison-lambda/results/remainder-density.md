---
name: Density of the retained remainder
status: lean
lean: TopologyByExample.GillmanJerisonLambda.closure_remainder_image
references:
- source: gillman-jerison
  locator: 6P.2, p. 97
---
## Statement

The closure of $\Lambda\setminus\mathbb R$ in $\beta\mathbb R$ is $\beta\mathbb R\setminus\mathbb R$.

## Proof

Given a neighbourhood of a nonreal point, shrink it to an open set whose closure lies in the original neighbourhood. Nonnatural real points are dense in $\beta\mathbb R$. Avoiding successive compact real intervals gives points $x_n$ in the smaller open set with $|x_n|>n$ and $x_n\notin\mathbb N$. Their range is closed in $\mathbb R$, and its hull avoids $H$, so stays in Λ. This hull contains a nonreal point: otherwise its compact pullback to $\mathbb R$ would be the unbounded closed range. That point lies in the original neighbourhood. Conversely, the retained remainder is contained in the closed ambient real remainder. $\blacksquare$
