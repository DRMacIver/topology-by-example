---
value: false
status: lean
lean: TopologyByExample.DispersionTailOnePointNat.not_pathPreconnectedSpace
---
Suppose for contradiction that there is a continuous path $\gamma : [0, 1] \to X$ with $\gamma(0) = \ell(\infty)$ and $\gamma(1) = p$. Set $A = \{t \in [0, 1] : \gamma(t) = \ell(\infty)\}$.

First, $\ell : R \to X$ is a closed embedding: it is injective, $\ell(R)$ is closed in $X$ (its complement $(R \times \mathbb{N}) \cup \{p\}$ is open), for every open $V \subseteq R$ its lift $L(V) = \{\ell(r) : r \in V\} \cup \{(r, n) : r \in V,\ n \in \mathbb{N}\}$ is open with $\ell^{-1}(L(V)) = V$, and for every open $W \subseteq X$ condition (1) ensures $\ell^{-1}(W)$ is open in $R$. Since $\{\infty\}$ is closed in the Hausdorff space $R$, $\{\ell(\infty)\}$ is closed in $X$, so $A = \gamma^{-1}(\{\ell(\infty)\})$ is closed in $[0, 1]$.

Second, $A$ is open in $[0, 1]$. Given $t \in A$, we have $\gamma(t) = \ell(\infty) \in X \setminus \{p\}$, which is open in $X$. By continuity of $\gamma$, there is $\varepsilon > 0$ such that the open ball $B = (t - \varepsilon, t + \varepsilon) \cap [0, 1]$ maps into $X \setminus \{p\}$. Because $B$ is an interval, $\gamma(B)$ is a connected subset of the totally disconnected set $X \setminus \{p\}$ (from the proof that $X$ [has a dispersion point](has-dispersion-point.md)), so $\gamma$ is constant on $B$ with value $\gamma(t) = \ell(\infty)$. Thus $B \subseteq A$.

Since $[0, 1]$ is connected and $A$ is clopen with $0 \in A$, we must have $A = [0, 1]$, contradicting $\gamma(1) = p \ne \ell(\infty)$. Therefore $X$ is not path connected. $\blacksquare$
