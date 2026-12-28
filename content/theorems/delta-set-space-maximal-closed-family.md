---
name: Ultrafilters extending a maximal centred family in a countably compact $\Delta$-space
kind: general
concerns: {properties: [delta-set-space, countably-compact, below-measurable]}
status: lean
lean: TopologyByExample.DeltaSetSpace.FreeFamily.countable_complete
references:
  - source: juhasz-et-al-2025-delta
    locator: §2, Lemma 2.2 and the proof of Theorem 2.3, Case 1
    note: The stationary-set and ultrafilter arguments there motivate this form using maximal families of closed sets.
---
## Statement

Let $X$ be a [countably compact](../properties/countably-compact.md)
[$\Delta$-space](../properties/delta-set-space.md).
Let $\mathcal M$ be maximal among families of closed sets with the
finite intersection property, and suppose $\bigcap\mathcal M=\emptyset$.
Every ultrafilter on $X$ containing $\mathcal M$ is countably complete.

## Proof

First, every countable closed cover has a member in $\mathcal M$.
Indeed, each closed set outside $\mathcal M$ misses some member of
$\mathcal M$, by maximality and closure under finite intersections.
If no set in the cover belonged to $\mathcal M$, this would give
countably many members of $\mathcal M$ with empty intersection,
contrary to countable compactness.

It follows that any $f:X\to\mathbb N$ is bounded on some member of
$\mathcal M$. Simply apply the preceding observation to the closed
sublevel sets of a [majorant](delta-set-space-majorants.md) of $f$.

Let $\mathcal U$ be an ultrafilter containing $\mathcal M$ and let
$A_n\in\mathcal U$ for $n\in\mathbb N$. For each point $x$ outside
$\bigcap_n A_n$, choose $f(x)$ with $x\notin A_{f(x)}$.
Put $f(x)=0$ on the intersection. Take $C\in\mathcal M$ and $k$ with
$f\le k$ on $C$. Then
$$
C\cap\bigcap_{n\le k}A_n\subseteq \bigcap_n A_n.
$$
The left side belongs to $\mathcal U$, proving the assertion.
$\blacksquare$
