---
value: true
status: lean
lean: TopologyByExample.TychonoffCorkscrew.pseudocompactSpace
---
Let $f : X \to \mathbb{R}$ be a continuous function. By continuity of $f \circ q$ at $a^-$ and $a^+$, the open preimages $(f \circ q)^{-1}((f(a^-) - 1, f(a^-) + 1))$ and $(f \circ q)^{-1}((f(a^+) - 1, f(a^+) + 1))$ contain $\bigcup_{n \le N_-} P_n$ and $\bigcup_{n \ge N_+} P_n$ for some integers $N_- \le N_+$. Thus $f$ is bounded on $q\bigl(\{a^-\} \cup \bigcup_{n \le N_-} P_n\bigr)$ and on $q\bigl(\{a^+\} \cup \bigcup_{n \ge N_+} P_n\bigr)$.

Only finitely many plank quadrants $q_n(P)$ ($N_- < n < N_+$) remain. For each such $n$, the composition $f \circ q_n : P \to \mathbb{R}$ is continuous on the [pseudocompact deleted Tychonoff plank](../deleted-tychonoff-plank/pseudocompact.md), hence bounded. Therefore $f$ is bounded on $X$, so $X$ is pseudocompact. $\blacksquare$
