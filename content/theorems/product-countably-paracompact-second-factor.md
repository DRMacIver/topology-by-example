---
name: A countably paracompact product has a countably paracompact second factor if the first is nonempty
kind: transfer
operator: product
clauses:
  - [~result.countably-paracompact, arg2.countably-paracompact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.countablyParacompactSpace_of_countablyParacompactSpace_prod_right
references:
  - {source: engelking, locator: "Theorem 5.2.2"}
---
## Statement

If $X \times Y$ is [countably paracompact](../properties/countably-paracompact.md)
and $X$ is nonempty, then $Y$ is countably paracompact.

## Proof

Choose $x_0 \in X$ and consider the continuous section $j : Y \to X \times Y$,
$y \mapsto (x_0, y)$, of the second projection $\pi_2 : X \times Y \to Y$. Given
a countable open cover $\mathcal{U}$ of $Y$, pull it back along $\pi_2$ to a
countable open cover of $X \times Y$, take a locally finite open refinement
$\mathcal{V}'$, and pull $\mathcal{V}'$ back along $j$ to obtain a locally
finite open refinement of $\mathcal{U}$. $\blacksquare$

Nonemptiness of $X$ is necessary: if $X$ is empty, then $X \times Y$ is empty
and hence countably paracompact for every space $Y$.
