---
name: Sequential limits of a dispersion set on nontrivial path components
kind: general
concerns: {properties: [r0, has-countable-dispersion-set, totally-disconnected, path-connected, separable]}
status: lean
lean: TopologyByExample.DispersionPathDensity.mem_seqClosure
---
## Statement

Let $X$ be an [$R_0$ space](../properties/r0.md) and $D\subseteq X$ a set
whose complement is [totally disconnected](../properties/totally-disconnected.md).
Every point of $X$ that can be joined by a path to a distinct point is
the limit of a sequence in $D$.

## Proof

Suppose $x$ is not the limit of any sequence in $D$. Then
$\overline{\{x\}}$ misses $D$. Indeed, if $z$ belonged to their
intersection, the $R_0$ axiom would give $x\in\overline{\{z\}}$,
so the constant sequence at $z$ would converge to $x$.
The closure of a singleton is connected, so total disconnectedness
of $X\setminus D$ gives $\overline{\{x\}}=\{x\}$.

Let $p:[0,1]\to X$ be a path starting at $x$. The set
$T=p^{-1}(\{x\})$ is closed. For $t\in T$, if $t$ lay in the closure
of $p^{-1}(D)$ we could choose a sequence in $p^{-1}(D)$ converging to
$t$. Its image would converge to $x$.

Thus each $t\in T$ has a relatively open interval neighbourhood whose
image misses $D$. That image is connected and contains $x$, so it is
$\{x\}$. Hence $T$ is open as well as closed. It contains $0$, so by
connectedness of $[0,1]$ the entire path is constant. $\blacksquare$
