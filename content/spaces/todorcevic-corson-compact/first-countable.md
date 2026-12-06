---
value: false
status: lean
lean: TopologyByExample.TodorcevicCorsonCompact.not_firstCountableTopology
---
Consider the principal chain $p_\emptyset \in X$ of the empty node $\emptyset \in T$, which takes value $1$ at $\emptyset$ and $0$ at every other node. Suppose $p_\emptyset$ had a countable neighbourhood base $\{W_k : k \in \mathbb{N}\}$. Each $W_k$ contains a basic cylinder around $p_\emptyset$ fixing a finite set $S_k \subseteq T$ of coordinates. The union $S = \bigcup_{k=0}^\infty S_k$ is countable, so we may choose $r \in \mathbb{R}$ such that the singleton node $s_r = \{(0, r)\}$ does not belong to $S$. Then the open neighbourhood $V = \{f \in X : f(s_r) = 0\}$ of $p_\emptyset$ fails to contain any $W_k$, because the principal chain of $s_r$ agrees with $p_\emptyset$ on $S_k$ yet lies outside $V$. Hence $X$ is not first countable. $\blacksquare$
