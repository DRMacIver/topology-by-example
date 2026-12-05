---
name: A paracompact product has a paracompact second factor if the first is nonempty
kind: transfer
operator: product
clauses:
  - [~result.paracompact, arg2.paracompact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.paracompactSpace_of_paracompactSpace_prod_right
references:
  - {source: engelking, locator: "Proposition 5.1.29"}
---
## Statement

If $X \times Y$ is [paracompact](../properties/paracompact.md) and $X$ is
nonempty, then $Y$ is paracompact.

## Proof

Choose $x_0 \in X$ and consider the continuous section $j : Y \to X \times Y$,
$y \mapsto (x_0, y)$, of the second projection $\pi_2 : X \times Y \to Y$. Given
an open cover $\mathcal{U}$ of $Y$, pull it back along $\pi_2$ to an open cover
of $X \times Y$, take a locally finite open refinement $\mathcal{V}'$, and pull
$\mathcal{V}'$ back along $j$ to obtain a locally finite open refinement of
$\mathcal{U}$. $\blacksquare$

Nonemptiness of $X$ is necessary: if $X$ is empty, then $X \times Y$ is empty
and hence paracompact for every space $Y$.
