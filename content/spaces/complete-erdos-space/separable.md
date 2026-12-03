---
value: true
status: lean
lean: instance
---
## Proof

For each $n \in \mathbb{N}$, the set $D_n = \{x \in E_c : x_i = 0 \text{ for all } i \ge n\}$ of points supported in $\{0, \dots, n - 1\}$ is countable because $A$ is countable, so $D = \bigcup_{n \in \mathbb{N}} D_n$ is countable. For any $x \in E_c$, the truncations $x^{(n)} = (x_0, \dots, x_{n-1}, 0, 0, \dots)$ lie in $D_n$ and satisfy $\lVert x - x^{(n)} \rVert_2^2 = \sum_{i=n}^\infty x_i^2 \to 0$ as $n \to \infty$ because $x \in \ell^2(\mathbb{N}, \mathbb{R})$. Hence $D$ is a countable dense subset of $E_c$. $\blacksquare$
