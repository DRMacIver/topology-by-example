---
value: false
status: lean
lean: TopologyByExample.CocountableFibre.real_not_extremallyDisconnected
---
## Proof

Let $S \subseteq B$ be the first $\mathbb{R}$-summand of $B = \mathbb{R} \sqcup \mathbb{R}$. Then $S$ is open in $X$, and both $S$ and $B \setminus S$ are uncountable. Because every point of $B \setminus S$ is isolated, $\overline{S} \cap B = S$.

Let $\lambda_0 \in \Lambda$ be the constant function with value $0$. Its only nonempty fibre is $B$, so $g(\lambda_0) = 0$ and $A_{\lambda_0} = B$. Every basic neighbourhood $\{p_{\lambda_0}\} \cup (B \setminus C)$ ($C$ countable) of $p_{\lambda_0}$ meets the uncountable set $S$, so $p_{\lambda_0} \in \overline{S}$.

If $\overline{S}$ were open, it would contain $\{p_{\lambda_0}\} \cup (B \setminus C)$ for some countable $C \subseteq B$. Then $B \setminus C \subseteq \overline{S} \cap B = S$, so $B \setminus S \subseteq C$ would be countable, a contradiction. Hence $X$ is not extremally disconnected. $\blacksquare$
