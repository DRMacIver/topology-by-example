---
name: 'Cofinite selection is closed under addition of incidence ranks'
kind: general
concerns:
  properties: [alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.Overlap.halfFor_add
---
## Statement

At a point $x$, write $H_\gamma(x)$ for the following property.
For every sequence $(S_n)$ of countably infinite sets converging
to $x$ and of [incidence rank](alpha-incidence-compact-rank.md)
at most $\gamma$, there is a set $A$ converging to $x$ such that
$S_n\setminus A$ is finite for infinitely many $n$. Convergence
of a set means that each neighbourhood misses only finitely many
of its points.

For ordinals $\alpha,\beta$, the conjunction of $H_\alpha(x)$
and $H_\beta(x)$ implies $H_{\alpha+\beta}(x)$.

## Proof

*Restriction of the test.* If $H_\gamma(x)$ holds, allow finite
rows as well and prescribe any infinite set of indices. If
infinitely many of its rows are finite, the empty set suffices.
Otherwise pass to its infinite rows in increasing order. Restrict
the rank assignment to these rows and apply $H_\gamma(x)$.

*Splitting the ranks.* Suppose $S$ is an array for the sum. Put
each occurrence with rank below $\alpha$ into $T$, and the rest
into $U$. These are arrays of countable sets converging to $x$.
The first has rank at most $\alpha$. For the second, write each
rank uniquely as $\alpha+\delta$ with $\delta<\beta$, and use
$\delta$. Addition of $\alpha$ on the left is strictly increasing
in the right argument, so the values still decrease through each
point.

Obtain a set $A$ converging to $x$ that contains all but finitely
many points of $T_n$ for each $n$ in some infinite set $I$. Restrict
the second array to $I$ and obtain a set $B$ doing the same for
$U_n$ on an infinite subset $J$ of $I$. Then $A\cup B$ converges
to $x$ and contains all but finitely many points of $S_n$ for
each $n\in J$. $\blacksquare$
