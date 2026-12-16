---
name: Paracompact Hausdorff spaces below every measurable cardinal are realcompact
kind: implication
hypotheses: [paracompact, t2, below-measurable]
conclusion: realcompact
status: lean
lean: TopologyByExample.realcompactSpace_of_paracompact_of_belowMeasurable
lean_proof: TopologyByExample.realcompactSpace_of_paracompact_of_belowMeasurable inferInstance
---
## Statement

A [paracompact](../properties/paracompact.md) Hausdorff space of
[cardinality below every measurable cardinal](../properties/below-measurable.md)
is [realcompact](../properties/realcompact.md).

## Proof

Let $X$ be such a space. It is completely regular, so evaluation in all continuous
real functions embeds it in a product of real lines. To show that the image is
closed, take a point of its closure. The inverse images of its neighbourhoods
extend to an ultrafilter $F$ on $X$. Every continuous real function has a finite
limit along $F$. It suffices to show that $F$ converges in $X$.

Suppose otherwise. For each $x$ choose an open neighbourhood $U_x$ outside $F$.
Take a locally finite partition of unity $(\varphi_x)_{x\in X}$ subordinate to
this cover. At each point arrange the positive partition values in decreasing
order, with repetitions, and append infinitely many zeros. Write $d_n$ for the
difference of the $n$th and $(n+1)$st terms. Each $d_n$ is continuous, since
locally only finitely many functions need be sorted.

The function $g=\sum_{n\ge 1}2^{-n}d_n$ is continuous by uniform convergence
and positive everywhere. Its reciprocal has a finite limit along $F$, so the
limit of $g$ is positive. By uniform convergence some $d_n$ has positive limit.
Choose $a>0$ so that $D=\{d_n>2a\}$ belongs to $F$.

On $\{d_n>0\}$ the set $S$ of indices of the $n$ largest values is locally
constant. Extend $S$ arbitrarily elsewhere. For every function $h$ from the
$n$-element subsets of $X$ to $\mathbb R$, the function
$\max(d_n-a,0)h(S)$ is continuous. Indeed, it vanishes near every zero of
$d_n$ and elsewhere $S$ is locally constant. Dividing limits shows that
$h(S)$ has a finite limit along $F$.

Consequently the image ultrafilter under $S$ is countably complete. Otherwise
a decreasing sequence of its members with empty intersection would give an
integer-valued function tending to infinity, by taking the first index of
nonmembership. The [power set of $X$](cardinality-at-most-2-to-c-implies-below-measurable.md)
also lies below every measurable cardinal, so $S$ is constant on a member of $F$.
Choose an index $x$ in this constant set. On the intersection with $D$ we have
$\varphi_x>0$, forcing $U_x\in F$, a contradiction. $\blacksquare$
