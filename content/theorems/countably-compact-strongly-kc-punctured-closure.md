---
name: Sequences in punctured closures in countably compact strongly KC spaces
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.exists_tendsto_punctured_closure
concerns:
  properties: [countably-compact, strongly-kc]
---
## Statement

Let $X$ be [countably compact](../properties/countably-compact.md)
and [strongly KC](../properties/strongly-kc.md). If
$x\in\overline D\setminus D$ for $D\subseteq X$, there is a sequence in
$\overline D\setminus\{x\}$ converging to $x$.

## Proof

The set $K=\overline D\setminus\{x\}$ contains $D$ but omits a point of
$\overline D$, so it is not closed. Since $X$ is strongly KC, $K$ fails
to be countably compact. Choose a sequence in $K$ with no cluster point
in $K$.

If some open neighbourhood $U$ of $x$ misses infinitely many terms, the
subsequence of these terms has a cluster point in $X$ by countable
compactness. This point belongs to the closed set $\overline D\setminus U$,
hence to $K$, and it is a cluster point of the original sequence. The
contradiction proves convergence. $\blacksquare$
