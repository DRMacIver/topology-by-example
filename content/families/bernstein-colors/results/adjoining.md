---
name: 'Adjoining a point to an analytic invariant subgroup'
order: 32
status: lean
lean: TopologyByExample.BernsteinGroup.Stable.exceptions
---
## Statement

Let $H$ be a countable additive subgroup of $\mathbb R$ and let
$G$ be a countable family of real analytic functions on $\mathbb R$
mapping $H$ into $H$. Let $Y$ be countable and disjoint from $H$.
Outside a countable exceptional set, each $z\in\mathbb R$ belongs
to a countable additive subgroup $K$ containing $H$, disjoint from
$Y$ and mapped into itself by every member of $G$.

## Proof

Use all terms in one variable formed from constants in $H$ by
subtraction and application of members of $G$, including the variable
itself. There are countably many terms. Each defines a real analytic
function $t$ mapping $H$ into $H$. For $y\in Y$ the equation $t(z)=y$
has only countably many solutions. Indeed, $t(0)\ne y$, so the
identity theorem gives isolated solutions, a countable set by second
countability.

Exclude all these solutions for all terms and all $y\in Y$. At any
remaining $z$ the set of term values is countable, contains $H$ and
$z$, is closed under subtraction and the functions in $G$, and misses $Y$. $\blacksquare$
