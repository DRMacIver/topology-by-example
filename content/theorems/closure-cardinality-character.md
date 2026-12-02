---
name: Closure cardinality from local character
kind: general
status: lean
lean: TopologyByExample.CardinalFunctions.cardinal_closure_le_power
references:
  - {source: juhasz-1980-cardinal, locator: '§2, cardinal bounds involving local bases', note: 'The proof here uses nets indexed by finite subsets of the character bound.'}
---
## Statement

Let $S$ be a subset of a Hausdorff space $X$, and let $\kappa$ be infinite.
If the [local character](local-character-bases.md) of every point of
$\overline S$ is at most $\kappa$, then
$|\overline S|\le |S|^\kappa$.

## Proof

If $S$ is empty, its closure is empty and the inequality holds. Otherwise,
for each $x\in\overline S$ choose a local base $(U_i^x)_{i<\kappa}$,
repeating members when needed. For each finite $a\subseteq\kappa$, choose
$f_x(a)\in S\cap\bigcap_{i\in a}U_i^x$. Such a point exists because the
finite intersection is a neighbourhood of the closure point $x$.

Order the finite subsets of $\kappa$ by inclusion. The net $f_x$ converges
to $x$: for any neighbourhood $V$ of $x$, choose $i$ with $U_i^x\subseteq V$;
all finite sets containing $i$ then give values in $V$. A net in a Hausdorff
space has at most one limit, so the assignment $x\mapsto f_x$ is injective.
There are $\kappa$ finite subsets of the infinite cardinal $\kappa$,
and hence $|S|^\kappa$ such nets. $\blacksquare$
