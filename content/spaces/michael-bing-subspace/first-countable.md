---
value: false
status: lean
lean: TopologyByExample.BingExampleG.michael_not_firstCountableTopology
---
## Proof

Fix a principal point $x_r \in M$, and suppose $\{B_n : n \in \mathbb{N}\}$ were a countable neighbourhood base at $x_r$ in $Y$. For each $n \in \mathbb{N}$, choose a finite set $F_n \subseteq P$ such that $C(x_r, F_n) \cap Y \subseteq B_n$.

The union $\bigcup_{n \in \mathbb{N}} F_n$ is countable, whereas $\{A \in P : r \in A\}$ has cardinality $2^{\mathfrak{c}}$, so there is some $A \in P \setminus \bigcup_{n \in \mathbb{N}} F_n$ with $r \in A$. Then $C^+(A) \cap Y$ is an open neighbourhood of $x_r$ in $Y$. For each $n \in \mathbb{N}$, let $y_n \in X_{\mathrm{fin}}$ agree with $x_r$ on $F_n$ and take value $0$ outside $F_n$. Then $y_n \in C(x_r, F_n) \cap Y \subseteq B_n$, yet $y_n(A) = 0$ because $A \notin F_n$, so $y_n \notin C^+(A)$. Thus no $B_n$ is contained in $C^+(A) \cap Y$, a contradiction. $\blacksquare$
