---
name: 'The ultrafilter description of door spaces'
kind: general
concerns: {properties: [door, discrete, almost-discrete]}
status: lean
lean: TopologyByExample.DoorSpace.ultrafilterPresentation
---
## Statement

Let $X$ be a [door space](../properties/door.md) with at least two nonisolated points.
Write $I$ for the set of isolated points. There is an ultrafilter
$\mathcal U$ on $X$ such that the open sets are exactly the members
of $\mathcal U$ and the subsets of $I$.

## Proof

Fix distinct nonisolated points $p,q$. Extend the punctured neighbourhood
filter at $p$ to an ultrafilter $\mathcal U$. In particular, if
$A\cup\{p\}$ is open, then $A\in\mathcal U$.

Suppose an open set $A$ contains a nonisolated point $x$ and misses $p$.
Then $(A\setminus\{x\})\cup\{p\}$ cannot be closed, since subtracting
it from $A$ would isolate $x$. It is therefore open. Taking its union
with $A$ shows that $A\cup\{p\}$ is open. Thus every open set meeting
$X\setminus I$ belongs to $\mathcal U$.

Every nonclosed set $A$ is open and its closure contains $q$. Indeed,
if $q\notin\overline A$ then $A\cup\{q\}$ would still be nonclosed,
hence open, and removing $\overline A$ would isolate $q$. If $q\in A$
we already know that $A\in\mathcal U$. Otherwise $A\cup\{p\}$ misses
$q$ and is therefore nonclosed, hence open, again giving $A\in\mathcal U$.

It follows that every member of $\mathcal U$ is open, since otherwise
its complement would be nonclosed and belong to the same ultrafilter.
Every subset of $I$ is open as a union of open singletons. $\blacksquare$
