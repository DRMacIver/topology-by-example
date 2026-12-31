---
value: true
status: lean
lean: TopologyByExample.SigmaLexHilbertCube.frechetUrysohnSpace
---
Let $A \subseteq X$ and $x \in \overline{A}$. For any countable set $S \subseteq \mathbb{R}$, the restriction map $\rho_S : X \to K^S$ is continuous, so $\rho_S(x) \in \overline{\rho_S(A)}$. Because $S$ is countable and $K$ is [first countable](../lexicographic-hilbert-cube/first-countable.md), $K^S$ is first countable, so there exists a sequence $(b_k)_{k \in \mathbb{N}}$ in $A$ with $\rho_S(b_k) \to \rho_S(x)$.

Build an increasing sequence of countable subsets $S_0 \subseteq S_1 \subseteq \cdots$ of $\mathbb{R}$ recursively: set $S_0 = \operatorname{supp}(x)$, and given $S_n$, choose a sequence $(b_{n, k})_{k \in \mathbb{N}}$ in $A$ with $\rho_{S_n}(b_{n, k}) \to \rho_{S_n}(x)$, and put $S_{n + 1} = S_n \cup \bigcup_{k \in \mathbb{N}} \operatorname{supp}(b_{n, k})$. Set $S = \bigcup_{n \in \mathbb{N}} S_n$ and $B = \{b_{n, k} : n, k \in \mathbb{N}\} \subseteq A$. Then $S$ is countable and contains the support of $x$ and of every point of $B$.

We check that $\rho_S(x) \in \overline{\rho_S(B)}$ in $K^S$: any basic open neighbourhood of $\rho_S(x)$ in $K^S$ restricts only a finite subset $F \subseteq S$, which lies in $S_N$ for some $N \in \mathbb{N}$, so $\rho_S(b_{N, k})$ enters that neighbourhood for sufficiently large $k$. Because $K^S$ is first countable, there is a sequence $(a_m)_{m \in \mathbb{N}}$ in $B \subseteq A$ with $\rho_S(a_m) \to \rho_S(x)$ in $K^S$. Padding by $0_K$ outside $S$ is a continuous map $K^S \to X$ whose composite with $\rho_S$ fixes $x$ and every $a_m$ (as their supports lie in $S$), so $a_m \to x$ in $X$. $\blacksquare$
