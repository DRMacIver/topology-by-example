---
name: 'The Lindelöf criterion for powers of closed-ray spaces'
order: 24
status: lean
lean: TopologyByExample.RayPowers.lindelof_iff
---
## Statement

The power $X$ is [Lindelöf](../../../properties/lindelof.md)
if and only if either $A$ has a least element or $I$ is countable
and $A$ has a countable coinitial subset.

## Proof

*Two sufficient conditions.* If $A$ has a least element, use
[compactness](compact.md). Suppose $I$ is countable and
$D\subseteq A$ is countable and coinitial. The power $D^I$ is
second countable by the [cylinder description](cylinders.md),
so from any open cover we can choose countably many members covering
$D^I$. Every point of $X$ dominates some member of $D^I$ and hence
is also covered by [specialisation](specialisation.md).

*Necessity of coinitiality.* From the cover by $\{x\mid x_i\ge a\}$
for $a\in A$ at a fixed coordinate $i$, take a countable subcover.
Its endpoints are coinitial.

*Necessity of countably many indices without a least element.*
Suppose $I$ is uncountable. Take an uncountable subset $J\subseteq I$
of size at most $\mathfrak c$. Since $A$ has a
countable coinitial subset by the previous step, the
[binary sequence argument](pair-thresholds.md)
gives a cover of $X$ by open sets
$$
U_{ij}=\{x\mid x_i\ge t_{ij},\ x_j\ge t_{ij}\}\qquad(i,j\in J,\ i\ne j).
$$
Any countable selection uses only countably many indices.
Since $A$ has no least element, the [escape argument](pair-escape.md)
gives values at those coordinates missing all the selected sets.
Fill the remaining coordinates arbitrarily. This contradicts the
Lindelöf property. $\blacksquare$
