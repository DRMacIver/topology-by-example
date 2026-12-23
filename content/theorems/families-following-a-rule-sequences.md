---
name: Sequences of families that follow a rule outside countable sets
kind: general
status: lean
lean: TopologyByExample.Rule.Point.exists_subseq
---
## Statement

Let $T$ be a set. Suppose that each $t\in T$ has at most one *parent* in $T$, and that a number $d(t)\in\mathbb N$ is given for every $t\in T$ such that $d(s)<d(t)$ whenever $s$ is the parent of $t$. Let $R$ and $Z$ be compact [metrizable](../properties/metrizable.md) spaces, and let $\rho_0:R\to Z$ and $\rho:Z\to Z$ be continuous maps.

Let $u\in R$, and let $x=(x_t)_{t\in T}$ be a family in $Z$. We say that $(u,x)$ is *regular* at $t$ if $x_t=\rho(x_s)$ for the parent $s$ of $t$, or if $t$ has no parent and $x_t=\rho_0(u)$. Let $E$ be the set of all pairs $(u,x)$ that are regular at all but countably many $t$.

Then every sequence $(u^n,x^n)$ in $E$ has a subsequence $(u^{n_k},x^{n_k})$ for which there is some $(u,x)\in E$ such that $u^{n_k}$ converges to $u$ and $x^{n_k}_t$ converges to $x_t$ for every $t\in T$.

## Proof

Let $A$ be the set of all $t\in T$ such that some $(u^n,x^n)$ is not regular at $t$. It is a union of countably many countable sets, so it is countable. Hence $R\times Z^A$ is a compact metrizable space. So there is a subsequence such that $u^{n_k}$ converges to some $u\in R$ and $x^{n_k}_t$ converges to some $y_t\in Z$ for every $t\in A$.

We define $x_t$ by recursion on $d(t)$. For $t\in A$ let $x_t=y_t$. For $t\notin A$ let $x_t=\rho(x_s)$ if $t$ has the parent $s$, and $x_t=\rho_0(u)$ if $t$ has no parent. Then $(u,x)$ is regular at all $t\notin A$, so it belongs to $E$.

We show that $x^{n_k}_t$ converges to $x_t$ by induction on $d(t)$. This is clear for $t\in A$. Let $t\notin A$. Then all $(u^n,x^n)$ are regular at $t$. If $t$ has no parent, then $x^{n_k}_t=\rho_0(u^{n_k})$ converges to $\rho_0(u)=x_t$. If $s$ is the parent of $t$, then $x^{n_k}_t=\rho(x^{n_k}_s)$ converges to $\rho(x_s)=x_t$. $\blacksquare$
