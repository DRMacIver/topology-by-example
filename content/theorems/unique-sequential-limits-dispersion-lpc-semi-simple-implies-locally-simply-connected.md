---
name: Local simple connectivity with unique sequential limits and countable dispersion
kind: implication
hypotheses: [unique-sequential-limits, has-countable-dispersion-set, locally-path-connected, semilocally-simply-connected]
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.LocalSimpleNonNormal.of_uniqueSequentialLimits_dispersion
---
## Statement

Every [locally path connected](../properties/locally-path-connected.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md)
space with [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [locally simply connected](../properties/locally-simply-connected.md).

## Proof

Because the space has unique sequential limits and a countable dispersion set,
every continuous map from a compact first-countable Hausdorff space factors
through a compact Hausdorff space of covering dimension at most one injecting
continuously into $X$.

At any point $x \in X$, local path connectedness and semilocal simple
connectivity yield an open neighbourhood $U$ of $x$ in which paths with the
same endpoints are homotopic in $X$. If $e \colon S^1 \to X$ were an injective
continuous map into $U$, then for each loop $p$ in $S^1$ a nullhomotopy
$H \colon [0,1]^2 \to X$ of $e \circ p$ would combine with $e$ to give a map
$S^1 \sqcup [0,1]^2 \to X$ factoring through a compact Hausdorff
one-dimensional space $K$ injecting into $X$. The lifted circle is a retract
of the normal space $K$, forcing $p$ to contract in $S^1$, a contradiction.

For any neighbourhood $W$ of $x$, choose an open set $S \subseteq W \cap U$
containing $x$. The path component $V$ of $x$ in $S$ is an open path-connected
neighbourhood of $x$ inside $W$. Factoring any loop in $V$ through a compact
Hausdorff one-dimensional space injecting into $X$ produces a compact
Hausdorff image inside $V$ without simple closed curves, inside which the loop
contracts. Hence $V$ is simply connected. $\blacksquare$
