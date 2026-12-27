---
name: 'Matching dense sets with a common pseudointersection'
order: 15
status: lean
lean: TopologyByExample.Canjar.matching
references:
  - source: kunen-medini-zdomskyy-2015-p-filters
    locator: 'Theorem 2, p. 2, and Theorem 10, pp. 7–8'
    note: 'The positive countable dense homogeneity result for non-meagre P-filters.'
---
## Statement

Let $D,E$ be countable dense subsets of $p^J$. Suppose $A\in p$
is a pseudointersection of every row of every point of $D\cup E$.
Then an autohomeomorphism takes $D$ onto $E$.

## Proof

Use the [active rows and rectangles](baire-subspaces.md). Maintain
a bijection preserving agreement on each rectangle in both directions.
In each row require it to fix all but finitely many columns of $A$
on every input. This last condition holds for a bijection exactly
when it holds for its inverse. Start with the identity and no
prescribed matches.

Enumerate $D$ and $E$. At step $n$ fix a finite forbidden set of
columns. For the next $x\in D$, skip this request if its image is already
protected. Otherwise let $z$ be its current image. Take a rectangle at depth $m\ge n$ whose cylinder at $z$
misses the finitely many protected images. Choose $y\in E$ in this
cylinder, agreeing with $z$ also in the forbidden columns on active
rows. Density allows these additional finite tests.

Postcompose the current bijection with a
[flip inside the cylinder](../values/strongly-locally-homogeneous.md)
taking $z$ to $y$. This correction preserves agreement at every
depth. At depths up to $m$ the tested bits are fixed, and at larger
depths two agreeing inputs undergo the same flips. The correction
moves only finitely many columns of $A$ per row, since $y$ and $z$
each contain almost all of $A$ on that row. Protect this new match.
Use the same construction on the inverse for the next request from
$E$. A request already protected needs no change.

The exceptions are the columns of $A$ flipped in active rows by
either correction. They are finite and avoid the forbidden columns.
By the [two-run argument](two-runs.md) they can all miss one $L\in p$.
On each row, discard from $A\cap L$ the finitely many columns the
bijection need not fix when the row becomes active. The remaining
set belongs to $p$. All subsequent bijections and their inverses
fix those entries on every input.

At each depth, both maps and inverses stabilise on the rectangle,
uniformly in the input. Their pointwise limits belong to the power
by the fixed columns in each row. Each limit preserves agreement
on every rectangle, hence is continuous. They are mutually inverse,
since on each rectangle their compositions agree with those of
the stabilised maps. Permanent matches in both directions give
the required image of $D$. $\blacksquare$
