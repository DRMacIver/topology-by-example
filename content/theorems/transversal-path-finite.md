---
name: 'The partial dichotomy on finite powers of the grid with height bounds'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
  operators: [product]
  spaces: [height-bound-grid]
status: lean
lean: TopologyByExample.Alpha.Transversal.Paths.thin_power
---
## Statement

Let $Y$ be the [grid with height bounds](../spaces/height-bound-grid/index.md),
with any positive scale as in its definition, and let $I$ be finite.
Suppose each $S_r$ for $r\in\mathbb N$ converges to $x\in Y^I$
and no set converging to $x$ meets
infinitely many $S_r$ in infinite sets. There are $T_r\subseteq S_r$
with $S_r\setminus T_r$ finite such that each set converging to $x$
meets only finitely many $T_r$.

## Proof

Use the notation of the [two tests on the grid](transversal-path-tests.md).
Let $o$ denote the origin. In each $S_r$ discard all tuples differing
from $x$ at a coordinate $i$ with $x_i\ne o$. This removes only
finitely many points since these coordinates of $x$ are isolated
and $I$ is finite.

Divide the remaining points according to the set $J$ of coordinates
where they differ from $x$. On each such piece, for $j\in J$ the
entry is different from $o=x_j$. Dropping the coordinates outside
$J$ gives an injection into $D^J$.

The part of any set converging to $x$ in this piece maps to an
[admissible set of tuples](transversal-path-tuples.md). In each
coordinate the projection converges to $o$, so its image passes
the second test. Each coordinate fibre over $d\ne o$ is finite,
by testing the open complement of $\{d\}$ in that coordinate.
The fibre over $o$ is empty.

Conversely, fill in $x_i$ outside $J$ in any admissible set of tuples.
The result converges to $x$. Each neighbourhood restriction on one
coordinate in $J$ has only finitely many exceptional values, each
costing finitely many points. A basic neighbourhood uses only
finitely many restrictions.

It follows that the rows on this piece admit no admissible set
meeting infinitely many in infinite sets. Otherwise filling in $x_i$
off $J$ gives the excluded capture. Apply the
[finite deletion theorem](transversal-path-tuples.md) on this piece.
There are only finitely many possible $J$, so these deletions cost
only finitely many points per row. Every set converging to $x$ now
meets only finitely many rows per piece and hence in total.

If the original rows are infinite, they remain infinite. Thus when
the first alternative of the partial dichotomy fails, these rows
witness the second. This proves the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
on every finite power of $Y$. $\blacksquare$
