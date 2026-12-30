---
name: 'Countably compact spaces with locally hereditary countable compactness are Noetherian'
kind: general
concerns:
  properties: [countably-compact, noetherian]
status: lean
lean: TopologyByExample.HalfLineBridges.Toronto.local_test
---
## Statement

Suppose $X$ is [countably compact](../properties/countably-compact.md)
and each point has a neighbourhood all of whose subsets are countably
compact. Then $X$ is [Noetherian](../properties/noetherian.md).

## Proof

Let $V_n$ be an increasing sequence of open sets with union $V$.
We claim that the sets
$$
W_n=\operatorname{int}((X\setminus V)\cup V_n)
$$
cover $X$. Given $x\in X$, choose a neighbourhood $F$ of $x$
as in the hypothesis. The sets $V_n$ cover the countably compact
set $F\cap V$, so some $V_n$ contains it. Then $F\subseteq
(X\setminus V)\cup V_n$, giving $x\in W_n$.

Since the $W_n$ increase and $X$ is countably compact, some
$W_n$ is all of $X$. Thus $V_n=V$ and the sequence stabilises.
$\blacksquare$
