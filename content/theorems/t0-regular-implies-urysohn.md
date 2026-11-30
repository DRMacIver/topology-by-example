---
name: Regular T₀ spaces are Urysohn
kind: implication
hypotheses: [t0, regular]
conclusion: urysohn
status: lean
lean: TopologyByExample.t25Space_of_t0Space_of_regularSpace
cross_ids:
  pi-base: [T000148, T000033]
---
## Statement

Every [regular](../properties/regular.md) [T₀](../properties/t0.md) space is
[Urysohn](../properties/urysohn.md).

## Proof

Let $x \ne y$. Since $X$ is T₀, some open set contains exactly one of the two
points; the conclusion is symmetric in $x$ and $y$, so exchanging the roles of
$x$ and $y$ we may assume that an open set $W$ contains $x$ but not $y$. The
closed set $X \setminus W$ contains $y$ and not $x$, so by regularity there are
disjoint open sets $U \ni x$ and $V \supseteq X \setminus W$; in particular
$y \in V$. Since $U$ is open and disjoint from $V$, it is also disjoint from the
closure $\overline{V}$. By the [equivalent form of regularity](../properties/regular.md) (every neighbourhood of a
point contains a closed neighbourhood of it), there is an open $U'$ with
$x \in U' \subseteq \overline{U'} \subseteq U$. Then $U'$ and $V$ are open
neighbourhoods of $x$ and $y$ with $\overline{U'} \cap \overline{V} \subseteq
U \cap \overline{V} = \emptyset$. $\blacksquare$
