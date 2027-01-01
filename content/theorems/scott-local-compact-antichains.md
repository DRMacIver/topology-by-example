---
name: A criterion for uncountable compact antichains in a locally closed set
kind: general
concerns:
  properties: [first-countable, locally-compact, scott, d-space, contains-cantor-set]
status: lean
lean: TopologyByExample.FirstCountableScott.uncountable_antichain_iff
---
## Statement

Let $X$ be a [first-countable](../properties/first-countable.md)
[locally compact](../properties/locally-compact.md)
[Scott](../properties/scott.md) [$d$-space](../properties/d-space.md).
For $O$ open and $F$ closed the following are equivalent.

1. $O\cap F$ contains an uncountable compact antichain for the
   [specialisation order](../glossary/specialisation-preorder.md).
2. There is a closed $A\subseteq F$ meeting $O$ such that no
   nonempty relatively open subset of $A$ has a greatest point.

Taking $F=\downarrow p$ tests for an antichain in $O$ below $p$.

## Proof

Suppose first that $K$ is such an antichain. Choose a
[Cantor copy](scott-cantor-antichain-closure.md)
$C\subseteq O\cap\overline K$. Then $A=\overline C$ is contained
in $F$ and meets $O$. If a nonempty relatively open $V\subseteq A$
had a greatest point, every nonempty open subset of $V$ would
contain that point. Since $C$ is dense in $A$, any two nonempty
open subsets of $V\cap C$ would meet. This is impossible for a
nonempty open subset of Cantor space, which is Hausdorff and has
no isolated points.

Conversely, suppose $A$ is as in (2). There is no irreducible
nonempty relatively open set $V$ in $A$. Indeed, if $V$ were
irreducible, its closure in $X$ would have a generic point $x$ by
[sobriety](first-countable-locally-compact-scott-d-space-implies-sober.md).
Then $x\in A$ since $A$ is closed, and $V$ is contained in
$\downarrow x$. Since $V$ is relatively open it contains $x$,
giving it a greatest point.

Now $A$ [inherits the Scott topology of a dcpo](closed-subspace-scott-d-space.md),
first countability and local compactness. By the
[binary tree construction](first-countable-locally-compact-scott-cantor.md)
there is a Cantor copy in $O\cap A$. It is compact, uncountable and
an antichain, as required. $\blacksquare$
