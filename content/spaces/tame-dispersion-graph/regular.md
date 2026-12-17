---
value: true
status: lean
lean: instance
---
## Proof

Given disjoint closed subsets $A, B \subseteq X$, Urysohn's lemma provides a continuous separating function $f_0 \colon G_0 \to \mathbb{R}$, and inductive Tietze extension along the closed inclusions $G_n \hookrightarrow G_{n+1}$ produces compatible continuous functions $f_n \colon G_n \to \mathbb{R}$ vanishing on $A \cap G_n$ and equal to $1$ on $B \cap G_n$. Their common extension $f \colon X \to \mathbb{R}$ is continuous in the final topology and separates $A$ from $B$. Since $X$ is $T_1$ and normal, it is regular. $\blacksquare$
