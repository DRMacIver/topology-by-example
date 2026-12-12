---
value: true
status: lean
lean: TopologyByExample.BrianStack.lindelof
---
## Proof

Given an open cover, choose for each $x$ a member $V_x$ containing $x$ and a
Euclidean open neighbourhood $U_x$ of $x$ with $B(x,U_x) \subseteq V_x$.

Fix $n$. The Euclidean open set
$$
W=\bigcup_{x\in X_{n+1}} U_x
$$
contains $X_{n+1}$, so its closed complement is countable by the Bernstein
property. Since the Euclidean line has a countable base, countably many
of these $U_x$ already cover $W$. The corresponding $V_x$ cover $W\cap X_n$,
because $X_n$ is below $X_{n+1}$. Add one cover member for each point of
$X_n\setminus W$. This gives a countable subfamily covering $X_n$.

Taking the union over all $n$ gives a countable subcover. $\blacksquare$
