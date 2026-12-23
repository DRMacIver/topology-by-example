---
name: Step functions on the countable ordinals
aliases: [jump of a step function]
topics: [basics, set-theory-and-cardinals]
summary: Functions on the ordinals up to $\omega_1$ that are constant on finitely many intervals, with pointwise convergence.
---
## Definition

Let $K$ be a space. A *step function* with values in $K$ is a function $f\colon[0,\omega_1]\to K$ for which there are countable ordinals $a_1<\dots<a_n$ such that $f$ is constant on each of the intervals
$$[0,a_1],\ (a_1,a_2],\ \dots,\ (a_{n-1},a_n],\ (a_n,\omega_1].$$
For $n=0$ the function is constant. The **space of step functions** $S(K)$ is the set of all step functions with values in $K$, as a subspace of the power $K^{[0,\omega_1]}$. So a neighbourhood base at $f\in S(K)$ is given by the sets
$$\{g\in S(K):g(x)\in A_x\text{ for all }x\in T\}$$
with $T\subseteq[0,\omega_1]$ finite and $A_x$ an open neighbourhood of $f(x)$.

A *jump* of $f\in S(K)$ is a countable ordinal $a$ with $f(a)\ne f(a+1)$. The set of all jumps of $f$ is denoted by $J(f)$.

For $p,q\in K$ and a countable ordinal $a$ let $s_a^{p,q}$ be the step function with the value $p$ on $[0,a]$ and the value $q$ on $(a,\omega_1]$.

## Basic properties

- *Jumps.* Let $a_1<\dots<a_n$ be as in the definition, with $n$ as small as possible. Then $f$ has different values on consecutive intervals. So $J(f)=\{a_1,\dots,a_n\}$. In particular $J(f)$ is finite, and $f(x)=f(y)$ if $x\le y$ and there is no jump $a$ of $f$ with $x\le a<y$.
- *Values at the jumps.* Let $E\subseteq[0,\omega_1]$ be a set that contains $\omega_1$ and $J(f)$. For $x\le\omega_1$ let $y$ be the least element of $E$ with $y\ge x$. Then $f(x)=f(y)$, because there is no jump $a$ with $x\le a<y$. In particular $f$ is determined by its values on $J(f)\cup\{\omega_1\}$.
- *Prescribed values.* Let $x_1<\dots<x_n$ be ordinals in $[0,\omega_1]$ and let $k_1,\dots,k_n\in K$. If $n=1$, the constant function with the value $k_1$ takes the value $k_1$ at $x_1$. If $n\ge2$, the step function with the value $k_1$ on $[0,x_1]$, the value $k_i$ on $(x_{i-1},x_i]$ for $1<i<n$, and the value $k_n$ after $x_{n-1}$ takes the value $k_i$ at $x_i$ for all $i$. So $S(K)$ is dense in $K^{[0,\omega_1]}$.
- *Constant functions.* For $k\in K$ the constant function with the value $k$ is a step function without jumps.
- If $K$ is [Hausdorff](../properties/t2.md), then $\{f\in S(K):a\in J(f)\}$ is open for every countable ordinal $a$, since the values at $a$ and at $a+1$ are continuous functions of $f$.
- If $p\ne q$, then $J(s_a^{p,q})=\{a\}$. So the functions $s_a^{p,q}$ are different for different $a$.
