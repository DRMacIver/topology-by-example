---
value: true
status: lean
lean: TopologyByExample.SigmaLexHilbertCube.seqCompactSpace
---
Let $(x_n)_{n \in \mathbb{N}}$ be a sequence in $X$. The union $S = \bigcup_{n \in \mathbb{N}} \operatorname{supp}(x_n)$ is a countable subset of $\mathbb{R}$. Because $K$ is [completely linearly orderable](../lexicographic-hilbert-cube/complete-linearly-orderable.md) (hence [compact](../../theorems/complete-linearly-orderable-implies-compact.md)) and [first countable](../lexicographic-hilbert-cube/first-countable.md), the countable product $K^S$ is [compact](../../theorems/tychonoff.md) and first countable, hence sequentially compact. Write $\rho_S:X\to K^S$ for restriction. The restricted sequence $(\rho_S(x_n))_{n \in \mathbb{N}}$ in $K^S$ has a subsequence $(\rho_S(x_{\varphi(n)}))$ converging to some $a \in K^S$. Extending $a$ by $0_K$ outside $S$ gives a continuous padding map $K^S \to X$ sending $\rho_S(x_{\varphi(n)})$ back to $x_{\varphi(n)}$ (since $\operatorname{supp}(x_{\varphi(n)}) \subseteq S$), so $(x_{\varphi(n)})$ converges in $X$ to the padded limit. $\blacksquare$
