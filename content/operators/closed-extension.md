---
name: Closed extension
arity: 1
lean: "TopologyByExample.ClosedExtension {arg1}"
notation: '{arg1}^{+}'
references:
  - {source: steen-seebach-2e, locator: "Example 12, item 20, p. 46", note: "the closed extension; the particular point topology as the closed extension of a discrete space"}
---
## Definition

The **closed extension** $X^+$ of a space $X$ is the set $X \cup \{p\}$, for a new
point $p \notin X$, in which a set is open exactly when it is empty or of the form
$U \cup \{p\}$ with $U$ open in $X$. Equivalently, a set $W \subseteq X^+$ is
open exactly when $W \cap X$ is open in $X$ and $p \in W$ whenever $W$ is
nonempty. In particular $\{p\} = \emptyset \cup \{p\}$ is open, and every open
neighbourhood of a point $x \in X$ contains $p$.

These sets form a topology: the empty set and $X \cup \{p\}$ are among them, and a
union or finite intersection of such sets is empty or contains $p$, with open
trace on $X$.

## Notes

The space $X$ is [a closed subspace of $X^+$](../theorems/closed-extension-closed-subspace.md),
and the new point is [dense](../theorems/closed-extension-point-dense.md).

The space $X^+$ has each of the following properties exactly when $X$ has it:
[first countable](../theorems/closed-extension-first-countable.md),
[second countable](../theorems/closed-extension-second-countable.md),
[Lindelöf](../theorems/closed-extension-lindelof.md),
[compact](../theorems/closed-extension-compact.md),
[σ-compact](../theorems/closed-extension-sigma-compact.md),
[countably compact](../theorems/closed-extension-countably-compact.md),
[sequentially compact](../theorems/closed-extension-sequentially-compact.md) and
[weakly locally compact](../theorems/closed-extension-weakly-locally-compact.md).
It is always [separable](../theorems/closed-extension-separable.md), and it is
[not Hausdorff](../theorems/closed-extension-not-t2.md) when $X$ is nonempty.

It is [T₀ exactly when $X$ is](../theorems/closed-extension-t0.md). When $X$ is nonempty
it is [not R₀](../theorems/closed-extension-not-r0.md),
[not regular](../theorems/closed-extension-not-regular.md) and
[not perfectly normal](../theorems/closed-extension-not-perfectly-normal.md), and when $X$
is T₁ with at least two points it is [not normal](../theorems/closed-extension-not-normal.md).

The space $X^+$ is always
[path connected](../theorems/closed-extension-path-connected.md) and
[locally path connected](../theorems/closed-extension-locally-path-connected.md).
When $X$ is nonempty it is
[not totally disconnected](../theorems/closed-extension-not-totally-disconnected.md),
[not totally separated](../theorems/closed-extension-not-totally-separated.md) and
[not zero-dimensional](../theorems/closed-extension-not-zero-dimensional.md).

It is [Alexandrov](../theorems/closed-extension-alexandrov.md) when $X$ is.

The closed extension of the one-point space is the
[Sierpiński space](../spaces/sierpinski-space/index.md), and the closed extensions of
discrete spaces are the
[particular point topologies](../families/particular-point-topologies/index.md).

## Terminology

The name records that $X$ is a closed subspace of $X^+$: the closed sets of $X^+$
other than $X^+$ itself are exactly the closed sets of $X$. The
[open extension](open-extension.md) of $X$ instead adjoins a point whose only
neighbourhood is the whole space, so that $X$ is an open subspace and the open
sets other than the whole space are exactly those of $X$; the open extensions of
discrete spaces are the
[excluded point topologies](../families/excluded-point-topologies/index.md).
