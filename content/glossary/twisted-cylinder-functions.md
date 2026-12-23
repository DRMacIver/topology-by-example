---
name: Twisted cylinder functions
aliases: [scalar ring]
topics: [basics, compactness]
summary: Functions on the countable sets of real numbers that depend on a finite part of the set and on one coded point.
---
## Definition

A *scalar ring* is a normed ring $K$ of cardinality at most $\mathfrak c$ whose unit has norm $1$. So $\|x+y\|\le\|x\|+\|y\|$ and $\|xy\|\le\|x\|\,\|y\|$. The examples used here are $\mathbb R$ and $\mathbb Z$ with the absolute value. The ring $K$ carries the topology of its norm.

Let $\mathcal C$ be the set of all countable subsets of $\mathbb R$. Let $Q$ be the set of all triples $q=(F,\varphi,t)$ where $F\subseteq\mathbb R$ is finite, $\varphi$ is a function from the finite subsets of $\mathbb R$ to $K$ that is zero except at finitely many sets, and $t\in\mathbb R$. The set $Q$ has cardinality $\mathfrak c$. Fix a bijection $c\colon Q\to\mathbb R$. The number $c(q)$ is the *code* of $q$. Every triple $q=(F,\varphi,t)$ gives a function $f_q\colon\mathcal C\to K$ with
$$f_q(s)=\begin{cases}\varphi(F\cap s)+1&\text{if }c(q)\in s,\\\varphi(F\cap s)&\text{if }c(q)\notin s.\end{cases}$$
The **space of twisted cylinder functions** $T(K)$ is the set of all $f_q$ with $q=(F,\varphi,t)\in Q$ and $c(q)\notin F$, as a subspace of the power $K^{\mathcal C}$. So the sets $\{g:\|g(s)-f(s)\|<\varepsilon\text{ for all }s\in\mathcal T\}$ with $\mathcal T\subseteq\mathcal C$ finite and $\varepsilon>0$ form a neighbourhood base at $f\in T(K)$.

For every $f\in T(K)$ fix a triple $q=(F,\varphi,t)$ with $f=f_q$ and $c(q)\notin F$. Let $F_f=F$ and $c_f=c(q)$. The finite set $F_f\cup\{c_f\}$ is the *support* of $f$. Let
$$E(f)=\{p\in\mathbb R:f(\{p\})\ne f(\varnothing)\}.$$

For $t\in\mathbb R$ let $u_t=f_q$ for $q=(\varnothing,0,t)$, and let $d_t$ be the code of this triple. So $u_t(s)=1$ if $d_t\in s$, and $u_t(s)=0$ otherwise.

## Basic properties

1. Different functions in $T(K)$ have different numbers $c_f$, because $c$ is injective. The numbers $d_t$ are also different for different $t$.
2. If the sets $s,s'\in\mathcal C$ contain the same elements of the support of $f$, then $f(s)=f(s')$.
3. If $s,s'\in\mathcal C$ contain the same elements of $F_f$, and $c_f\in s'\setminus s$, then $f(s')=f(s)+1$. In particular $f(\{c_f\})=f(\varnothing)+1$, and so $c_f\in E(f)$.
4. The set $E(f)$ is contained in the support of $f$, by (2). So it is finite. For $p\in\mathbb R$ the set $\{f:p\in E(f)\}$ is open in $T(K)$.
5. *Functions of finite parts.* Let $F\subseteq\mathbb R$ be finite, let $\varphi$ be a function from the subsets of $F$ to $K$, and let $\mathcal J\subseteq\mathcal C$ be countable. Then there is $f\in T(K)$ with $f(s)=\varphi(F\cap s)$ for all $s\in\mathcal J$. For extend $\varphi$ by zero to all finite sets. The set $F\cup\bigcup\mathcal J$ is countable. So there is $t\in\mathbb R$ such that the code of $q=(F,\varphi,t)$ lies outside this set, and we can take $f=f_q$.
6. *Prescribed values.* Let $s_1,\dots,s_n\in\mathcal C$ be different and let $k_1,\dots,k_n\in K$. There is a finite set $F\subseteq\mathbb R$ for which the sets $F\cap s_i$ are different. So by (5) there is $f\in T(K)$ with $f(s_i)=k_i$ for all $i$. Hence $T(K)$ is dense in $K^{\mathcal C}$.
7. The space $T(K)$ is a subspace of a power of a metric space. So it is a [completely regular](../properties/completely-regular.md) [Hausdorff](../properties/t2.md) space.
