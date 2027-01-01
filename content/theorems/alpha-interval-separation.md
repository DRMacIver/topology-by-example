---
name: 'Common intervals for strict exceedances give $\lambda^\prime$ separation in Baire space'
kind: general
concerns:
  spaces: [baire-space]
status: lean
lean: TopologyByExample.Alpha.ExceedancePartitions.separate
---
## Statement

Let $X$ be a family of strictly increasing functions in
[Baire space](../spaces/baire-space/index.md) $\mathbb N^{\mathbb N}$
satisfying the [countability and interval requirements](alpha-interval-partitions.md).
For every countable $C\subseteq\mathbb N^{\mathbb N}$ there is a
[$G_\delta$](../glossary/g-delta-and-f-sigma-sets.md)
set $G$ in Baire space such that
$$
 C\subseteq G,\qquad X\cap G\subseteq C.
$$
This is the *$\lambda^\prime$ property in Baire space*. Each
such $C$ is a relative $G_\delta$ in $X\cup C$.

## Proof

Take a [common eventual bound](bounding-dominating-splitting-numbers.md)
$g$ for $C$ and set $f(k)=k+\max_{j\le k}g(j)$. The function
$f$ is strictly increasing and still bounds $C$ eventually.
Choose the sequence $a$ of endpoints supplied for $f$.

*Separating off the functions that exceed the bound.* Put
$$
 W_n=\{y\in\mathbb N^{\mathbb N}\mid
       y(k)>f(k)\text{ for some }k\in[a(n),a(n+1))\}.
$$
Each $W_n$ is clopen, since it is a finite union of inverse
images of clopen sets under coordinate projections. Thus
$$
 D=\mathbb N^{\mathbb N}\setminus\bigcup_m\bigcap_{n\ge m}W_n
$$
is a $G_\delta$. Every $y\le^*f$ misses all sufficiently late
$W_n$ since $a(n)\ge n$, so $C\subseteq D$. By the interval
requirement every $x\in X$ with $x\not\le^*f$ belongs to
all sufficiently late $W_n$. Hence $X\cap D$ is countable by
the first requirement.

*Removing unwanted points.* Set $G=D\setminus((X\cap D)\setminus C)$.
This intersects $D$ with countably many open complements of
singletons. It remains a $G_\delta$, contains $C$ and misses
$X\setminus C$. $\blacksquare$

Taking $C\subseteq X$ shows that every countable subset of $X$
is a relative $G_\delta$ in $X$. For a generalised tower there
is also a [relative $\lambda$-set statement about the range
codes in Cantor space](alpha-branch-tower-lambda.md). It concerns
countable subsets of the coded family itself.
