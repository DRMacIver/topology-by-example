---
name: CW-complexes are paracompact
kind: implication
hypotheses: [cw-complex]
conclusion: paracompact
status: lean
lean: TopologyByExample.CWComplexes.cw_paracompact
---
## Statement

Every [CW-complex](../properties/cw-complex.md) is
[paracompact](../properties/paracompact.md).

## Proof

Given an open cover of $X$, choose for each $a \in X$ a member $U_a$ containing $a$.
We construct continuous real functions $f_a$ that vanish outside $U_a$, with
some $f_a(x)>1$ at every $x$. On each closed cell only finitely many of the
functions will be nonzero.

Proceed by dimension, starting with the empty skeleton. Suppose the functions
have been defined on the lower skeleton and are continuous on each of its
closed cells. Let $C$ be a closed cell of the next dimension and $B$ the image
of the boundary sphere. The restrictions to $B$ are continuous by pasting on
the finitely many lower closed cells needed to cover $B$. Only finitely many
functions are nonzero on $B$.

For each $a$, retain the values on $B$, prescribe zero on $C \setminus U_a$,
and prescribe $2$ at $a$ if $a \in C \setminus B$. The prescriptions agree on
overlaps and give a continuous function on a closed subset of $C$. Since $C$
is compact Hausdorff, Tietze's extension theorem extends this function to $C$.
The sets where these extensions exceed $1$ cover $C$. Keep the extensions
for a finite subcover and for every index active on $B$, replacing the rest
by zero. This preserves the old values. The open cells of this dimension are
disjoint, so all these choices fit together.

The weak topology gives continuity on $X$. Put $V_a=\{f_a>1\}$ and
$K_a=\{f_a\ge 1\}$. Every union of the $K_a$ is closed, since on each
closed cell only finitely many contribute. Given $x$, take a closed cell
containing $x$ and discard the finitely many indices active on it. The
complement of the union of the remaining $K_a$ is a neighbourhood of $x$
missing every remaining $V_a$. Thus the $V_a$ form a locally finite open
refinement. $\blacksquare$
