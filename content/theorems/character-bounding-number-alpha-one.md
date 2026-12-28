---
name: 'Small local bases and the first α-property'
kind: general
concerns: {properties: [alpha-1, first-countable]}
status: lean
lean: TopologyByExample.MartinPower.alpha_one
---
## Statement

Every space of character less than the
[bounding number](../axioms/bounding-number-aleph-one.md)
$\mathfrak b$ has property [$\alpha_1$](../properties/alpha-1.md).

## Proof

Let $S_n$ be countably infinite sets converging to the same
point $x$. Assign distinct natural number codes $c(z)$ to the
points in their union. Take a local base $\mathcal B$ at $x$
of size less than $\mathfrak b$. For each $U\in\mathcal B$ let
$f_U(n)$ bound the codes of the finitely many points of
$S_n\setminus U$. One function $g$ eventually dominates every
$f_U$.

From each $S_n$ retain the points with $c(z)>g(n)$. Their union
omits only finitely many points of each $S_n$. It converges to
$x$, since for each basic neighbourhood $U$ all the retained
points of all but finitely many sets lie in $U$, and each
remaining set contributes at most finitely many points outside
$U$. $\blacksquare$
