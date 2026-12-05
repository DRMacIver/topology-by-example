---
name: A countably paracompact product has a countably paracompact first factor if the second is nonempty
kind: transfer
operator: product
clauses:
  - [~result.countably-paracompact, arg1.countably-paracompact]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.countablyParacompactSpace_of_countablyParacompactSpace_prod_left
references:
  - {source: engelking, locator: "Theorem 5.2.2"}
---
## Statement

If $X \times Y$ is [countably paracompact](../properties/countably-paracompact.md)
and $Y$ is nonempty, then $X$ is countably paracompact.

## Proof

Choose $y_0 \in Y$ and consider the continuous section $i : X \to X \times Y$,
$x \mapsto (x, y_0)$, of the first projection $\pi_1 : X \times Y \to X$. Given
a countable open cover $\mathcal{U}$ of $X$, pull it back along $\pi_1$ to a
countable open cover of $X \times Y$, take a locally finite open refinement
$\mathcal{V}'$, and pull $\mathcal{V}'$ back along $i$ to obtain a locally
finite open refinement of $\mathcal{U}$. $\blacksquare$

Nonemptiness of $Y$ is necessary: if $Y$ is empty, then $X \times Y$ is empty
and hence countably paracompact for every space $X$.
