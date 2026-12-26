---
name: Rothberger selection for tuples in zero-dimensional spaces with groupable ω-subcovers
kind: implication
hypotheses: [zero-dimensional, rothberger, omega-menger, omega-choose-groupable]
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.CoverGames.omegaRothberger_of_zeroDimensional_groupable
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md) [Rothberger](../properties/rothberger.md)
space that is [ω-Menger](../properties/omega-menger.md) and has the
[groupable ω-subcover property](../properties/omega-choose-groupable.md) is
[ω-Rothberger](../properties/omega-rothberger.md).

## Proof

Given a sequence of $\omega$-covers, split the rounds into infinitely many
infinite subsequences, one for each positive integer $r$. Within the
subsequence for $r$ we shall pick one member per round so that each
$r$-tuple lies in some chosen member. Write $\mathcal U_n$ for the
successive covers of this subsequence. We may assume $X$ is infinite,
since a finite space has no $\omega$-cover.

*Finite clopen families.* For each $n$, take all clopen sets which, for
each $i\le n$, lie in some member of $\mathcal U_i$. They form an
$\omega$-cover. Indeed, given a finite set, intersect one suitable member
from each cover and take a finite union of clopen neighbourhoods inside
the intersection. Use the ω-Menger property to select finite families
whose union is an $\omega$-cover. Pass to a groupable subcover. For each
$n$ take a block $\mathcal B_n$ beyond the preceding blocks and avoiding
the finitely many sets selected before round $n$. Thus every member of
$\mathcal B_n$ refines some member of $\mathcal U_n$, and for each finite
set all sufficiently late blocks have a member containing it.

*Matching tuples.* We claim that given a sequence of finite clopen
partitions one can designate an ordered list of $r$ cells of each
partition, allowing repetitions, so that each $r$-tuple belongs
coordinatewise to the designated cells infinitely often.

Induct on $r$, starting with the empty tuple. Split the rounds into
infinitely many infinite rows. In each row use the Rothberger property to
designate first cells covering $X$. In each row we can truncate this
list to a finite prefix so that each point belongs to a designated cell
in all but finitely many rows. To see this, take as an auxiliary cover
in row $n$ all finite unions of the designated cells in that row. For
rows with a finite subcover the assertion is immediate. For the other
rows these unions form $\omega$-covers. Repeat the common refinement,
finite selection and grouping argument above on those rows, if infinitely
many remain. Finitely many exceptional rows can simply be ignored. In each row a long enough prefix covers the union of its
block, as required.

For each row take the common refinement of the partitions in its finite
prefix. Apply the induction hypothesis to this sequence of refinements for
the remaining coordinates. In every round of a prefix designate the cells
containing the corresponding cells of the refinement. Fill unused places
arbitrarily. For any tuple, infinitely many rows match its last coordinates
throughout the prefix. All but finitely many of these also match its first
coordinate somewhere in the prefix. This proves the claim.

Finally, partition $X$ in round $n$ according to membership in the finitely
many sets of $\mathcal B_n$. If some member of $\mathcal B_n$ contains
all the designated cells, choose a member of $\mathcal U_n$ containing it.
Otherwise choose arbitrarily. Each tuple matches the designated cells
arbitrarily late, when some member of the block contains the tuple and
therefore all those cells. This gives the required choices. $\blacksquare$
