---
name: The closure of a nonempty set is the set with the excluded point added
status: lean
lean: TopologyByExample.ClosedExtension.closure_eq_insert_point
order: 2
---
## Statement

If $A$ is a nonempty subset of $X \cup \{p\}$, then the closure of $A$ is
$A \cup \{p\}$.

## Proof

By [the description of the closed sets](closed-sets.md), $A \cup \{p\}$ is
closed, since it contains $p$, so it contains the closure of $A$. Conversely,
the closure of $A$ is a nonempty closed set, so it contains $p$, and it contains
$A$. $\blacksquare$

In particular the excluded point lies in the closure of every nonempty set, and
an ordinary point $x$ has closure $\{x, p\}$.
