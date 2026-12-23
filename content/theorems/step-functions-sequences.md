---
name: Sequences of step functions chosen from sets
kind: general
concerns:
  properties: [frechet-urysohn]
status: lean
lean: TopologyByExample.StepFunctions.exists_tendsto
---
## Statement

Let $K$ be a [first countable](../properties/first-countable.md) space, and let $f$ be a point of the [space of step functions](../glossary/step-functions-omega-one.md) $S(K)$. Let $S_0,S_1,\dots$ be subsets of $S(K)$ with $f\in\overline{S_n}$ for all $n$. Then there are $f_n\in S_n$ such that the sequence $(f_n)$ converges to $f$.

## Proof

For every $k\in K$ choose a decreasing neighbourhood base $V_0(k)\supseteq V_1(k)\supseteq\cdots$ at $k$. For every finite set $T\subseteq[0,\omega_1]$ and every $n$ choose $g_{T,n}\in S_n$ with $g_{T,n}(x)\in V_n(f(x))$ for all $x\in T$.

There is a countable set $E\subseteq[0,\omega_1]$ that contains $\omega_1$, all jumps of $f$, and all jumps of $g_{T,n}$ for all finite sets $T\subseteq E$ and all $n$. For let $E_0=J(f)\cup\{\omega_1\}$, and let $E_{k+1}$ consist of the elements of $E_k$ and the jumps of all functions $g_{T,n}$ with $T\subseteq E_k$ finite. These sets are countable, and so is their union $E$. A finite subset of $E$ is contained in some $E_k$.

Let $E=\{e_0,e_1,\dots\}$, with repetitions if necessary, and let $T_n=\{e_0,\dots,e_n\}$ and $f_n=g_{T_n,n}$. We show that $f_n(x)\to f(x)$ for every $x\le\omega_1$. Let $y$ be the least element of $E$ with $y\ge x$. Since $E$ contains $\omega_1$ and the jumps of $f$ and of all $f_n$, we have $f(x)=f(y)$ and $f_n(x)=f_n(y)$ for all $n$. Let $y=e_m$. For $n\ge m$ we have $y\in T_n$, and so $f_n(y)\in V_n(f(y))$. Hence $f_n(y)\to f(y)$. $\blacksquare$
