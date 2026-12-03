---
value: false
status: lean
lean: TopologyByExample.BoxRealPower.not_locallyConnected
---
## Proof

Suppose $X$ were locally connected. Then the connected component $C$ of the zero sequence $0 \in X$
would be open, so $C$ would contain an open box $\prod_{n \in \mathbb{N}} V_n$ about $0$. Choose a
nonzero real $t_n \in V_n$ for each $n \in \mathbb{N}$, so the sequence $t = (t_n)_{n \in \mathbb{N}}$
lies in $C$.

Define $f : X \to X$ by $(f(x))(n) = (n / t_n) x(n)$. Since each coordinate map is multiplication
by a constant (zero at $n = 0$, nonzero for $n \ge 1$), the preimage under $f$ of any basic open
box is a basic open box (or empty), so $f$ is continuous. The preimage under $f$ of the
[clopen set of bounded sequences](connected.md) is therefore clopen in $X$; it contains $0$ (as
$f(0) = 0$ is bounded) but excludes $t$ (as $f(t) = (n)_{n \in \mathbb{N}}$ is unbounded). This
separates $0$ and $t$, contradicting that both belong to the connected component $C$.
$\blacksquare$
