---
name: A retained copy of βℕ
status: lean
lean: TopologyByExample.GillmanJerisonLambda.isClosedEmbedding_retainedNaturals
---
## Statement

The map from $\beta\mathbb N$ to Λ obtained by extending $n\mapsto-n-1$ is a closed embedding.

## Proof

The reflection $x\mapsto-x-1$ extends to an involution of $\beta\mathbb R$. Composing it with the natural-hull embedding gives a continuous injection. Its image lies in the hull of $(-\infty,-1]$, which is disjoint from $H$, so lies in Λ. Compactness of $\beta\mathbb N$ and Hausdorffness of Λ make the injection a closed embedding. $\blacksquare$
