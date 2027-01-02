---
name: 'Refining a topology by the sets common to selected ultrafilters keeps the closures of open sets'
kind: general
concerns:
  properties: [connected]
status: lean
lean: TopologyByExample.Spaces.ThinTopology.closure_eq
---
## Statement

Let $F$ be a set of [ultrafilters](../glossary/filter-and-ultrafilter.md) on
a space $X$. A subset of $X$ is *large* if it belongs to every member of
$F$. The *refinement of $X$ by $F$* is the topology on $X$ with base
$$
\{V\cap S:V\text{ open in }X,\ S\text{ large}\}.
$$
These sets form a base since finite intersections of large sets are large.

Suppose every nonempty open subset of $X$ belongs to some member of $F$.
If $V$ is open in $X$ and $S$ is large, then the closure of $V\cap S$ in
the refinement is the closure of $V$ in $X$.

## Proof

The refinement is finer than the topology of $X$, so the closure of
$V\cap S$ in it lies in $\overline V$.

Conversely, let $x\in\overline V$ and let $W\cap T$ be a basic
neighbourhood of $x$, with $W$ open in $X$ and $T$ large. Then
$W\cap V$ is nonempty and open in $X$, so it belongs to some $p\in F$. Since
$S,T\in p$, the set $W\cap V\cap S\cap T$ belongs to $p$ and is nonempty.
Thus $W\cap T$ meets $V\cap S$. $\blacksquare$

Two further facts follow directly from the base.

* If $p\in F$ converges to $x$ in $X$, then $p$ converges to $x$ in the
  refinement, since $p$ contains every large set.
* Let $h:X\to X$ be continuous, and suppose the image $h_*p$ of each
  $p\in F$ belongs to $F$. Then $h$ is continuous in the refinement. Indeed
  $h^{-1}(V\cap S)=h^{-1}(V)\cap h^{-1}(S)$, and $h^{-1}(S)$ is large since
  $S\in h_*p$ for each $p\in F$.
