---
name: Bounded sequences of functions on a well-ordered set that increase in the limit have convergent subsequences
kind: general
status: lean
lean: TopologyByExample.exists_strictMono_forall_exists_tendsto
---
## Statement

Let $I$ be a well-ordered set and let $h_0,h_1,\dots$ be real functions on $I$ with $|h_k(i)|\le C$ for all $k$ and $i$, where $C$ is a constant. Suppose that for all $i\le j$ in $I$ and all $\varepsilon>0$ we have $h_k(i)-\varepsilon\le h_k(j)$ for all but finitely many $k$. Then there is a subsequence of $h_0,h_1,\dots$ that converges pointwise on $I$.

## Proof

For an infinite set $M\subseteq\mathbb N$ we say that $M$ *settles* $i$ if $h_k(i)$ converges as $k\to\infty$ in $M$. If $M$ settles $i$ and $M'\setminus M$ is finite, then the infinite set $M'$ settles $i$ as well. Write $M'\subseteq^*M$ if $M'\setminus M$ is finite. If $M_0,M_1,\dots$ are infinite sets with $M_{n+1}\subseteq^*M_n$ for all $n$, then there is an infinite set $M$ with $M\subseteq^*M_n$ for all $n$.

*Claim.* Let $T\subseteq I$. Suppose that for every $i\in T$ and every infinite $M$ there is an infinite $M'\subseteq^*M$ that settles all $j<i$. Then for every infinite $M$ there is an infinite $M'\subseteq^*M$ that settles all $j\in T$.

The theorem follows from the claim. By induction on $i$, every infinite $M$ has an infinite $M'\subseteq^*M$ that settles all $j<i$: apply the claim to $T=\{j:j<i\}$. Then the claim for $T=I$ and $M=\mathbb N$ gives an infinite set that settles all elements of $I$.

*Proof of the claim.* We may assume that $T$ is not empty. For $j\in T$ let $s(j)$ be the upper limit of $h_k(j)$ as $k\to\infty$ in $M$, and let $c=\sup_{j\in T}s(j)$, a real number. The hypothesis on the functions gives $s(i)\le s(j)$ for $i\le j$.

*Case 1: $s(i)=c$ for some $i\in T$.* There is an infinite $N\subseteq M$ with $h_k(i)\to c$ as $k\to\infty$ in $N$. Let $M'\subseteq^*N$ be an infinite set that settles all $j<i$. We show that it settles every $j\in T$ with $j\ge i$. Let $\varepsilon>0$. For almost all $k\in M'$ we have $h_k(j)\ge h_k(i)-\varepsilon\ge c-2\varepsilon$, and $h_k(j)<c+\varepsilon$, because $s(j)\le c$. So $h_k(j)\to c$.

*Case 2: $s(i)<c$ for all $i\in T$.* Choose $i_n\in T$ with $s(i_n)\ge c-\frac1{n+1}$. Every $j\in T$ satisfies $j<i_n$ for some $n$. Otherwise $i_n\le j$ for all $n$, and $s(j)\ge s(i_n)\ge c-\frac1{n+1}$ for all $n$, so $s(j)=c$. By the hypothesis of the claim there are infinite sets $M=M_0\supseteq^*M_1\supseteq^*\dots$ such that $M_{n+1}$ settles all $j<i_n$. An infinite set $M'$ with $M'\subseteq^*M_n$ for all $n$ settles all $j\in T$. $\blacksquare$

If the functions $h_k$ are increasing, this is the version for well-ordered sets of Helly's selection theorem. The set $I$ can have any cardinality.
