---
value: true
status: lean
lean: TopologyByExample.LexicographicIntegerOmegaOne.instBaireSpace
---
## Proof

Let $\{U_n : n \in \mathbb{N}\}$ be a sequence of dense open sets and let $O$ be a nonempty open set. Since [the cylinders form a neighbourhood base](zero-dimensional.md), choose a cylinder $C_{\alpha_0}(x_0) \subseteq O$. Recursively, given $C_{\alpha_n}(x_n)$, the nonempty open set $C_{\alpha_n}(x_n)$ meets the dense open set $U_n$, so we may choose a cylinder $C_{\alpha_{n+1}}(x_{n+1}) \subseteq C_{\alpha_n}(x_n) \cap U_n$.

Define $z \in \mathbb{Z}^{\omega_1}$ by setting $z(\beta) = x_n(\beta)$ if $\beta < \alpha_n$ for some $n \in \mathbb{N}$, and $z(\beta) = 0$ otherwise. This is well defined: if $\beta < \alpha_m$ and $\beta < \alpha_n$ with $k = \max(m, n)$, then $x_k \in C_{\alpha_k}(x_k) \subseteq C_{\alpha_m}(x_m) \cap C_{\alpha_n}(x_n)$, so $x_m(\beta) = x_k(\beta) = x_n(\beta)$. By construction $z \in C_{\alpha_n}(x_n)$ for every $n \in \mathbb{N}$. Hence $z \in C_{\alpha_0}(x_0) \subseteq O$ and $z \in C_{\alpha_{n+1}}(x_{n+1}) \subseteq U_n$ for every $n$, so $O \cap \bigcap_{n \in \mathbb{N}} U_n$ is nonempty. Thus $\bigcap_{n \in \mathbb{N}} U_n$ is dense. $\blacksquare$
