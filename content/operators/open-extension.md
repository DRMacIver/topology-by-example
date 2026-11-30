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
closed in $X$, so the new point $p$ is closed and lies in the closure of every nonempty set, and
$X$ is dense in $X^{\triangledown}$ when $X$ is nonempty.

Whatever $X$ is, $X^{\triangledown}$ is [compact](../theorems/open-extension-compact.md),
[sequentially compact](../theorems/open-extension-sequentially-compact.md),
[ultraconnected](../theorems/open-extension-ultraconnected.md),
[path connected](../theorems/open-extension-path-connected.md) and
[normal](../theorems/open-extension-normal.md). It is first countable, second countable,
separable, locally connected, locally path connected, hyperconnected, scattered or completely
normal exactly when $X$ is, and it is
[extremally disconnected](../theorems/open-extension-extremally-disconnected.md) exactly when
$X$ is hyperconnected. When $X$ is nonempty, $X^{\triangledown}$ is
[not T₁](../theorems/open-extension-not-t1.md),
[not regular](../theorems/open-extension-not-regular.md) and
[not totally disconnected](../theorems/open-extension-not-totally-disconnected.md).

Semiregularity behaves less simply. If $X^{\triangledown}$ is semiregular, so is $X$; if $X$ is
regular and not hyperconnected, $X^{\triangledown}$ is semiregular; but if $X$ is nonempty and
hyperconnected, $X^{\triangledown}$ is not. For instance a two-point indiscrete space is
semiregular, while its open extension is not.

The open extensions of discrete spaces are the
[excluded point topologies](../families/excluded-point-topologies/index.md).

## Terminology

The name records that $X$ is an open subspace of $X^{\triangledown}$, and that the open sets other
than the whole space are exactly those of $X$. The
[closed extension](closed-extension.md) instead adjoins a point lying in every nonempty open set,
so that $X$ is a closed subspace.
