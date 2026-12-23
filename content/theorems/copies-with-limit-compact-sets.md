---
name: Compact sets in copies of a space with a limit point
kind: general
concerns:
  properties: [compact]
status: lean
lean: TopologyByExample.CopiesWithLimit.exists_subset_tail
---
## Statement

Let $S$ be a [T₁ space](../properties/t1.md) and let $j\colon Z\to S$ be a map from a set $Z$. Let
$X=(S\times\mathbb N)\cup\{p\}$. A set $U\subseteq X$ is open if all the sets $U_n=\{s:(s,n)\in U\}$ are open in $S$ and, in
case $p\in U$, for each $z\in Z$ there are a neighbourhood $N$ of $j(z)$ and an $m$ with $N\subseteq U_n$ for all $n\ge m$.

Suppose that for every $z\in Z$ and every countable $D\subseteq S$ with $j(z)\notin D$ some neighbourhood of $j(z)$ misses
$D$. Then for every compact $C\subseteq X$ there are an $m\in\mathbb N$ and a finite $F\subseteq Z$ such that every
$(s,n)\in C$ with $n\ge m$ satisfies $s\in j(F)$.

## Proof

Suppose that $C$ is a set for which no such $m$ and $F$ exist. Choose points $(s_i,n_i)\in C$ successively with
$n_0<n_1<\cdots$, so that $s_i$ differs from all earlier $s_l$ in case $s_i\in j(Z)$. This is possible, since at each step
only finitely many points of $j(Z)$ and finitely many values of $n$ are excluded. So each point of $j(Z)$ occurs at most
once among the $s_i$.

For $k\in\mathbb N$ let $A_k=\{(s_i,n_i):i\ge k\}$. We show that $A_k$ is closed. It has at most one point in each copy
of $S$, and points of $S$ are closed. Let $z\in Z$. By hypothesis $j(z)$ has a neighbourhood $N$ that contains no $s_i$
different from $j(z)$. There is at most one $i$ with $s_i=j(z)$. So for all large $n$ the set $N\times\{n\}$ misses $A_k$.

The open sets $X\setminus A_k$ increase with $k$ and cover $X$, as $\bigcap_kA_k=\varnothing$. None of them contains $C$. So
$C$ is not compact. $\blacksquare$
