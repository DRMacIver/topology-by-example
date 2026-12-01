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

Let $u_j$ and $x$ belong to $\ell^2(\mathbb N,\mathbb R)$, and let $\mathcal F$ be a filter on the index set. If $u_j(i)\to x_i$ along $\mathcal F$ for every $i$ and $\|u_j\|_2\to\|x\|_2$, then $u_j\to x$ in norm along $\mathcal F$.

## Proof

Write $P_N$ for truncation to the first $N$ coordinates. Coordinate convergence implies $P_Nu_j\to P_Nx$ in norm for each fixed $N$. The identity
$$\|u_j-P_Nu_j\|_2^2=\|u_j\|_2^2-\sum_{i<N}|u_j(i)|^2$$
then gives convergence of the tail norms to $\|x-P_Nx\|_2$.

Given $\varepsilon>0$, choose $N$ with $\|x-P_Nx\|_2<\varepsilon/4$. Eventually the tail norm of $u_j$ and the norm of $P_Nu_j-P_Nx$ are each less than $\varepsilon/3$. The triangle inequality, using these two terms and the tail of $x$, gives $\|u_j-x\|_2<\varepsilon$. $\blacksquare$
