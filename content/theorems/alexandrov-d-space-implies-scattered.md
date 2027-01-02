---
name: "Alexandrov, $d$-space implies Scattered"
kind: implication
hypotheses: [alexandrov, d-space]
conclusion: scattered
status: lean
lean: TopologyByExample.AlexandrovDSpace.scatteredSpace_of_alexandrov_dSpace
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) [$d$-space](../properties/d-space.md) is [scattered](../properties/scattered.md).

## Proof

Let $X$ be an Alexandrov $d$-space, and write $x \le y$ if $x \in \overline{\{y\}}$. This
[specialisation preorder](../glossary/specialisation-preorder.md) is a partial order,
since a $d$-space is T₀.

*There is no strictly increasing sequence $x_0 < x_1 < x_2 < \cdots$.* Suppose there
is one. Its set of terms $D$ is directed, so it has a least upper bound $s$ with
$s \in \overline{D}$. In an Alexandrov space every union of closed sets is closed, so
$\overline{D} = \bigcup_n \overline{\{x_n\}}$, and $s \le x_n$ for some $n$. Then
$x_{n+1} \le s \le x_n$, contradicting $x_n < x_{n+1}$.

Let $A \subseteq X$ be nonempty. Some $m \in A$ is maximal in $A$, since otherwise we
could choose a strictly increasing sequence in $A$ one term at a time. Let $U$ be the
least open neighbourhood of $m$. A point $y$ lies in $U$ exactly when every open set
containing $m$ contains $y$, that is, when $m \le y$. By maximality
$U \cap A = \{m\}$, so $m$ is isolated in $A$. $\blacksquare$
