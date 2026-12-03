---
value: true
status: lean
lean: TopologyByExample.FranklinRajagopalanPower.instNormalSpace
---
Use the notation of the [Franklin–Rajagopalan space](../franklin-rajagopalan-space/index.md)
$X$, and let $X^*$ be its
[one-point compactification](../../operators/one-point-compactification.md), with new
point $\infty$. The space $X$ is [Hausdorff](../franklin-rajagopalan-space/t2.md) and
[weakly locally compact](../franklin-rajagopalan-space/weakly-locally-compact.md), so
$X^*$ is [compact](../../theorems/one-point-compactification-compact.md) and
[Hausdorff](../../theorems/one-point-compactification-t2.md). The power
$(X^*)^{\mathbb{N}}$ is compact by [Tychonoff's theorem](../../theorems/tychonoff.md)
and Hausdorff, since
[a countable power of a Hausdorff space is Hausdorff](../../theorems/countable-power-t2.md),
so it is normal, since
[compact Hausdorff spaces are normal](../../theorems/compact-t2-implies-normal.md).

The inclusion $\iota : X^{\mathbb{N}} \to (X^*)^{\mathbb{N}}$, applied coordinatewise, is
continuous, since $X$ is a subspace of $X^*$. Let $A$ and $B$ be disjoint closed
subsets of $X^{\mathbb{N}}$ and let $p \in (X^*)^{\mathbb{N}}$. With the notation of
the result on
[points outside the closure of a closed set](results/closures-in-compactification-power.md),
each sequence $p[\delta]$ lies outside $A$ or outside $B$. So the set of all indices,
which is stationary, is the union of the set $S_A$ of indices $\delta$ with
$p[\delta] \notin A$ and the set $S_B$ of those with $p[\delta] \notin B$. A union of
two sets that are not stationary is not stationary, since the intersection of two
closed unbounded sets of indices is closed unbounded (the indices form a regular
uncountable cardinal, as explained in that result). So $S_A$ or $S_B$ is
stationary, and by the result $p$ is not in the closure of $\iota(A)$ or not in the
closure of $\iota(B)$. Hence these closures are disjoint, and $X^{\mathbb{N}}$ is
normal by the theorem that
[a space mapping continuously into a normal space so that disjoint closed sets have images with disjoint closures is normal](../../theorems/continuous-map-normal-criterion.md).
$\blacksquare$
