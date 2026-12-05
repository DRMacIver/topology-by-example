---
name: A paracompact product has a paracompact first factor if the second is nonempty
kind: transfer
operator: product
clauses:
  - [~result.paracompact, arg1.paracompact]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.paracompactSpace_of_paracompactSpace_prod_left
references:
  - {source: engelking, locator: "Proposition 5.1.29"}
---
## Statement

If $X \times Y$ is [paracompact](../properties/paracompact.md) and $Y$ is
nonempty, then $X$ is paracompact.

## Proof

Choose $y_0 \in Y$ and consider the continuous section $i : X \to X \times Y$,
$x \mapsto (x, y_0)$, of the first projection $\pi_1 : X \times Y \to X$. Given
an open cover $\mathcal{U}$ of $X$, pull it back along $\pi_1$ to an open cover
$\{\pi_1^{-1}(U) : U \in \mathcal{U}\}$ of $X \times Y$, take a locally finite
open refinement $\mathcal{V}'$ in $X \times Y$, and pull $\mathcal{V}'$ back
along $i$. The preimages $\{i^{-1}(V') : V' \in \mathcal{V}'\}$ form a locally
finite open refinement of $\mathcal{U}$. $\blacksquare$

Nonemptiness of $Y$ is necessary: if $Y$ is empty, then $X \times Y$ is empty
and hence paracompact for every space $X$.
