---
value: false
status: lean
lean: TopologyByExample.Gustin.not_locallyConnected
---
## Proof

The set $Y$ of word points is open in $X$ and contains the empty word $e$. Let $V \subseteq Y$ be any open neighbourhood of $e$, and choose $k \in \mathbb{Z}_{>0}$ with $U_k(e) \subseteq V$. Fix a letter $a \ge k$; then the word $(a, a)$ belongs to $U_k(e) \subseteq V$.

Partition $V$ into the set $V_1$ of words in $V$ containing the letter $a$ and the set $V_0$ of words in $V$ not containing $a$. Both $V_1$ and $V_0$ are open in $V$: any extension of a word in $V_1$ still contains $a$, while any word $s \in V_0$ has basic neighbourhood $U_{a+1}(s)$ consisting entirely of words that omit $a$. Since $(a, a) \in V_1$ and $e \in V_0$, both sets are nonempty, so $V$ is not connected. Thus $e$ has no connected open neighbourhood contained in $Y$. $\blacksquare$
