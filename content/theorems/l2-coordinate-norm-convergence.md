---
name: Coordinate and norm convergence in real ℓ²
kind: general
status: lean
lean: TopologyByExample.CompleteErdos.tendsto_of_coordinates_and_norm
concerns:
  spaces:
  - complete-erdos-space
---
## Statement

Let $(u_j)_{j \in J}$ be a family in $\ell^2(\mathbb{N}, \mathbb{R})$, let
$x \in \ell^2(\mathbb{N}, \mathbb{R})$, and let $\mathcal{F}$ be a filter on
$J$. If $u_j(i) \to x_i$ along $\mathcal{F}$ for every $i \in \mathbb{N}$ and
$\|u_j\|_2 \to \|x\|_2$ along $\mathcal{F}$, then $u_j \to x$ in norm along
$\mathcal{F}$.

## Proof

Write $P_N$ for truncation to the first $N$ coordinates. For each fixed $N$,
coordinatewise convergence implies $P_N u_j \to P_N x$ in norm along
$\mathcal{F}$. The identity
$$
\|u_j - P_N u_j\|_2^2 = \|u_j\|_2^2 - \sum_{i < N} |u_j(i)|^2
$$
and the assumption $\|u_j\|_2 \to \|x\|_2$ then give
$\|u_j - P_N u_j\|_2 \to \|x - P_N x\|_2$ along $\mathcal{F}$.

Given $\varepsilon > 0$, choose $N$ with $\|x - P_N x\|_2 < \varepsilon / 4$.
Since $\varepsilon / 4 < \varepsilon / 3$, eventually along $\mathcal{F}$ both
$\|u_j - P_N u_j\|_2 < \varepsilon / 3$ and
$\|P_N u_j - P_N x\|_2 < \varepsilon / 3$. By the triangle inequality,
$$
\|u_j - x\|_2 \le \|u_j - P_N u_j\|_2 + \|P_N u_j - P_N x\|_2 + \|P_N x - x\|_2
< \frac{\varepsilon}{3} + \frac{\varepsilon}{3} + \frac{\varepsilon}{4} < \varepsilon
$$
eventually along $\mathcal{F}$. Thus $u_j \to x$ in norm along $\mathcal{F}$.
$\blacksquare$
