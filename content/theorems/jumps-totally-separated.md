---
name: A linear order with a jump between any two points is totally separated
kind: general
status: lean
lean: TopologyByExample.totallySeparatedSpace_of_exists_covBy
concerns:
  properties: [linearly-orderable]
---
## Statement

Let $X$ carry the order topology of a linear order $<$, and suppose that for all
$a < b$ in $X$ there are $c < d$ with $a \le c$, $d \le b$ and no point strictly
between $c$ and $d$. Then $X$ is *totally separated*: for any two distinct points
$a, b$ there are disjoint open sets $U \ni a$ and $V \ni b$ with
$U \cup V = X$.

## Proof

Let $a \ne b$; exchanging the roles of $a$ and $b$, we may assume $a < b$. Choose
$c < d$ as in the hypothesis, and let $U = \{x : x \le c\}$ and
$V = \{x : x \ge d\} = X \setminus U$. Both are open, by the theorem that
[a jump in a linear order gives a clopen set](jump-gives-clopen-sets.md). They are
disjoint with union $X$, $a \in U$ since $a \le c$, and $b \in V$ since $d \le b$.
$\blacksquare$

In particular every connected subset of $X$ has at most one point, by the theorem
that [a preconnected set meeting a clopen set lies in it](preconnected-subset-clopen.md),
since two distinct points are separated by the clopen set $U$.
