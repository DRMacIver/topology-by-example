---
value: false
status: lean
lean: TopologyByExample.SatW2PsiTwoLimit.not_weakHausdorffSpace
---
## Proof

Let $\mathbb{N}^*$ be the one-point compactification of the discrete space $\mathbb{N}$, which is compact and Hausdorff. Define $f \colon \mathbb{N}^* \to \Psi_2$ by $f(n) = d_{n, n}$ for $n \in \mathbb{N}$ and $f(\infty) = c$. The map $f$ is continuous: each $n \in \mathbb{N}$ is isolated in $\mathbb{N}^*$, and for any open neighbourhood $U$ of $c$ there is $N \in \mathbb{N}$ with $U_N \subseteq U$, so the open neighbourhood $\mathbb{N}^* \setminus \{0, \dots, N - 1\}$ of $\infty$ maps into $U_N \subseteq U$.

However, the image $f(\mathbb{N}^*) = \{c\} \cup \{d_{n, n} : n \in \mathbb{N}\}$ is not closed: every basic neighbourhood $V_N$ of $r$ contains $d_{N, N} \in f(\mathbb{N}^*)$, so $r \in \overline{f(\mathbb{N}^*)} \setminus f(\mathbb{N}^*)$. Thus $\Psi_2$ is not weak Hausdorff. $\blacksquare$
