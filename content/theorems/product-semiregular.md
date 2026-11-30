---
name: A product of two semiregular spaces is semiregular
kind: transfer
operator: product
rule: all-implies
property: semiregular
status: lean
lean: instance
---
## Statement

If $X$ and $Y$ are [semiregular](../properties/semiregular.md), then $X \times Y$ is semiregular.

## Proof

A set is *regular open* if it is the interior of its closure. For $A \subseteq X$ and $B \subseteq Y$, the closure of $A \times B$ is $\overline{A} \times \overline{B}$, and its interior is the product of the interiors of $A$ and $B$. So if $U$ is regular open in $X$ and $V$ is regular open in $Y$, then the interior of the closure of $U \times V$ is the product of the interiors of $\overline{U}$ and $\overline{V}$, which is $U \times V$; so $U \times V$ is regular open.

Let $W$ be open in $X \times Y$ and $(x, y) \in W$. Then $W$ contains an open box $A \times B$ with $x \in A$ and $y \in B$. Choose regular open sets $U$ of $X$ and $V$ of $Y$ with $x \in U \subseteq A$ and $y \in V \subseteq B$. Then $U \times V$ is regular open and $(x, y) \in U \times V \subseteq W$. So the regular open sets form a base of $X \times Y$. $\blacksquare$
