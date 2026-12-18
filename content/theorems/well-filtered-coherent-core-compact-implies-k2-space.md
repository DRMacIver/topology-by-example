---
name: Well-filtered coherent core-compact spaces are compactly generated
kind: implication
hypotheses: [core-compact, well-filtered, coherent]
conclusion: k2-space
status: lean
lean: TopologyByExample.compactlyGenerated_of_coreCompact_wellFiltered_coherent
---
## Statement

Every [core-compact](../properties/core-compact.md),
[well-filtered](../properties/well-filtered.md),
[coherent](../properties/coherent.md) space is a
[$k_2$-space](../properties/k2-space.md).

## Proof

Let $S \subseteq X$ have open preimage under every continuous map from a
compact Hausdorff space. Write $x \le y$ if every open neighbourhood of $x$
contains $y$. Then $S$ is upper. Indeed, for $x \le y$, the map from $[0,1]$
sending $0$ to $x$ and every other point to $y$ is continuous. Its preimage
of $S$ cannot be $\{0\}$.

Fix $x\in S$. By [local compactness](well-filtered-core-compact-implies-locally-compact.md),
every open neighbourhood of any point contains a compact neighbourhood.
Taking its saturation gives a compact saturated neighbourhood still inside
the given open set. Choose one such neighbourhood $K$ of $x$.

In the compact Hausdorff Stone space of ultrafilters on the set $X$, consider
the clopen subspace $D$ of ultrafilters containing $K$. For each $v\in D$ we
can choose a limit $f(v)$ of $v$ lying in every compact saturated member of
$v$. To see this, the family of these members contains $K$ and is closed
under binary intersections by coherence. Each member contains a limit by
compactness. The set of limits is closed since its complement is the union of
the open sets outside $v$. Well-filteredness now says that the intersection
of the whole family meets the set of limits.

The map $f:D\to X$ is continuous. If $f(v)$ belongs to an open set $U$,
choose a compact saturated neighbourhood $M$ of $f(v)$ inside $U$. The
clopen set of ultrafilters in $D$ containing $M$ contains $v$, and its image
lies in $M$.

Let $u$ be any ultrafilter converging to $x$. Then $u\in D$, and $x\le f(u)$
since $f(u)$ belongs to every compact saturated neighbourhood of $x$.
Thus $f(u)\in S$. The open set $f^{-1}(S)$ contains a basic neighbourhood of
$u$ consisting of all ultrafilters containing some $A\in u$ with $A\subseteq K$.
For every $y\in A$, the principal ultrafilter at $y$ therefore maps into $S$.
Its image is a limit of that ultrafilter, hence below $y$, so $y\in S$.
We obtain $S\in u$ for every ultrafilter converging to $x$. This proves that
$S$ is a neighbourhood of each of its points. $\blacksquare$
