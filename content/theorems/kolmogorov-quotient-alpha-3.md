---
name: "The property $\\alpha_3$ and the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: alpha-3
status: lean
lean: TopologyByExample.KolmogorovQuotient.alphaThree_iff
---
## Statement

A space is [$\alpha_3$](../properties/alpha-3.md) if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is.

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

The property passes to subspaces, hence from $X$ to $X_0$ through $s$. Conversely, suppose that $X_0$ has it.

Let $x\in X$ and let $S_n$ be countably infinite sets converging to $x$. Let $N$ be the set of points lying in every neighbourhood of $x$, and $R_n=S_n\setminus N$. A fibre outside $N$ misses some open neighbourhood of $x$, so it meets each $S_n$ in a finite set; hence when $R_n$ is infinite, $q(R_n)$ is an infinite set converging to $q(x)$. For the other $n$ almost all of $S_n$ lies in $N$, and any set containing $\bigcup_m (S_m\cap N)$ contains almost all of $S_n$. If no $R_n$ is infinite, take $A=\bigcup_n (S_n\cap N)$.

Otherwise list the $n$ with $R_n$ infinite as $n_0,n_1,\ldots$, with repetitions only if there are finitely many of them. Enumerate $\bigcup_m q(R_{n_m})$ as $b_0,b_1,\ldots$ and let $T_m=q(R_{n_m})\setminus\{b_0,\ldots,b_{m-1}\}$. Apply the property in $X_0$ to the sets $T_m$ to get $A_0$, and let $A$ consist of $\bigcup_n (S_n\cap N)$ together with all $z\in R_{n_m}$, for any $m$, with $q(z)\in A_0\cap T_m$. Then $A$ converges to $x$: if $V$ is an open neighbourhood of $x$, only finitely many points of $A_0$ lie outside $q(V)$, and a point $b_j$ belongs to $T_m$ only when $m\le j$, so its fibre contributes finitely many points to $A\setminus V$. Also $A$ is infinite, since $q(A)\supseteq A_0$. Here $A_0$ meets infinitely many $T_m$ in infinite sets. If infinitely many $R_n$ are infinite the $n_m$ are distinct, so $A$ meets infinitely many $S_n$ in infinite sets; if only finitely many are, then this already holds for the remaining $S_n$. $\blacksquare$
