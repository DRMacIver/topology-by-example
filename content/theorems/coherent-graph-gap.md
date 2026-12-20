---
name: A gap from the graphs of coherent functions
kind: general
concerns:
  properties: [countable]
status: lean
lean: TopologyByExample.FrechetGap.isGap
---
## Statement

Take the [coherent functions](coherent-finite-to-one-functions.md)
on the countable ordinals. On $E=\omega_1\times\mathbb N$ let
$L_\alpha$ be the graph of $c_\alpha$ on $\alpha$, and $R_\alpha$
its complement in $\alpha\times\mathbb N$. Then

1. $L_\alpha\cap R_\beta$ is finite for all $\alpha,\beta$.
2. Every countable subset of $E$ lies in some $L_\alpha\cup R_\alpha$.
3. If $S\cap R_\alpha$ and $T\cap L_\alpha$ are finite for every $\alpha$,
   then $S\cup T\ne E$.

## Proof

*Opposite intersections.* The first coordinates of their points are
disagreements below the smaller ordinal. Each first coordinate
contributes at most one graph point.

*Countable subsets.* Their first projections are bounded in $\omega_1$.

*Failure to cover.* For each $n$ the set of $\gamma$ with
$(\gamma,n)\in S$ has finite intersection with each countable
initial segment. Indeed $c_\alpha$ is finite-to-one and the other
occurrences below $\alpha$ belong to $S\cap R_\alpha$. Thus this
set is finite, since any infinite set has a countably infinite
bounded subset. The projection $P$ of $S$ is countable. If $S,T$
cover $E$, the graph points with first coordinate outside $P$
must lie in $T$. Then $(\omega_1\setminus P)\cap\alpha$ is finite
for every $\alpha$. The same boundedness argument forces the
uncountable complement of $P$ to be finite. $\blacksquare$
