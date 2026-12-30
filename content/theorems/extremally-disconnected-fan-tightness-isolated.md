---
name: Fan tightness forces dense isolated points under extremal disconnectedness
kind: implication
hypotheses: [regular, t2, extremally-disconnected, countable-fan-tightness]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.FanTightness.dense
---
## Statement

A [regular](../properties/regular.md) [Hausdorff](../properties/t2.md)
[extremally disconnected](../properties/extremally-disconnected.md)
space with [countable fan tightness](../properties/countable-fan-tightness.md)
has [a dense set of isolated points](../properties/dense-isolated-points.md).

## Proof

Suppose a nonempty open set $O$ has no isolated points. Every
nonempty open subset of $O$ is infinite since the space is $T_1$.
Fix $x\in O$. By [countable tightness](countable-fan-tightness-implies-countable-tightness.md)
there are $a_i\in O\setminus\{x\}$ whose set has $x$ in its closure.
Choose open $W_i\subseteq O$ containing $a_i$ with
$x\notin\overline{W_i}$. Put $G=\bigcup_i W_i$.

[Thin](fan-tightness-thinning.md) $G$ to a subset $D$ still having
$x$ in its closure but meeting each $W_i$ only finitely. Every
neighbourhood of $x$ meets some $W_i$ in infinitely many points,
so $x$ also lies in the closure of $G\setminus D$. Thin that set
in the same way to obtain $E$.

Both $D$ and $E$ are relatively closed in $G$ because their traces
on the open cover $(W_i)$ are finite. They are disjoint, so each
misses the closure of the other in $X$. But
[separated sets have disjoint closures](normal-regular-extremally-disconnected-countably-tight-completely-normal.md)
in a regular countably tight extremally disconnected space, by the
first part of the linked proof. This contradicts the common closure
point $x$. $\blacksquare$
