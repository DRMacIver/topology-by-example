---
name: Closed retracts in sums
kind: transfer
operator: sum
rule: iff-all
property: closed-retracts
status: lean
lean: TopologyByExample.closedRetracts_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ has
[closed retracts](../properties/closed-retracts.md) if and only if both summands do.

## Proof

*From the summands to the sum.* Let $r$ retract the sum onto $A$. For
either summand $Z$ meeting $A$, choose $a\in A\cap Z$. Restrict $r$ to $Z$
and then collapse the other summand to $a$, keeping $Z$ fixed.
This continuous map retracts $Z$ onto $A\cap Z$, which is therefore
closed in $Z$. An empty intersection is also closed. Thus $A$ is closed.

*From the sum to the summands.* A retraction of either summand onto a
nonempty subset extends to a retraction of the sum onto the same subset
by mapping the other summand constantly to a point of the subset. Its
image is closed in the sum and hence in the summand. The empty set is closed. $\blacksquare$
