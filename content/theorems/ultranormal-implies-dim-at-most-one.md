---
name: Ultranormal spaces have covering dimension at most one
kind: implication
hypotheses: [ultranormal]
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.Characterisations.dimAtMostOneSpace_of_ultranormal
---
## Statement

Every [ultranormal](../properties/ultranormal.md) space has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

In fact every ultranormal space $X$ has covering dimension $\dim X \le 0$. Proceed by induction on the size $m$ of a finite open cover $\{U_0, \dots, U_{m-1}\}$ of $X$. For $m \le 1$ there is nothing to refine. Given a finite open cover $\{U_0, \dots, U_{m+1}\}$, the closed sets $A = \bigl(\bigcup_{i=1}^{m+1} U_i\bigr)^c$ and $U_0^c$ are disjoint, so ultranormality gives a clopen set $C$ with $A \subseteq C \subseteq U_0$. The $m+1$ open sets $U_i \cup C$ ($1 \le i \le m+1$) cover $X$, so by the induction hypothesis they have a pairwise disjoint open refinement $\{V_1', \dots, V_{m+1}'\}$. Setting $V_0 = C$ and $V_i = V_i' \setminus C$ for $1 \le i \le m+1$ yields a pairwise disjoint open refinement of $\{U_0, \dots, U_{m+1}\}$. Hence $\dim X \le 0 \le 1$. $\blacksquare$
