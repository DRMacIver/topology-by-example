---
value: true
status: lean
lean: TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.firstCountableTopology
---
Write $X$ for the subspace of $[0,\omega_1 \cdot \omega]$. The point $0$ is
isolated. For each $\alpha \in X$ with $\alpha>0$, choose a countable set
$B \subseteq [0,\alpha)$ cofinal in $\alpha$, meaning that for every
$\gamma<\alpha$ some $\beta \in B$ satisfies $\gamma \le \beta$.
Such a set exists by the cofinality condition.

The sets $X \cap (\beta,\alpha]$ for $\beta \in B$ are open neighbourhoods of
$\alpha$, since $[0,\alpha]$ is open in the ordinal interval. Every neighbourhood
of $\alpha$ contains $X \cap (\gamma,\alpha]$ for some $\gamma<\alpha$, hence
contains one of these countably many neighbourhoods. $\blacksquare$
