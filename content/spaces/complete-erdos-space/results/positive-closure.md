---
name: The positive reciprocal-coordinate closure
status: lean
lean: TopologyByExample.CompleteErdos.closure_positiveCarrier
references:
- source: erdos-1940
  locator: pp. 734–736
---
## Statement

Let $P = \{x \in H : \text{for every } i \in \mathbb{N},\ x_i = 1/(n_i + 1) \text{ for some } n_i \in \mathbb{N}\}$. Then $\overline{P}^{\,H} = E_c$.

## Proof

Since $P \subseteq E_c$ and $E_c$ is closed in $H$ (as shown in the [complete metrizability proof](../completely-metrizable.md)), we have $\overline{P}^{\,H} \subseteq E_c$. Conversely, let $x \in E_c$. For each $k \in \mathbb{N}$, define a sequence $y^{(k)}$ by leaving every nonzero coordinate of $x$ unchanged and replacing each zero coordinate $x_i = 0$ by $1/((k + 1)2^i)$. Every coordinate of $y^{(k)}$ is a positive reciprocal of a positive integer, and $|y^{(k)}_i - x_i| \le 2^{-i}/(k + 1)$ for all $i \in \mathbb{N}$. Since $(2^{-i})_{i \in \mathbb{N}} \in H$, we have $y^{(k)} - x \in H$ and hence $y^{(k)} \in P$, with
$$\lVert y^{(k)} - x \rVert_2 \le \frac{\lVert (2^{-i})_{i \in \mathbb{N}} \rVert_2}{k + 1} \longrightarrow 0 \qquad (k \to \infty).$$
Thus $x \in \overline{P}^{\,H}$. $\blacksquare$
