---
value: true
status: lean
lean: TopologyByExample.ErdosSplit.Erdos.containsBetaNat
---
## Proof

Let $e_n \in E$ be the sequence with $2^{-n}$ in coordinate $n$ and $0$ elsewhere. Then $e_n \to 0$ in $E$ with $f(e_n) \ne f(0)$ for all $n$. Passing to a subsequence separated by pairwise disjoint basic clopen sets $(U_k)$ in $\mathbb{Q}^{\mathbb{N}}$ missing $f(0)$, lift each term to a point $x_k \in X$ over $e_{n_k}$ avoiding the split centres. For every subset $M \subseteq \mathbb{N}$, the recipe $(f(0), (U_k), M)$ occurs at some coordinate $(\alpha, t)$ and separates $\{x_k : k \in M\}$ from $\{x_k : k \notin M\}$ by a clopen set in $X$. Because $\pi^{-1}(\{e_{n_k} : k \in \mathbb{N}\} \cup \{0\})$ is compact Hausdorff, the closure of $\{x_k : k \in \mathbb{N}\}$ in $X$ is a copy of $\beta\mathbb{N}$. $\blacksquare$
