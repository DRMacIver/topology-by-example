---
value: true
status: lean
lean: instance
---
## Proof

Regularity at points of $X$ follows from regularity of the open subspace $X$ together with the fact that each point of $X$ has an open neighbourhood whose closure in $Y$ misses $\infty$ (being contained in a bounded norm interval). At $\infty$, if $Y \setminus \nu^{-1}(F)$ is an open neighbourhood with $F \subseteq [0, \infty)$ closed of finite Lebesgue measure, cover each compact piece $F \cap [k, k+1]$ by an open set $V_k \subseteq [k-1/2, k+3/2]$ of measure at most $\lambda(F \cap [k, k+1]) + 2^{-k-1}$. Because the family of sets $\overline{V_k}$ is locally finite in $\mathbb{R}$, their union $F' = \bigcup_k \overline{V_k}$ is closed, has finite Lebesgue measure, and contains $F$ in its interior. Thus $Y \setminus \nu^{-1}(F')$ is an open neighbourhood of $\infty$ whose closure in $Y$ lies inside $Y \setminus \nu^{-1}(F)$. $\blacksquare$
