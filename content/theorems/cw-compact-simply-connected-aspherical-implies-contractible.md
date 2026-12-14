---
name: Compact simply connected aspherical CW-complexes are contractible
kind: implication
hypotheses:
- cw-complex
- compact
- simply-connected
- aspherical
conclusion: contractible
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_simplyConnected_aspherical_contractible
---
## Statement

Every [compact](../properties/compact.md) [simply connected](../properties/simply-connected.md) [aspherical](../properties/aspherical.md) [CW-complex](../properties/cw-complex.md) is [contractible](../properties/contractible.md).

## Proof

A compact CW-complex has finitely many cells, hence a finite maximum cell dimension $N$. Pick a basepoint $x_0$ (which exists because simply connected spaces are nonempty) and construct a contraction $H_k : [0, 1] \times X^{(k)} \to X$ of the $k$-skeleton to $x_0$ by induction on $k$. On the finite $0$-skeleton $X^{(0)}$, choose a path from each $0$-cell to $x_0$ using path-connectedness. Given $H_k$ on $X^{(k)}$, for each $(k + 1)$-cell $\Phi : D^{k+1} \to X$ the map on $(\{0\} \times D^{k+1}) \cup ([0, 1] \times \partial D^{k+1})$ determined by $\Phi$ and $H_k$ sends $\{1\} \times \partial D^{k+1}$ to $x_0$, defining an element of $\pi_{k+1}(X, x_0)$. Since $\pi_1(X, x_0) = 0$ (by simple connectedness) and $\pi_n(X, x_0) = 0$ for all $n \ge 2$ (by asphericity), this map is null-homotopic relative to the boundary; composing a null-homotopy with radial projection from $(1, 0)$ extends $H_k$ continuously across $[0, 1] \times D^{k+1}$ with constant value $x_0$ at $t = 1$. Pasting over the finitely many compact closed cells yields $H_{k+1}$ on $X^{(k+1)}$, and $H_N$ contracts $X = X^{(N)}$ to $x_0$. $\blacksquare$
