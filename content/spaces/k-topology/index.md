---
name: K-topology on the real line
aliases: [Smirnov's deleted sequence topology, K-topology]
cross_ids:
  steen-seebach: [64]
  pi-base: S000056
construction: base
lean:
  type: TopologyByExample.KTopology
  module: TopologyByExample.Spaces.KTopology
references:
  - {source: steen-seebach-2e, locator: "Example 64", note: "as Smirnov's deleted sequence topology"}
---
## Definition

Let $K = \{1/n : n = 1, 2, 3, \dots\}$. The **K-topology** on $\mathbb{R}$ has as
open sets all sets $U \setminus B$ with $U$ open in the Euclidean topology and
$B \subseteq K$.

These sets form a topology: $\emptyset$ and $\mathbb{R}$ are of this form;
$(U_1 \setminus B_1) \cap (U_2 \setminus B_2) = (U_1 \cap U_2) \setminus (B_1 \cup B_2)$;
and for a union, $\bigcup_i (U_i \setminus B_i) = U \setminus B$ with
$U = \bigcup_i U_i$ and $B = U \setminus \bigcup_i (U_i \setminus B_i)$, where
$B \subseteq K$ because a point of $U_i$ outside $U_i \setminus B_i$ lies in
$B_i \subseteq K$.

## Description

The topology is finer than the Euclidean one (take $B = \emptyset$), and it
makes $K$ closed while every neighbourhood of $0$ still comes arbitrarily close
to $K$. The open intervals $(a, b)$ together with the sets
$(a, b) \setminus K$ form a base for the topology. It is also the coarsest
topology in which every Euclidean open set and the set $\mathbb{R} \setminus K$
are open.
