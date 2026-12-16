---
value: false
status: lean
lean: TopologyByExample.HilbertCountableComplement.not_sigmaCompactSpace
---
We first show that every compact subset $K$ has nowhere dense norm closure in $\ell^2$.

*Claim 1: $K$ is totally bounded in the norm metric.* Suppose not; then there exist $\varepsilon > 0$ and a sequence $(x_n)_{n \in \mathbb{N}}$ in $K$ with $\|x_m - x_n\| \ge \varepsilon$ for all $m \ne n$. Set $R = \{x_n : n \in \mathbb{N}\}$. Every subset of $R$ is uniformly separated, hence norm-closed, and countable. Therefore $U_0 = \ell^2 \setminus R$ and $U_{n+1} = \ell^2 \setminus (R \setminus \{x_n\})$ ($n \in \mathbb{N}$) are open and cover $\ell^2$. Since $x_m$ belongs only to $U_{m+1}$, no finite subfamily covers $K$, contradicting compactness.

*Claim 2: $\operatorname{int}(\overline{K}) = \emptyset$ in the norm topology.* Suppose the norm closure $\overline{K}$ contains an open norm ball $B(z, r)$ with $r > 0$. Let $(e_n)_{n \in \mathbb{N}}$ be the standard orthonormal basis of $\ell^2$. Each point $z + (r/2) e_n$ lies in $B(z, r) \subseteq \overline{K}$, so we may choose $s_n \in K$ with $\|s_n - (z + (r/2) e_n)\| < r/8$. For $m \ne n$, $\|e_m - e_n\| \ge 1$, so $\|s_m - s_n\| \ge r/2 - r/4 = r/4$. Thus no finite family of balls of radius $r/8$ can cover $K$, contradicting Claim 1.

Now suppose $\ell^2 = \bigcup_{n \in \mathbb{N}} K_n$ with each $K_n$ compact. Then the complements $(\overline{K_n})^c$ are norm-open and norm-dense in the complete metric space $\ell^2$. By the Baire category theorem, their intersection is dense and hence nonempty, contradicting $\ell^2 = \bigcup_{n \in \mathbb{N}} \overline{K_n}$. $\blacksquare$
