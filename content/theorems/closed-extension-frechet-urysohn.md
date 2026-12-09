---
name: A closed extension preserves the Fréchet–Urysohn property
kind: transfer
operator: closed-extension
clauses:
  - [~arg1.frechet-urysohn, result.frechet-urysohn]
status: lean
lean: TopologyByExample.closedExtension_frechetUrysohnSpace
---
## Statement

If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), then so is its closed extension $X^*$.

## Proof

Let $S \subseteq X^*$ and $z \in \overline{S}$. If the added point $p$ belongs to $S$, the constant sequence $(p)$ converges to $z$. Otherwise $z \in X$ and $S \subseteq X$ has a sequence converging to $z$ in $X$, hence also in $X^*$. $\blacksquare$
