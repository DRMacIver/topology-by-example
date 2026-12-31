---
name: 'In a monotonically normal space, points can be approximated so that convergence of the approximations to another point forces convergence of the points'
kind: general
concerns:
  properties: [monotonically-normal]
status: lean
lean: TopologyByExample.BranchHedgehog.selection
---
## Statement

Let $X$ be [monotonically normal](../properties/monotonically-normal.md).
Fix $r\in X$ and any family of sets $A_i\subseteq X$ with
specified points $p_i\in\overline{A_i}\setminus\{r\}$.

One can choose $s_i\in A_i$ such that for every open
neighbourhood $V$ of $r$ some open neighbourhood $W$ of $r$
satisfies
$$
s_i\in W\quad\Longrightarrow\quad p_i\in V
$$
for all $i$.

## Proof

Let $\mu$ be a monotone normality operator. Since $X$ is T₁,
the set $U=X\setminus\{r\}$ is open. Choose
$s_i\in A_i\cap\mu(p_i,U)$ using the closure assumption.
For each $V$ take $W=\mu(r,V)$. If $s_i\in W$, the operator
neighbourhoods meet, forcing $p_i\in V$ or $r\in U$. The second
alternative is impossible. $\blacksquare$

In particular, if $s_{i_n}\to r$ for a sequence of indices $i_n$,
then $p_{i_n}\to r$.
