---
name: Continuous functions at the ends of the corkscrew
status: lean
lean: TopologyByExample.SeparableCorkscrewSequences.apply_neg_eq_apply_pos
order: 10
---
## Statement

Every continuous function $f:Z\to\mathbb R$ satisfies $f(a)=f(b)$.

## Proof

The map $g:Y\to\mathbb R^{\mathbb Z}$ with $g(y)=(f([n,y]))_{n\in\mathbb Z}$ is continuous. Let $F\in\Phi$ be its restriction to $\mathbb N$. The elements of $A_F$ converge to $\alpha_F$ in $Y$. So $F$ converges to $g(\alpha_F)$ along $A_F\subseteq M_F$. By the choice of $A_F$ and $B_F$ there is a set $M\supseteq A_F\cup B_F$ along which $F$ converges. The limit is $g(\alpha_F)$, and also $g(\beta_F)$, since the elements of $B_F$ converge to $\beta_F$. Hence $g(\alpha_F)=g(\beta_F)$, that is, $f([n,\alpha_F])=f([n,\beta_F])$ for all $n$.

We show that $f([n,\alpha_F])$ does not depend on $n$. The levels $n$ and $n+1$ are glued along $H$ if $n$ is even, and then $[n,\alpha_F]=[n+1,\alpha_F]$. If $n$ is odd, they are glued along $K$, and
$$
f([n,\alpha_F])=f([n,\beta_F])=f([n+1,\beta_F])=f([n+1,\alpha_F]).
$$
The points $[n,\alpha_F]$ converge to $a$ as $n\to\infty$ and to $b$ as $n\to-\infty$. So $f(a)=f(b)$. $\blacksquare$
