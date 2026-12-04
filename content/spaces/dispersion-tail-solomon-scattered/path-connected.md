---
value: false
status: lean
lean: TopologyByExample.DispersionTailSolomonScattered.not_pathPreconnectedSpace
---
Pick any $r_0 \in R$, and suppose for contradiction that there is a continuous path $\gamma : [0, 1] \to X$ with $\gamma(0) = \ell(r_0)$ and $\gamma(1) = p$. Set $A = \{t \in [0, 1] : \gamma(t) = \ell(r_0)\}$.

The map $\ell : R \to X$ is a closed embedding: it is injective, $\ell(R)$ is closed in $X$ (its complement $(R \times \mathbb{N}) \cup \{p\}$ is open), for every open $V \subseteq R$ its lift $L(V) = \{\ell(r) : r \in V\} \cup \{(r, n) : r \in V,\ n \in \mathbb{N}\}$ is open with $\ell^{-1}(L(V)) = V$, and for every open $W \subseteq X$ condition (1) ensures $\ell^{-1}(W)$ is open in $R$. Since $R$ is [totally separated](../solomon-scattered/totally-separated.md) (hence T₁), $\{r_0\}$ is closed in $R$, so $\{\ell(r_0)\}$ is closed in $X$ and $A = \gamma^{-1}(\{\ell(r_0)\})$ is closed in $[0, 1]$.

Moreover, $A$ is open in $[0, 1]$. Given $t \in A$, we have $\gamma(t) = \ell(r_0) \in X \setminus \{p\}$, which is open in $X$. By continuity of $\gamma$, there is $\varepsilon > 0$ such that the open ball $B = (t - \varepsilon, t + \varepsilon) \cap [0, 1]$ maps into $X \setminus \{p\}$. Because $B$ is an interval, $\gamma(B)$ is a connected subset of the totally disconnected set $X \setminus \{p\}$ (from the proof that $X$ [has a dispersion point](has-dispersion-point.md)), so $\gamma$ is constant on $B$ with value $\ell(r_0)$. Thus $B \subseteq A$.

Since $[0, 1]$ is connected and $A$ is clopen with $0 \in A$, we obtain $A = [0, 1]$, contradicting $\gamma(1) = p \ne \ell(r_0)$. Therefore $X$ is not path connected. $\blacksquare$
