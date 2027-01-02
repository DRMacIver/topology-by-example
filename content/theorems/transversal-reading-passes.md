---
name: 'Almost every assignment of bits passes all old tests along every old injection'
kind: general
status: lean
lean: TopologyByExample.Forcing.OldReals.ae_passes_along
---
## Statement

Let $M$ be a countable transitive model of ZFC and let $\kappa$
be any set. Put $D=\mathcal P(\omega)^M$. Give the coordinates
of $x\in 2^\kappa$ independent fair coin distributions.

For almost every $x$, for every injection $d:\omega\to\kappa$
belonging to $M$, the sequence $n\mapsto x(d(n))$
[passes the tests from $D$](transversal-reading-codes.md).

## Proof

Fix such an injection $d$. Let $S$ be a set of finite binary words
coded in $D$ with
$$
 \sum_{s\in S} 2^{-|s|}<\infty .
$$
The probability that $x\circ d$ begins with $s$ is $2^{-|s|}$,
since the specified digits are on distinct coordinates. Thus
the probability that some prefix of length at least $k$ belongs
to $S$ is at most
$$
 \sum_{\substack{s\in S\\ |s|\ge k}} 2^{-|s|}.
$$
This tends to zero as $k$ tends to infinity. It follows that only
finitely many prefixes belong to $S$ almost surely.

There are only countably many such injections, since $M$ is
countable externally. The same holds for the tests, since a
set of words is determined by its code in $D\subseteq M$.
The union of the exceptional sets over all pairs of injections
and tests is therefore null. $\blacksquare$
