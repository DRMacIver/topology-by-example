---
name: Countable support gives countable range on a deleted square
kind: general
status: lean
lean: TopologyByExample.DeletedSquare.HasCountableSupport.countable_range
---
## Statement

Let $f$ be any map defined on the deleted square
$\{(x,y)\in X^2:x\ne y\}$ of a set $X$. Suppose that for some
countable $E\subseteq X$ any two rows indexed outside $E$ agree on
their common domain, and likewise for columns. Then $f$ has
countable range.

## Proof

We can suppose $X$ uncountable. Fix two distinct points $a,b$
outside $E$. In computing $f(x,y)$ with $x\ne y$, replace $x$ if
it lies outside $E$ by whichever of $a,b$ differs from $y$, choosing
either if both work. With this first coordinate fixed, do the same
for the second coordinate. Both replacements preserve the value.
So the restriction to pairs from $E\cup\{a,b\}$ already has the full
range. $\blacksquare$
