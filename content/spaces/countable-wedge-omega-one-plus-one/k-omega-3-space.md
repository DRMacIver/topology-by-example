---
value: true
status: lean
lean: TopologyByExample.CountableWedgeOmegaOne.kOmegaThree
---
For each $N \in \mathbb{N}$, let $K_N = \{p\} \cup \bigcup_{n < N} [0, \omega_1]_n$. The sets $K_N$ increase with $N$ and cover $X$. Each copy $[0, \omega_1]_n$ is compact: any open cover contains a member $W$ with $p \in W$, hence $U_\alpha \subseteq W$ for some $\alpha < \omega_1$, and the remaining set $[0, \alpha]_n$ is compact. Thus each $K_N$ is a finite union of compact sets, hence compact. It is also Hausdorff, because the whole space is Hausdorff: distinct points of the same copy are separated in $\omega_1$, distinct copies are disjoint open sets, and $(n, \alpha)$ is separated from $p$ by $[0, \alpha]_n$ and $U_\alpha$.

Suppose $A \subseteq X$ has closed trace on every $K_N$. We show that $A^c$ is open. For each $n$, the trace of $A$ on $[0, \omega_1)_n$ is the preimage of $A \cap K_{n+1}$ under the continuous inclusion of $\omega_1$ into $K_{n+1}$, so its complement is open in $\omega_1$. If $p \in A^c$, then for each $n$ the point $p$ lies in the relatively open set $K_{n+1} \setminus A$ of $K_{n+1}$, so some open neighbourhood $W_n$ of $p$ misses $A \cap K_{n+1}$. Choosing $\alpha_n < \omega_1$ with $U_{\alpha_n} \subseteq W_n$, no point $(n, \beta)$ with $\beta > \alpha_n$ belongs to $A$. Taking a countable upper bound $\alpha$ of $\{\alpha_n : n \in \mathbb{N}\}$ gives $U_\alpha \subseteq A^c$. Hence $A$ is closed. $\blacksquare$
