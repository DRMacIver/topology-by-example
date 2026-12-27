---
name: 'Dense pseudocompact subspaces and isolated points'
kind: general
concerns:
  properties: [t2, frechet-urysohn, pseudocompact, has-isolated-point]
status: lean
lean: TopologyByExample.EscapingTraces.dense_minimal
---
## Statement

Let $Y$ be a [Hausdorff](../properties/t2.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space with
dense isolated points. If $D\subseteq Y$ is dense and
[pseudocompact](../properties/pseudocompact.md), then $D=Y$.

## Proof

Suppose $y\notin D$. Take a sequence of isolated points converging
to $y$. Its range $R$ lies in $D$ by density and is infinite,
since a finite set is closed. The compact set $R\cup\{y\}$ is closed
in the Hausdorff space $Y$. Hence $R$ is closed in $D$, as well as open.
Number its points by the integers in $\mathbb N$ and take the function
on $D$ giving each point of $R$ its number and vanishing off $R$.
This unbounded function is continuous, contradicting pseudocompactness. $\blacksquare$
