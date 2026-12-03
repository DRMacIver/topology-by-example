---
name: Connected subsets contain their endpoint arcs
kind: general
status: lean
lean: TopologyByExample.NoSimpleClosedCurve.arc_subset_of_isPreconnected
references:
- source: nadler-continuum-theory
  locator: 10.6–10.10, pp. 168–170
---
## Statement

Let $X$ be a Hausdorff [locally path connected](../properties/locally-path-connected.md) space containing no [simple closed curve](no-circle-unique-arcs.md). If a connected subset $S \subseteq X$ contains the endpoints of an arc in $X$, then $S$ contains the whole arc.

## Proof

Let $p : I \to X$ be an arc with $a = p(0) \in S$ and $b = p(1) \in S$, and suppose for a contradiction that some point $z \in p(I)$ lies outside $S$. Since $X$ is Hausdorff, $\{z\}$ is closed, so $X \setminus \{z\}$ is open in $X$ and therefore locally path connected as an open subspace.

Because $S$ is a connected subset of $X \setminus \{z\}$ containing $a$ and $b$, it lies in a single connected component $K$ of $X \setminus \{z\}$. Local path connectedness of $X \setminus \{z\}$ implies that $K$ is open and path connected, so there is a path in $K$ from $a$ to $b$. Since $p$ is injective, $a \ne b$, so this path contains an [arc in $K$ from $a$ to $b$](hausdorff-path-contains-arc.md). By [uniqueness of arcs](no-circle-unique-arcs.md), that arc has the same image as $p$, contradicting $z \in p(I)$ and $z \notin K$. $\blacksquare$
