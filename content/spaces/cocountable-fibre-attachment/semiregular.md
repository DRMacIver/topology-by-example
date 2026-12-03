---
value: false
status: lean
lean: TopologyByExample.CocountableFibre.not_semiregularSpace
lean_proof: TopologyByExample.CocountableFibre.not_semiregularSpace (ℝ ⊕ ℝ)
---
## Proof

Let $\lambda_0, \lambda_1 \in \Lambda$ be the constant functions with values $0$ and $1$, respectively. For both functions the only nonempty fibre is $B$, so $A_{\lambda_0} = A_{\lambda_1} = B$.

Let $V$ be any open neighbourhood of $p_{\lambda_0}$. Then $V$ contains $\{p_{\lambda_0}\} \cup (B \setminus C)$ for some countable $C \subseteq B$, so $V \cap B$ is cocountable in $B$. Every basic neighbourhood $\{p_{\lambda_1}\} \cup (B \setminus C')$ of $p_{\lambda_1}$ meets $V \cap B$ (because $B$ is uncountable and $C \cup C'$ is countable), so $p_{\lambda_1} \in \overline{V}$. Moreover, $\{p_{\lambda_1}\} \cup (V \cap B)$ is open (being the union of $\{p_{\lambda_1}\} \cup (B \setminus C)$ and the isolated singletons of $V \cap B$) and is contained in $\overline{V}$, so $p_{\lambda_1} \in \operatorname{int}(\overline{V})$.

Because $X$ is [T₁](t1.md), the set $X \setminus \{p_{\lambda_1}\}$ is an open neighbourhood of $p_{\lambda_0}$. If the regular open sets formed a base, there would be a regular open set $V$ with $p_{\lambda_0} \in V \subseteq X \setminus \{p_{\lambda_1}\}$. By the paragraph above, $p_{\lambda_1} \in \operatorname{int}(\overline{V}) = V$, a contradiction. $\blacksquare$
