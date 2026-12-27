---
name: 'Star-Lindelöfness of a disjoint sum'
kind: transfer
operator: sum
rule: iff-all
property: star-lindelof
status: lean
lean: TopologyByExample.StarCover.FamilyStar.sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is [star-Lindelöf](../properties/star-lindelof.md)
if and only if both $X$ and $Y$ are.

## Proof

*From the summands to the sum.* Restrict the open cover to each
summand. Choose a countable subfamily in each restriction whose union
has full star. For each selected trace take a cover member inducing it.
Together these form a countable family. Each point lies in a cover
member meeting a chosen one within the same summand.

*From the sum to the summands.* The empty selection suffices in the
empty space. Every nonempty summand is a [continuous image](family-star-continuous-images.md)
of the sum, by collapsing the other summand to one point. $\blacksquare$
