---
name: A criterion for the one-point compactification to be strongly KC
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.stronglyKC_onePoint_iff
concerns:
  properties: [t2, weakly-locally-compact, strongly-kc, countably-compact, compact]
  operators: [one-point-compactification]
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) and
[weakly locally compact](../properties/weakly-locally-compact.md).
The [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [strongly KC](../properties/strongly-kc.md) if and only if every
[countably compact](../properties/countably-compact.md) subset of $X$ is
[compact](../properties/compact.md).

## Proof

Identify $X$ with the open subspace $X^*\setminus\{\infty\}$. The space
$X^*$ is [compact](one-point-compactification-compact.md) and
[Hausdorff](one-point-compactification-t2.md).

*Strong KC for the compactification.* Suppose every countably compact
subset of $X$ is compact and let $A$ be countably compact in $X^*$. If
$\infty\notin A$, then $A$ is compact by assumption and therefore closed
in $X^*$.

Now suppose $\infty\in A$ and take $x\in\overline A$ distinct from
$\infty$. Choose disjoint open neighbourhoods of $x$ and $\infty$. The
complement $C$ of the latter is a closed neighbourhood of $x$ missing
$\infty$. The set $A\cap C$ is closed in $A$ and hence countably compact.
By the preceding case it is closed in $X^*$. Since $C$ is a neighbourhood
of $x$, every neighbourhood of $x$ meets $A\cap C$. Thus $x\in A\cap C$,
proving that $A$ is closed.

*Compactness of countably compact subsets of $X$.* If $X^*$ is strongly
KC, any countably compact subset of $X$ is closed in $X^*$ and hence
compact. $\blacksquare$
