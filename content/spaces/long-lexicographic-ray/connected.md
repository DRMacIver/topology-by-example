---
value: true
status: lean
lean: TopologyByExample.LongLexicographicRayProfile.preconnectedSpace
---
## Proof

We show that the lexicographic order on $L$ is dense and conditionally complete, from which connectedness of its order topology follows.

*Density.* Let $(\alpha, x) < (\beta, y)$ in $L$. If $\alpha = \beta$, then $x < y$ in the densely ordered cube $K$, so there is $z \in K$ with $x < z < y < M$; hence $z \in B$ and $(\alpha, x) < (\alpha, z) < (\beta, y)$. If $\alpha < \beta$, then $x < M$ in $K$, so there is $z \in K$ with $x < z < M$; hence $z \in B$ and $(\alpha, x) < (\alpha, z) < (\beta, y)$.

*Conditional completeness.* Let $S \subseteq L$ be nonempty and bounded above by $(\beta, y)$. The set $A = \{\alpha < \omega_1 : \exists x \in B,\; (\alpha, x) \in S\}$ is nonempty and bounded above by $\beta$ in $\omega_1$, so its least upper bound $\alpha = \sup A$ exists in $\omega_1$. If $\alpha \notin A$, then every element of $S$ has first coordinate strictly below $\alpha$, so $(\alpha, m)$ is the least upper bound of $S$. If $\alpha \in A$, let $T = \{x \in B : (\alpha, x) \in S\}$; in the complete linear order $K$, $s = \sup T$ exists. If $s < M$, then $(\alpha, s) \in L$ is the least upper bound of $S$; if $s = M$, then $(\alpha + 1, m)$ is the least upper bound of $S$. Because $L$ also has least element $(0, m)$, every nonempty subset bounded below has a greatest lower bound.

A nonempty densely ordered, conditionally complete linear order with the order topology is connected. $\blacksquare$
