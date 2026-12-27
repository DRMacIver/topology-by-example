---
name: 'The threshold for a copy of $\beta\mathbb N$ in a power'
kind: general
status: lean
lean: TopologyByExample.WideDiscrete.beta_iff
concerns:
  properties: [contains-beta-nat, t0, second-countable, weight-at-most-c]
---
## Statement

For a [second-countable](../properties/second-countable.md)
$T_0$ space $X$ with at least two points and an infinite set $I$,
$X^I$ [contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md)
if and only if $|I|\ge\mathfrak c$.

## Proof

*The lower bound.* The remainder $\beta\mathbb N\setminus\mathbb N$ has weight at least
$\mathfrak c$. Indeed, identify $\mathbb N$ with the finite binary
strings. The initial segments of distinct infinite branches have
finite intersection. For each branch the free ultrafilters containing
its set of initial segments form a nonempty clopen set in the
remainder. These sets are pairwise disjoint. On the other hand,
finite cylinders from a countable base of $X$ give a base of size
at most $|I|$ for the power and hence for every subspace.

*The embedding.* Choose an open set containing $a$ and missing $b$.
The two points $(a,b)$ and $(b,a)$ form a discrete subspace of $X^2$.
Use a separate pair of coordinates for every subset of $\mathbb N$.
Send each ultrafilter to the binary choices recording membership
of those subsets, with fixed entries elsewhere. The membership
sets are a clopen base, so this is an embedding. $\blacksquare$
