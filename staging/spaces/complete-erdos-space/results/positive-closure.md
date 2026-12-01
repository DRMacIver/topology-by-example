---
name: The positive reciprocal-coordinate closure
status: lean
lean: TopologyByExample.CompleteErdos.closure_positiveCarrier
references:
- source: erdos-1940
  locator: pp. 734–736
---
## Statement

Let $P=\{x\in H:\text{for every }i,\ x_i=1/(n_i+1)\text{ for some }n_i\in\mathbb N\}$. Then $\overline P^{\,H}=E_c$.

## Proof

The inclusion $P\subseteq E_c$ and closedness of $E_c$ give $\overline P\subseteq E_c$. For $x\in E_c$ and $k\in\mathbb N$, leave every nonzero coordinate of $x$ unchanged and replace each zero coordinate $x_i$ by $1/((k+1)2^i)$. The resulting sequence $y^{(k)}$ has strictly positive reciprocal coordinates. Its difference from $x$ is dominated coordinatewise in absolute value by $(2^{-i}/(k+1))_i$, a square-summable sequence. Thus $y^{(k)}\in P$ and
$$\|y^{(k)}-x\|_2\leq\frac{\|(2^{-i})_i\|_2}{k+1}\longrightarrow0.$$
Hence $x\in\overline P$. $\blacksquare$
