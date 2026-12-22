---
value: true
status: lean
lean: TopologyByExample.ErdosSplit.DispersionMeagre.hasDispersionPoint
---
## Proof

The subspace $Y \setminus \{\infty\} = X$ is totally disconnected. To see that $Y$ is connected, suppose $A \subseteq Y$ is clopen with $\infty \in A$ and $C = Y \setminus A$ nonempty. Then $C \subseteq X$ is a nonempty clopen subset of $X$ contained in $\nu^{-1}(F)$ for some closed set $F \subseteq \mathbb{R}$ of finite Lebesgue measure. By factoring $C$ through $E$ outside a countable subset of $\mathbb{Q}^{\mathbb{N}}$ and picking $R > \nu(y)$ outside $F$ (which exists because $(r, \infty)$ has infinite Lebesgue measure), intersecting with $\{\nu < R\}$ yields a nonempty bounded clopen subset of a slice of $E$ avoiding a countable set, contradicting the absence of nonempty bounded clopen subsets of complete Erdős space. Hence $Y$ is connected and $\infty$ is a dispersion point. $\blacksquare$
