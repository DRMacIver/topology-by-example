---
value: true
status: lean
lean: TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.frechetUrysohnSpace
---
Let $A \subseteq X$ and $x \in \overline{A}$. If $x \in A$, the constant sequence at $x$ converges to $x$. Otherwise, we consider two cases.

*Case 1: $x = p$.* If $\{c \in C : \ell_{0, c} \in A\}$ were finite, deleting its image from the open star of $p$ would yield an open neighbourhood of $p$ disjoint from $A$. Hence this set is infinite, and enumerating a sequence of distinct points $\ell_{0, c_n} \in A$ gives a sequence converging to $p$, since every open neighbourhood of $p$ omits only finitely many points of layer $0$.

*Case 2: $x = \ell_{m, c}$.* Fix a countable decreasing neighbourhood base $(B_n)$ of $c$ in $C$. If $m = 2k$ is even, the open sets $\ell_{2k}(\operatorname{int}(B_n))$ form a countable neighbourhood base at $x$. If $m = 2k + 1$ is odd, the open sets $\ell_{2k+1}(\operatorname{int}(B_n)) \cup \ell_{2k}(\operatorname{int}(B_n) \setminus \{c\}) \cup \ell_{2k+2}(\operatorname{int}(B_n) \setminus \{c\})$ form a countable neighbourhood base at $x$. In either subcase, picking one point of $A$ in each basic neighbourhood yields a sequence in $A$ converging to $x$.

Thus $X$ is Fréchet–Urysohn. $\blacksquare$
