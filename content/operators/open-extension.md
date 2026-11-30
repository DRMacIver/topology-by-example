---
name: Open extension
arity: 1
lean: "TopologyByExample.OpenExtension {arg1}"
notation: '{arg1}^{+}'
references:
  - {source: steen-seebach-2e, locator: "Example 12, item 20, p. 46", note: "the same construction, called there the closed extension"}
---
## Definition

The **open extension** $X^+$ of a space $X$ is the set $X \cup \{p\}$, for a new
point $p \notin X$, in which a set is open exactly when it is empty or of the form
$U \cup \{p\}$ with $U$ open in $X$. Equivalently, a set $W \subseteq X^+$ is
open exactly when $W \cap X$ is open in $X$ and $p \in W$ whenever $W$ is
nonempty. In particular $\{p\} = \emptyset \cup \{p\}$ is open, and every open
neighbourhood of a point $x \in X$ contains $p$.

These sets form a topology: the empty set and $X \cup \{p\}$ are among them, and a
union or finite intersection of such sets is empty or contains $p$, with open
trace on $X$.

## Notes

The space $X$ is [a closed subspace of $X^+$](../theorems/open-extension-closed-subspace.md),
and the new point is [dense](../theorems/open-extension-point-dense.md).

The space $X^+$ has each of the following properties exactly when $X$ has it:
[first countable](../theorems/open-extension-first-countable.md),
[second countable](../theorems/open-extension-second-countable.md),
[Lindelöf](../theorems/open-extension-lindelof.md),
[compact](../theorems/open-extension-compact.md),
[σ-compact](../theorems/open-extension-sigma-compact.md),
[countably compact](../theorems/open-extension-countably-compact.md),
[sequentially compact](../theorems/open-extension-sequentially-compact.md) and
[weakly locally compact](../theorems/open-extension-weakly-locally-compact.md).
It is always [separable](../theorems/open-extension-separable.md), and it is
[not Hausdorff](../theorems/open-extension-not-t2.md) when $X$ is nonempty.

It is [T₀ exactly when $X$ is](../theorems/open-extension-t0.md). When $X$ is nonempty
it is [not R₀](../theorems/open-extension-not-r0.md),
[not regular](../theorems/open-extension-not-regular.md) and
[not perfectly normal](../theorems/open-extension-not-perfectly-normal.md), and when $X$
is T₁ with at least two points it is [not normal](../theorems/open-extension-not-normal.md).

The space $X^+$ is always
[path connected](../theorems/open-extension-path-connected.md) and
[locally path connected](../theorems/open-extension-locally-path-connected.md).
When $X$ is nonempty it is
[not totally disconnected](../theorems/open-extension-not-totally-disconnected.md),
[not totally separated](../theorems/open-extension-not-totally-separated.md) and
[not zero-dimensional](../theorems/open-extension-not-zero-dimensional.md).

It is [Alexandrov](../theorems/open-extension-alexandrov.md) when $X$ is.

## Terminology

Other authors name the two one-point extensions the opposite way round. They call
this construction, which adds a point lying in every nonempty open set, the *closed
extension* of $X$, since the closed sets of $X^+$ other than $X^+$ itself are the
closed sets of $X$. They keep the name *open extension* for the construction that
adds a point whose only neighbourhood is the whole space, in which the open sets are
those of $X$ together with the whole space. Here the name *open extension* always
means the construction defined above; when $X$ is discrete, the other construction
gives an [excluded point topology](../families/excluded-point-topologies/index.md).
