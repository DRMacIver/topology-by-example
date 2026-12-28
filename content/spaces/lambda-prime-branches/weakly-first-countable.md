---
value: false
status: lean
lean: TopologyByExample.LambdaBranches.not_weak
---
## Proof

The [path](index.md) $P_b$ is closed exactly when $b\in H$.
Indeed, if $b\notin H$, every basic open set contains all but
finitely many points of $P_b$, because distinct paths intersect
only finitely. Thus $P_b$ is a proper dense subset.

Suppose $V_n(s)$ were a countable weak base at the words $s\in X$.
Then $b\in H$ if and only if there is a function $f\colon X\to\mathbb N$
such that
$$
s\notin P_b\implies V_{f(s)}(s)\cap P_b=\varnothing
\quad\text{for every }s\in X.
$$
This is the weak base test for openness of $X\setminus P_b$.

The set of such pairs $(b,f)$ is closed in
$2^{\mathbb N}\times\mathbb N^X$. Indeed, failure is witnessed by
words $s\notin P_b$ and $t\in V_{f(s)}(s)\cap P_b$.
It persists when we fix $f(s)$ and the initial letters of $b$ up
to the longer of the two word lengths.

Since $X$ is [countable](countable.md), the parameter product and
its closed subspace are Polish. Projection would make $H$ a
[continuous image of a Polish space](../../theorems/lambda-prime-polish-image-countable.md),
impossible for an uncountable $\lambda'$-set. $\blacksquare$
