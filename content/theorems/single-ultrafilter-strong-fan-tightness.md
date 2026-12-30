---
name: Countable strong fan tightness at an ultrafilter characterizes rapid P-points
kind: general
concerns: {properties: [countable-strong-fan-tightness, countable-fan-tightness]}
status: lean
lean: TopologyByExample.UltrafilterFan.strong_iff
---
## Statement

For a free ultrafilter $U$ on $\mathbb N$, the
[single ultrafilter space](../spaces/single-ultrafilter/index.md)
$X_U$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
if and only if $U$ is a [P-point](single-ultrafilter-fan-tightness.md)
and is rapid. Rapidity means that for every $f:\mathbb N\to\mathbb N$
there is $C\in U$ whose increasing enumeration, indexed from zero,
exceeds $f$ at every index.

## Proof

At the extra point the singleton selection rule says that for
every sequence $A_n\in U$ we can pick $x_n\in A_n$ with
$\{x_n:n\in\mathbb N\}\in U$. If any row contains the common
closure point itself, pick it there and arbitrary elements elsewhere.

Strong fan tightness gives [the P-point property](single-ultrafilter-fan-tightness.md).
Given $f$, apply the singleton rule to
$A_n=\{k:k>\max_{i\le n} f(i)\}$. For each $n$ only the
first $n$ choices could be at most $f(n)$. The range is therefore
the required member witnessing rapidity.

In the other direction, take $B\in U$ almost contained in each
$A_n$. Choose $f(n)$ bounding the finite set $B\setminus A_n$.
Use rapidity to get $C$ as in the statement. The increasing
enumeration of $B\cap C$ also exceeds $f$ everywhere, so its
$n$th term belongs to $A_n$ and its range belongs to $U$. $\blacksquare$
