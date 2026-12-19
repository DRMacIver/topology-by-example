---
name: "A ring of sets with countably closed union of finite levels and no finite bound"
kind: general
concerns:
  properties: [baire]
status: lean
lean: TopologyByExample.Miller.exampleRing_counterexample
references:
  - {source: miller-1995-descriptive-set-theory-forcing, locator: "Question 4.4"}
---
## Statement

A *ring of sets* here is a family closed under finite unions and
finite intersections. Let $D$ be the [ordinal sum](ordinal-sum-families.md)
of the [fields of modified leaf tests](miller-tree-upper.md) $R_{i+1}$
over $i\in\omega$ in increasing order. Then $D$ is such a ring and the union
of the [alternating levels](ordinal-sum-alternating-levels.md)
$A_n(D)$ is closed under countable unions and countable intersections
but is different from every $A_n(D)$.

## Proof

*Construction and closure.* On $\omega\times T$, where
$T=\{0,1\}\times\omega^\omega$, take the
[ordinal sum](ordinal-sum-families.md) of the
[fields of modified leaf tests](miller-tree-upper.md) $R_{i+1}$
for $i\in\omega$ in increasing order. This contains both extreme
sets and is closed under [binary unions](ordinal-sum-unions.md)
and [binary intersections](ordinal-sum-intersections.md).
The [rank calculation](miller-tree-rank.md) identifies the union
of the finite levels on each component with all sets having the
Baire property. They are closed under both countable operations,
so [the same holds for the sum](ordinal-sum-countable-closure.md).

*Strictness.* For $n\ge1$, component $n-1$ has depth $n$ and first
reaches all sets with the Baire property at level $n+1$. Hence
levels $n$ and $n+1$ of the sum differ. Indeed, insert a set
distinguishing them at that component, filling all earlier
components and leaving all later ones empty, and apply the
[finite level formula](ordinal-sum-alternating-levels.md).

At depth one the marked root set $M$ is the union over all children
of the tests that the child is unmarked. Thus $M\in A_1(R_1)$.
It is outside $R_1$, since otherwise its complement would lie in
$R_1$ and hence in $L_1(R_1)$, contrary to the
[lower bound](miller-tree-lower.md). Inserting $M$ in the first
component separates levels zero and one. Every finite level is
therefore strictly smaller than the next. $\blacksquare$
