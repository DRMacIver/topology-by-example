---
property: k-rothberger
value: true
status: lean
lean: TopologyByExample.Alpha.Rothberger.Construction.kRothberger
lean_proof: TopologyByExample.Alpha.Rothberger.Construction.kRothberger c
---
Every compact subset of the fan lies in a set of the form
$$
K(s,F)=\{\infty\}\cup A(s)\cup F
$$
for finite $s\subseteq\omega_1$ and $F\subseteq D$. Indeed, if
its trace on $D$ were not small it would contain an infinite
orthogonal set. Such a set is closed and discrete, which is
impossible in a compact space. Conversely each $K(s,F)$ is compact
since any open set containing $\infty$ misses only finitely many
of its points.

Given a sequence $(\mathcal U_n)$ of
[$k$-covers](../../../properties/k-rothberger.md), choose
$U(n,s,F)\in\mathcal U_n$ containing $K(s,F)$ for each $n,s,F$.
Its complement $T(n,s,F)$ is orthogonal. Write $b$ for the bound
in the [avoidance requirement](../index.md).

*With a predicting list.* Use the
[prediction property](../results/prediction.md) to find $\xi>b$
such that $E^\xi_n$ is a complement from the $n$th cover for each
$n$, and every pair $(s,F)$ with $s\subseteq\xi$ occurs in a match
$E^\xi_n=T(n,s,F)$. Thus $E^\xi$ avoids every $A(s)$ for finite
$s\subseteq\xi$. By transfinite induction it avoids all finite unions.
Indeed, if this holds below $\alpha\ge\xi$, the avoidance requirement
allows us to adjoin $A_\alpha$ to any such union. At a limit stage
each finite set of indices already lies below an earlier stage.
The complements of the terms $E^\xi_n$ therefore cover all the
$K(s,F)$ in the required sense.

*With an enumerating list for $P=\alpha_2,\alpha_3$ or $\alpha_4$.*
Partition the covers into infinitely many infinite subsequences.
For one subsequence, reindex its covers and table by $\mathbb N$
and fix a countable ordinal $a$. List the pairs $(s,F)$ with
$s\subseteq a$ as $(s_n,F_n)$. The sequence of complements
$T(n,s_n,F_n)$ is some $E^\xi$. It avoids $A(s)$ for every finite
$s\subseteq a$.

Choose $\beta\ge\max\{a,b,\xi\}$. For any finite $s$ missing
$[a,\beta)$, start with $s\cap a$ and adjoin the remaining indices
of $s$ in increasing order. The avoidance requirement applies at each
step. Thus $E^\xi$ avoids $A(s)$, so some chosen member contains
$K(s,F)$ for each finite $F$.

Start at $a=0$ and use each $\beta$ as the next starting ordinal.
The intervals are pairwise disjoint. Every finite $s$ misses at
least one of them, so the selected members form a $k$-cover.
$\blacksquare$
