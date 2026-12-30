---
name: 'Bisequential spaces have property $\alpha_3$'
kind: general
concerns:
  properties: [alpha-3]
status: lean
lean: TopologyByExample.BranchHedgehog.Bisequential.alpha_three
---
## Statement

Every [bisequential](bisequential-strong-frechet.md) space has
[property $\alpha_3$](../properties/alpha-3.md).

## Proof

Let each countably infinite set $S_i$ converge to $x$.
Form the filter of sets $U$ such that $S_i\setminus U$ is finite
for all sufficiently large $i$. It is proper since every $S_i$
is infinite, and it contains the neighbourhoods of $x$.
Extend it to an ultrafilter $\mathcal U$.

Take decreasing $B_n\in\mathcal U$ eventually contained in
each neighbourhood of $x$. For each $n$ choose $i(n)\ge n$
so that $S_{i(n)}\cap B_n$ is infinite. Otherwise $X\setminus B_n$
would be in the original filter.

Now put $A=\bigcup_n(S_{i(n)}\cap B_n)$. This is countably
infinite and meets infinitely many rows in infinite sets.
Each neighbourhood of $x$ contains all but finitely many of
the pieces in the union, and misses only finitely many points
in each remaining piece. Thus $A$ converges to $x$.
$\blacksquare$
