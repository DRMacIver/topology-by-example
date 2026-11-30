---
name: Open extension
arity: 1
lean: "TopologyByExample.OpenExtension {arg1}"
notation: '{arg1}^{\triangledown}'
phrase: "the open extension of {arg1}"
references:
  - {source: steen-seebach-2e, locator: "Example 16, item 8, p. 48", note: "the open extension topology; the excluded point topology as the open extension of a discrete space"}
---
## Definition

The **open extension** $X^{\triangledown}$ of a space $X$ is the set $X \cup \{p\}$, for a new
point $p \notin X$, whose open sets are the open sets of $X$ together with $X \cup \{p\}$ itself.
Equivalently, a set $W \subseteq X^{\triangledown}$ is open exactly when $W \cap X$ is open in $X$
and $W$ is the whole space whenever $p \in W$. So the only neighbourhood of $p$ is the whole space.

These sets form a topology: a union of them is the whole space if one of them contains $p$, and is
otherwise an open set of $X$; a finite intersection of them is the whole space if each of them
contains $p$, and is otherwise an open set of $X$.

## Notes

The space $X$ is [an open subspace of $X^{\triangledown}$](../theorems/open-extension-open-subspace.md).
The closed sets of $X^{\triangledown}$ are the empty set and the sets $F \cup \{p\}$ with $F$
closed in $X$. So the point $p$ is closed and lies in the closure of every nonempty set, and $X$ is
dense in $X^{\triangledown}$ when $X$ is nonempty.

The space $X^{\triangledown}$ is always
[compact](../theorems/open-extension-compact.md),
[countably compact](../theorems/open-extension-countably-compact.md),
[sequentially compact](../theorems/open-extension-sequentially-compact.md),
[limit point compact](../theorems/open-extension-limit-point-compact.md),
[pseudocompact](../theorems/open-extension-pseudocompact.md),
[Lindelöf](../theorems/open-extension-lindelof.md),
[σ-compact](../theorems/open-extension-sigma-compact.md),
[weakly locally compact](../theorems/open-extension-weakly-locally-compact.md),
[σ-locally compact](../theorems/open-extension-sigma-locally-compact.md),
[locally relatively compact](../theorems/open-extension-locally-relatively-compact.md),
[paracompact](../theorems/open-extension-paracompact.md),
[countably paracompact](../theorems/open-extension-countably-paracompact.md),
[normal](../theorems/open-extension-normal.md),
[connected](../theorems/open-extension-connected.md),
[path connected](../theorems/open-extension-path-connected.md),
[strongly connected](../theorems/open-extension-strongly-connected.md) and
[ultraconnected](../theorems/open-extension-ultraconnected.md).

It has each of the following properties exactly when $X$ has it:
[first countable](../theorems/open-extension-first-countable.md),
[second countable](../theorems/open-extension-second-countable.md),
[separable](../theorems/open-extension-separable.md),
[countable](../theorems/open-extension-countable.md),
[satisfying the countable chain condition](../theorems/open-extension-countable-chain-condition.md),
[scattered](../theorems/open-extension-scattered.md),
[T₀](../theorems/open-extension-t0.md),
[completely normal](../theorems/open-extension-completely-normal.md),
[Alexandrov](../theorems/open-extension-alexandrov.md),
[locally connected](../theorems/open-extension-locally-connected.md),
[locally path connected](../theorems/open-extension-locally-path-connected.md),
[hyperconnected](../theorems/open-extension-hyperconnected.md) and
[hereditarily connected](../theorems/open-extension-hereditarily-connected.md).
It is [extremally disconnected](../theorems/open-extension-extremally-disconnected.md) exactly when
$X$ is hyperconnected, and, when $X$ is nonempty,
[of second category](../theorems/open-extension-second-category.md) exactly when $X$ is.

When $X$ is nonempty, $X^{\triangledown}$ is
[not T₁](../theorems/open-extension-not-t1.md),
[not Hausdorff](../theorems/open-extension-not-t2.md),
[not Urysohn](../theorems/open-extension-not-urysohn.md),
[not R₀](../theorems/open-extension-not-r0.md),
[not regular](../theorems/open-extension-not-regular.md),
[not completely regular](../theorems/open-extension-not-completely-regular.md),
[not functionally Hausdorff](../theorems/open-extension-not-functionally-hausdorff.md),
[not perfectly normal](../theorems/open-extension-not-perfectly-normal.md),
[not metrizable](../theorems/open-extension-not-metrizable.md),
[not completely metrizable](../theorems/open-extension-not-completely-metrizable.md),
[not discrete](../theorems/open-extension-not-discrete.md),
[not indiscrete](../theorems/open-extension-not-indiscrete.md),
[not totally disconnected](../theorems/open-extension-not-totally-disconnected.md),
[not totally separated](../theorems/open-extension-not-totally-separated.md),
[not totally path disconnected](../theorems/open-extension-not-totally-path-disconnected.md) and
[not zero-dimensional](../theorems/open-extension-not-zero-dimensional.md).

Semiregularity follows three rules. If $X^{\triangledown}$ is
[semiregular](../theorems/open-extension-semiregular-subspace.md), so is $X$. If $X$ is regular and
[not hyperconnected](../theorems/open-extension-semiregular.md), then $X^{\triangledown}$ is
semiregular. If $X$ is nonempty and hyperconnected, then $X^{\triangledown}$ is
[not semiregular](../theorems/open-extension-not-semiregular.md). For instance a two-point
indiscrete space is semiregular, while its open extension is not.

The open extensions of discrete spaces are the
[excluded point topologies](../families/excluded-point-topologies/index.md).

## Terminology

The name records that $X$ is an open subspace of $X^{\triangledown}$, and that the open sets other
than the whole space are exactly those of $X$. The
[closed extension](closed-extension.md) instead adjoins a point lying in every nonempty open set,
so that $X$ is a closed subspace.
