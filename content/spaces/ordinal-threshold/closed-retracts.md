---
value: false
status: lean
lean: TopologyByExample.OrdinalThreshold.not_closedRetracts
---
We show that the complement $R$ of some $\{p_n\}$ is a retract and is not closed.

Some point $p_n$ is a limit of the points $x_\beta$. Otherwise each $A(\alpha_n,n)$ is empty for
some $\alpha_n<\omega_1$. Take $\beta$ and $b$ with $\alpha_n\le b<\beta$ for all $n$. Then
$x_\beta\in A(\alpha_n,n)$ for $n=e_\beta(b)$, a contradiction. Fix $n$ with $A(\alpha,n)\ne\varnothing$
for every $\alpha$.

Let $R$ be the complement of $\{p_n\}$, and let $r$ map $p_n$ to $p_{n+1}$ and fix all other points.
Then $r$ is a continuous map onto $R$. Continuity needs checking only at $p_n$. A neighbourhood of
$p_{n+1}$ contains $A(\alpha,n+1)$ for some $\alpha$, and $r$ maps the neighbourhood
$\{p_n\}\cup A(\alpha,n)$ of $p_n$ into it, since $A(\alpha,n)\subseteq A(\alpha,n+1)$.

Every neighbourhood of $p_n$ contains an isolated point, so $\{p_n\}$ is not open and $R$ is not
closed. $\blacksquare$
