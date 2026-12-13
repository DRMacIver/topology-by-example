---
value: true
status: lean
lean: TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.countablyTightSpace
---
Let $A \subseteq X$ and $x \in \overline{A}$. If $x \in A$, the singleton $\{x\}$ suffices. Otherwise:

*Case 1: $x = \infty$ or $x = n \in \mathbb{N}$.* Since $\{\infty\} \cup \mathbb{N}$ (respectively $\mathbb{N}$) is open, $x$ lies in the closure of the countable subset $A \cap \mathbb{N}$.

*Case 2: $x = \ell_{0, c}$.* If $x \in \overline{A \cap \mathbb{N}}$, then $A \cap \mathbb{N}$ is a countable witness. Otherwise $F = \{k \in \mathbb{N} : k \notin A\}$ lies in the free ultrafilter $\mathcal{U}$. Fixing a countable decreasing neighbourhood base $(B_n)$ of $c$ in $C$, each open neighbourhood $\ell_0(\operatorname{int}(B_n)) \cup \ell_1(\operatorname{int}(B_n) \setminus \{c\}) \cup F$ of $x$ meets $A$ at some point $u_n \in A \setminus \mathbb{N}$, and $x \in \overline{\{u_n : n \in \mathbb{N}\}}$.

*Case 3: $x = \ell_{m, c}$ with $m \ge 1$.* Every such point has a countable neighbourhood base built from a countable decreasing neighbourhood base of $c$ in $C$, so picking one point of $A$ in each basic neighbourhood gives a countable subset with $x$ in its closure.

Hence $X$ has countable tightness. $\blacksquare$
