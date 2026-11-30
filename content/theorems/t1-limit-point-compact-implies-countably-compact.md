---
name: Limit point compact T₁ spaces are countably compact
kind: implication
hypotheses: [t1, limit-point-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.countablyCompactSpace_of_limitPointCompact
cross_ids:
  pi-base: [T000019]
references:
  - {source: steen-seebach-2e, locator: "pp. 19-20", note: "in T₁ spaces, limit point compactness and countable compactness agree"}
---
## Statement

Every [limit point compact](../properties/limit-point-compact.md)
[T₁](../properties/t1.md) space is
[countably compact](../properties/countably-compact.md).

## Proof

Let $X$ be a limit point compact T₁ space. By the characterisation of
[countable compactness](../properties/countably-compact.md) by sequences, it
suffices to show that every sequence $(x_n)$ in $X$ has a cluster point: a point
every neighbourhood of which contains $x_n$ for infinitely many $n$.

If some point $y$ equals $x_n$ for infinitely many $n$, then $y$ is a cluster
point. Otherwise each value occurs for only finitely many $n$, so the set
$A = \{x_n : n \in \mathbb{N}\}$ is infinite. By limit point compactness $A$ has
an accumulation point $y$. Let $N$ be a neighbourhood of $y$. We show that $N$
contains infinitely many points of $A$. If it contained only finitely many, let
$F$ be the set of those other than $y$. The set $F$ is finite, hence closed in
the T₁ space $X$, so $N \setminus F$ is a neighbourhood of $y$ containing no
point of $A$ other than $y$, contradicting the choice of $y$. Distinct points of $A$
are terms $x_n$ with distinct indices, so the infinitely many points of $A$ in
$N$ give infinitely many $n$ with $x_n \in N$. So $y$ is a cluster point of $(x_n)$. $\blacksquare$
