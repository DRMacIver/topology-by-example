---
name: Nonempty finite subsets of ℝ with the upset topology
construction: base
lean:
  type: TopologyByExample.NonemptyFinsetReal.Space
  module: TopologyByExample.Spaces.NonemptyFinsetReal
---
## Definition

Let $X$ be the collection of all nonempty finite subsets of $\mathbb{R}$, ordered by inclusion and endowed with the upper-set (Alexandrov) topology: a subset $U \subseteq X$ is open if whenever $A \in U$ and $A \subseteq B$, then $B \in U$.

## Properties

Because every pair of nonempty finite subsets has an upper bound (their union), any two nonempty open sets intersect, so $X$ is hyperconnected. Assigning to each open set $U$ the collection of minimal finite sets in $U$ produces a point-finite open refinement of every open cover, making $X$ metacompact, while the uncountable family of principal upsets $\{\uparrow\{r\} : r \in \mathbb{R}\}$ witnesses that $X$ is not Lindelöf.
