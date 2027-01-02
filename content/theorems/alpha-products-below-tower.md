---
name: 'Products of fewer than $\mathfrak t$ spaces preserve $\alpha_2$ and $\alpha_3$'
kind: general
concerns:
  properties: [alpha-2, alpha-3]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.two_three_pi_of_lt_tower
---
## Statement

Let $k=2$ or $3$. A product of fewer than the
[tower number](../axioms/tower-number-aleph-one.md) $\mathfrak t$
of $\alpha_k$ spaces has $\alpha_k$. This extends the
[countable product theorem](countable-products-alpha-2-3.md).

## Proof

*The simultaneous selection principle.* Start with
infinite rows $S_n\subseteq X$ and systems of tests
$\mathcal F_i\subseteq\mathcal P(X)$ for $i\in I$, where
$|I|<\mathfrak t$. A set passes a test $U$ when it is almost
contained in $U$, written $A\subseteq^*U$. Suppose the following.

* Each row passes every test.
* Given any one system and any sequence of infinite sets
  $T_n$, each contained in some $S_j$, there is a set passing that
  system which meets every $T_n$ infinitely if $k=2$, or infinitely
  many $T_n$ infinitely if $k=3$.

Then a single countably infinite subset of $\bigcup_n S_n$ passes
all the tests and meets the original rows as required.

*Application to products.* Take countably infinite rows converging
to $x$ in the product. Use the tests $\pi_i^{-1}(U)$ for
neighbourhoods $U$ of $x_i$. Passing all tests means convergence
to $x$, since a basic product
neighbourhood uses finitely many coordinates. The one-coordinate
arguments for [$\alpha_2$](product-alpha-2.md) and
[$\alpha_3$](product-alpha-3.md) give the second hypothesis,
including when projections repeat points.

*Proof of the principle.* Retain countably infinite
subsets of the rows and an infinite set $J$ of active row numbers.
Begin with every row active. For $k=2$ keep every row active. Given one system, apply the
hypothesis to the current active rows. Keep the rows met infinitely
and intersect those rows with the resulting set. Leave the inactive
rows alone. Every row is still infinite.

Process the systems in a well-order of length $|I|$. Require the
active set and each separate row to decrease modulo finite sets.
At a limit take an infinite pseudointersection in each position
separately, keeping all rows active when $k=2$. Do the same
at the end. These choices are possible
since each almost decreasing family has the strong finite intersection
property and [$\mathfrak p=\mathfrak t$](pseudo-intersection-number-eq-tower-number.md).
Always take the pseudointersection inside the original row.

Let the final active rows be $R_n$ for $n\in J$. For each $i$,
its earlier selection $B_i$ almost contains $R_n$ for every $n\in J$
except possibly finitely many row numbers which became active again.
Add those finitely many original rows to $B_i$. It still passes its
own system.

Now [$\mathfrak t\le\mathfrak b$](tower-number-le-bounding-number.md).
Give distinct integer codes to the points of $\bigcup_{n\in J}R_n$.
Choose a single function eventually bounding, for each $i$, the last
code in $R_n\setminus B_i$ as a function of $n$ (use zero for empty
differences). Delete from each $R_n$ the points up to this bound.
The union of the remaining rows is almost contained in every $B_i$,
as each $i$ has just finitely many exceptional rows, each contributing
finitely many exceptions. This proves the claim. $\blacksquare$

[Mixed products](alpha-product-cardinal-bounds.md) can have more
factors if enough of them satisfy stronger properties.
