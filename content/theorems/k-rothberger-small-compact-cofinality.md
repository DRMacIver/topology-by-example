---
name: '$k$-Rothberger spaces from small cofinal families of compact sets'
kind: general
concerns:
  properties: [k-lindelof, k-rothberger, compact]
status: lean
lean: TopologyByExample.CoverGames.kRothberger_of_small_cofinality
---
## Statement

Let $X$ be [$k$-Lindelöf](../properties/k-lindelof.md). Suppose there
are compact sets $(K_i)_{i\in I}$ such that every compact subset of
$X$ is contained in some $K_i$. If $|I|$ is smaller than the
[covering number of the meagre ideal](../axioms/meagre-covering-aleph-one.md)
$\operatorname{cov}(\mathcal M)$, then $X$ is
[$k$-Rothberger](../properties/k-rothberger.md).

## Proof

Given a sequence of $k$-covers, take a countable $k$-subcover of each
and list the $n$th as $(U_{n,j})_{j\in\mathbb N}$, allowing repetitions.
For each $i$ choose $f_i$ with $K_i\subseteq U_{n,f_i(n)}$ for every $n$.
The set
$$
D_i=\{g\in\mathbb N^{\mathbb N}:\forall n,\ g(n)\ne f_i(n)\}
$$
is closed and nowhere dense. Indeed, any finite specification of $g$
can be extended to agree with $f_i$ at a fresh coordinate.

Take $g$ outside $\bigcup_i D_i$ and choose $U_{n,g(n)}$ from the
$n$th cover. For every $i$ some $n$ satisfies $g(n)=f_i(n)$, so
the selected sets form a $k$-cover. $\blacksquare$
