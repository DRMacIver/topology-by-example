---
name: Binary projections force an identity axis
kind: general
concerns:
  properties: [t1]
status: lean
lean: TopologyByExample.exists_identity_axis
---
## Statement

Let $X$ be a nontrivial $T_1$ space. Suppose that every continuous binary
operation $m$ on $X$ with $m(x,x)=x$ is a projection. Let $I$ be a set
and $F:X^I\to X$ a continuous map taking every constant vector to its
common value. For each $p\in X$ there is an $i\in I$ such that
$F(t)=t_i$ whenever $t_j=p$ for $j\ne i$.

## Proof

Take $q\ne p$. As $A$ runs through the finite subsets of $I$, directed
by inclusion, the vectors equal to $q$ on $A$ and $p$ elsewhere converge
to the constant vector $q$. Since $X\setminus\{p\}$ is open, some such
vector has image different from $p$. Keeping this $A$, replace $q,p$ by
variables $x,y$. The resulting binary operation is continuous and
idempotent and cannot be the second projection. Thus with $x$ on $A$
and $p$ elsewhere the output is $x$ for every $x$.

Take $A$ of least size with this last property. It is nonempty. Pick
$i\in A$ and use the three values $x,y,p$ on $\{i\}, A\setminus\{i\}$
and $I\setminus A$, respectively. As a function of $x,y$ the output
is again continuous and idempotent. The second projection would allow
us to delete $i$ by setting $x=p$. Hence it is the first projection,
and setting $y=p$ gives the required axis. $\blacksquare$
