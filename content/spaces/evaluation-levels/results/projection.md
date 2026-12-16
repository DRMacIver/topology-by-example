---
name: Projection through a limit level
order: 1
status: lean
lean: TopologyByExample.EvaluationLevels.project_cont
---
## Statement

In the [space of evaluation levels](../index.md) the map
$q_\lambda:[0,\lambda]\times Y\to Y$ given by
$$
q_\lambda(\alpha,y)=
\begin{cases}
y &\alpha=\lambda,\\
e_{i_\lambda(\alpha)} &\alpha<\lambda
\end{cases}
$$
is continuous for every nonzero limit ordinal $\lambda<\omega_1$.

## Proof

Given an open $W\subseteq Y$, adjoin all levels above $\lambda$
to $q_\lambda^{-1}(W)$. Its level traces are open. At $\lambda$
the second openness condition holds with $W$ itself. At an earlier
limit $\mu$, the index $i_\lambda$ is constant on some interval
$(\beta,\mu]$. Indeed if $i_\lambda(\mu)=n+1$ take
$\beta=L_\lambda(n)$, and for index zero take $\beta=0$.
This verifies the condition there. At a later limit take
$\lambda$ as the lower bound. Thus the enlarged set is open. $\blacksquare$
