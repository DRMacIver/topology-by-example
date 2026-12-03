---
value: true
status: lean
lean: instance
---
## Proof

Let $\gamma : I \to X$ be a continuous path. The composite $h \circ \gamma : I \to S$ is a continuous path in $S \subseteq L_0$. Since the Suslin line $L_0$ is [totally path disconnected](../suslin-line/totally-path-disconnected.md), every path in $S$ is constant, so there is $s_0 \in S$ with $h(\gamma(t)) = s_0$ for all $t \in I$.

*Case $s_0 = a$.* Because $h^{-1}(\{a\}) = \{v\}$, we have $\gamma(t) = v$ for all $t \in I$.

*Case $s_0 > a$.* Then $\gamma$ takes values in the open cylinder $X \setminus \{v\}$, which is homeomorphic via $q$ to $C \times (a, b]$. Composing $q^{-1} \circ \gamma$ with the first projection yields a continuous path in the Cantor set $C$. Since $C$ is totally disconnected, every path in $C$ is constant, so the first coordinate of $q^{-1}(\gamma(t))$ is constant as well as its second coordinate $s_0$. Hence $\gamma$ is constant. $\blacksquare$
