---
name: Countable strong fan tightness at an ultrafilter characterizes rapid P-points
kind: general
concerns: {properties: [countable-strong-fan-tightness, countable-fan-tightness], spaces: [single-ultrafilter]}
status: lean
lean: TopologyByExample.UltrafilterFan.strong_iff
references:
  - source: garcia-ferreira-tamariz-mascarua-1994-p-sequential
    locator: p. 757, and Lemma 2.11 and Theorem 2.12, p. 765
    note: For the equivalence of countable strong fan tightness with singleton selections from members of the ultrafilter.
---
## Statement

For a free ultrafilter $U$ on $\mathbb N$, the
[single ultrafilter space](../spaces/single-ultrafilter/index.md)
$X_U$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
if and only if $U$ is a [P-point](single-ultrafilter-fan-tightness.md)
and is rapid. Rapidity means that for every $f:\mathbb N\to\mathbb N$
there is $C\in U$ with at most $n$ elements in $\{0,\ldots,f(n)\}$
for every $n$.

## Proof

Members of $U$ are infinite. The condition on $C$ says exactly that
its increasing enumeration, indexed from zero, exceeds $f$ at every
index. This agrees with the
[other formulations of rapidity](../families/ultrafilter-powers/results/rapid.md).


At the extra point the singleton selection rule says that for
every sequence $A_n\in U$ we can pick $x_n\in A_n$ with
$\{x_n:n\in\mathbb N\}\in U$. If any row contains the common
closure point itself, pick it there and arbitrary elements elsewhere.

Strong fan tightness
[implies countable fan tightness](countable-strong-fan-tightness-implies-countable-fan-tightness.md)
and so gives [the P-point property](single-ultrafilter-fan-tightness.md).
Given $f$, apply the singleton rule to
$A_n=\{k:k>\max_{i\le n} f(i)\}$. For each $n$ only the
first $n$ choices could be at most $f(n)$. The range is therefore
the required member witnessing rapidity.

In the other direction, take $B\in U$ almost contained in each
$A_n$. Choose $f(n)$ bounding the finite set $B\setminus A_n$.
Use rapidity to get $C$ for this $f$. The increasing
enumeration of $B\cap C$ also exceeds $f$ everywhere, so its
$n$th term belongs to $A_n$ and its range belongs to $U$. $\blacksquare$
