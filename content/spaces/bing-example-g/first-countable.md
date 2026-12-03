---
value: false
status: lean
lean: TopologyByExample.BingExampleG.not_firstCountableTopology
---
Suppose for contradiction that $x_0 \in M$ has a countable neighbourhood base $\{U_n : n \in \mathbb{N}\}$. For each $n \in \mathbb{N}$, choose a finite set $F_n \subseteq P$ with $C(x_0, F_n) \subseteq U_n$. The union $\mathcal{F} = \bigcup_{n \in \mathbb{N}} F_n$ is countable, whereas $\{A \in P : 0 \in A\}$ is uncountable; choose $B \in P \setminus \mathcal{F}$ with $0 \in B$.

Then $C^+(B)$ is an open neighbourhood of $x_0$, since $x_0(B) = 1$. However, for each $n \in \mathbb{N}$, define $y_n \in X$ by $y_n(A) = x_0(A)$ for $A \in F_n$ and $y_n(A) = 0$ for $A \notin F_n$. Then $y_n \in C(x_0, F_n) \subseteq U_n$, while $B \notin F_n$ gives $y_n(B) = 0$, so $y_n \notin C^+(B)$. Thus no $U_n$ is contained in $C^+(B)$, contradicting that $\{U_n : n \in \mathbb{N}\}$ is a neighbourhood base at $x_0$. Hence $X$ is not first countable. $\blacksquare$
