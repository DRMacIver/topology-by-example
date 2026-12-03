---
name: Metacompact countably compact spaces are compact
kind: implication
hypotheses: [metacompact, countably-compact]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_metacompactSpace_of_countablyCompactSpace
references:
  - {source: steen-seebach-2e, locator: "p. 23", note: "statement"}
---
## Statement

Every [metacompact](../properties/metacompact.md)
[countably compact](../properties/countably-compact.md) space is compact.

## Proof

Let $\mathcal{U}$ be an open cover of $X$, and let $\mathcal{V}$ be a
point-finite open refinement of $\mathcal{U}$ covering $X$. Suppose for
contradiction that $\mathcal{V}$ has no finite subcover. We construct a
sequence $(x_n)_{n \in \mathbb{N}}$ in $X$ recursively: given
$x_0, \dots, x_{n-1}$, only finitely many members of $\mathcal{V}$ contain any
of these points (by point-finiteness), so their union does not cover $X$;
choose $x_n \in X$ outside every $V \in \mathcal{V}$ containing any $x_m$ with
$m < n$. Then every $V \in \mathcal{V}$ contains $x_n$ for at most one index
$n \in \mathbb{N}$.

By the finite intersection property characterisation of
[countable compactness](../properties/countably-compact.md), the decreasing
sequence of nonempty closed sets $F_k = \overline{\{x_n : n \ge k\}}$ has a
point $p \in \bigcap_{k \in \mathbb{N}} F_k$. Choose $V \in \mathcal{V}$ with
$p \in V$. Because $V$ is an open neighbourhood of $p$, it meets
$\{x_n : n \ge k\}$ for every $k \in \mathbb{N}$, so $V$ contains $x_n$ for
infinitely many indices $n$, contradicting that $V$ contains $x_n$ for at most
one index.

Thus $\mathcal{V}$ has a finite subcover; replacing each member of that finite
subcover by a member of $\mathcal{U}$ containing it yields a finite subcover of
$\mathcal{U}$. $\blacksquare$
