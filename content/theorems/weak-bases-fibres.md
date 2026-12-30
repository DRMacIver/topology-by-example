---
name: Weak first countability lifts from a base and its fibres under two openness tests
kind: general
concerns:
  properties: [weakly-first-countable]
status: lean
lean: TopologyByExample.FiniteRows.Fibres.weak
---
## Statement

Let $p:X\to I$ be a surjection of spaces and write
$F_i=p^{-1}(\{i\})$. Suppose $U\subseteq X$ is open exactly when

* $U\cap F_i$ is relatively open in every $F_i$, and
* for every $x\in U$ the set $\{p(x)\}\cup\{j:F_j\subseteq U\}$
  is open in $I$.

If $I$ and all $F_i$ are
[weakly first countable](../properties/weakly-first-countable.md),
so is $X$.

## Proof

Choose decreasing weak bases $B_n(i)$ in $I$ and $C_n(x)$ in
the fibre of $x$. Put
$$
D_n(x)=C_n(x)\cup\bigcup_{j\in B_n(p(x))\setminus\{p(x)\}}F_j.
$$
These sets decrease and contain $x$. If $U$ is open and $x\in U$,
the two openness conditions give indices for the two parts to lie
in $U$. Their maximum works for both.

Conversely, suppose that each $x\in U$ has $D_n(x)\subseteq U$ for
some $n$. The first parts give relative openness in every fibre.
Fix $x\in U$ and put $V=\{p(x)\}\cup\{j:F_j\subseteq U\}$.
For $i\in V$ choose $z\in U\cap F_i$, possible by surjectivity.
Take $n$ with $D_n(z)\subseteq U$. Every other label in $B_n(i)$
has its whole fibre in $U$, so $B_n(i)\subseteq V$. This proves
that $V$ is open and completes the second test. $\blacksquare$
