---
value: false
status: lean
lean: TopologyByExample.DispersionTailNat.not_paracompactSpace
---
## Proof

Let $U_0 = \{p\} \cup (\mathbb{N} \times \mathbb{N})$, and for each $n \in \mathbb{N}$ let $U_n = \{\ell(n)\} \cup \{(n, k) : k \in \mathbb{N}\}$. Each of these sets is open in $X$, and $\mathcal{U} = \{U_0\} \cup \{U_n : n \in \mathbb{N}\}$ covers $X$.

Suppose for contradiction that $\mathcal{V}$ is a locally finite open refinement of $\mathcal{U}$ covering $X$. Choose an open neighbourhood $O$ of $p$ meeting only finitely many members of $\mathcal{V}$. For each $n \in \mathbb{N}$, pick $V_n \in \mathcal{V}$ with $\ell(n) \in V_n$. Because $U_n$ is the unique member of $\mathcal{U}$ containing $\ell(n)$, we have $V_n \subseteq U_n$, so the sets $V_n$ ($n \in \mathbb{N}$) are pairwise distinct. Moreover, since $V_n$ is open and contains $\ell(n)$, it contains $(n, m)$ for some $m \in \mathbb{N}$. Because $O$ is an open neighbourhood of $p$, it contains every $(n, m)$, so $O$ meets every $V_n$, contradicting local finiteness of $\mathcal{V}$ at $p$. Hence $X$ is not paracompact. $\blacksquare$
