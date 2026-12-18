---
value: false
status: lean
lean: TopologyByExample.SlalomChain.not_separable
---
For any $p\in K$ let $B_p(n)=\{i:p(n,i)=1\}$. This has size at most $n$,
since $n+1$ positive membership bits in that row would give a neighbourhood
missing every $p_B$. Similarly, $p(\alpha)=1$ implies $A_\alpha\subseteq B_p$.

Given countably many $p$, for each choose $\beta_p$ with
$A_{\beta_p}\not\subseteq^* B_p$. Choose $\alpha$ above all these
$\beta_p$, using the [uncountable cofinality of the chain](index.md).
Then $A_\alpha\not\subseteq B_p$ for each chosen point. The open set
defined by the positive $\alpha$-test contains $p_{A_\alpha}$ and misses
every chosen point. $\blacksquare$
