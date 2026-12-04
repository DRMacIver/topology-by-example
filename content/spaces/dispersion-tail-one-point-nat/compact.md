---
value: true
status: lean
lean: TopologyByExample.DispersionTailOnePointNat.compactSpace
---
Let $\{U_\lambda\}_{\lambda \in \Lambda}$ be an open cover of $X$. Choose $\lambda_0 \in \Lambda$ such that $p \in U_{\lambda_0}$. By condition (2) in the definition of open sets, $U_{\lambda_0}$ contains the entire tail $R \times \mathbb{N}$.

Since $\ell : R \to X$ is continuous, $\{\ell^{-1}(U_\lambda)\}_{\lambda \in \Lambda}$ is an open cover of the compact space $R$. Hence there is a finite subset $F \subseteq \Lambda$ such that $R = \bigcup_{\lambda \in F} \ell^{-1}(U_\lambda)$, meaning $\ell(R) \subseteq \bigcup_{\lambda \in F} U_\lambda$. Together with $U_{\lambda_0}$, the finite subfamily $\{U_\lambda : \lambda \in F \cup \{\lambda_0\}\}$ covers all of $X$. Thus $X$ is compact. $\blacksquare$
