---
name: 'Constructing the rows under diamond'
order: 1
status: lean
lean: TopologyByExample.DiamondRows.Construction.exists_of_diamond
---
## Statement

Assume [diamond](../../../axioms/diamond.md). There is a
[diamond row construction](../index.md).

## Proof

*Labels and guesses.* Reserve a distinct ordinal $i\ge a$ for
each pair $(a,n)\in\omega_1\times\mathbb N$ by recursion in order
type $\omega_1$. Let any unreserved $i$ label position zero at
stage $i$. The labels for blocks below any stage form a countable
set. Diamond supplies the required guesses. Indeed, code the tag
and set together as one set of ordinals. The stages closed under
the coding, decoding and the prescribed function contain a club,
which the stationary set of correct guesses meets.

*Extending the earlier blocks.* Suppose we want one row with support
containing $I\subseteq a$, and all but finitely many tuples of
each earlier test miss $I$. In particular we can take $I=\varnothing$.
For each test choose finitely many distinct rows from the blocks
after its registration and before $a$. Prescribe words on these
rows and one word on the proposed row. There are countably many
such requests. Visit each infinitely often.

The invariant so far gives infinitely many tuples matching the
old words. Avoid the finitely many tuples meeting $I$ and those
meeting the finitely many columns already assigned. Set the new
bits on one remaining tuple. Finally put ones on $I$ and zeros on
all unused columns. Repeating the resulting row gives an admissible
block, since every finite request involving the new row has been
met infinitely often. At a limit stage the invariant still holds,
as the finitely many rows of a request have already occurred together.

*The recursion.* At each stage the guessed tuples use only earlier
labels. If a convergent sample with admissible limits exists, choose
one and register its test. For a support guess use a block extending
the support whenever possible. The preceding argument with empty
$I$ always supplies a fallback block. These choices complete the
recursion. $\blacksquare$
