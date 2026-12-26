---
name: A countable k-network in a core-compact space
kind: implication
hypotheses:
- core-compact
- countable-k-network
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountable_of_coreCompact_countableKNetwork
---
## Statement

Every [core-compact](../properties/core-compact.md) space with a
[countable $k$-network](../properties/countable-k-network.md) is
[second countable](../properties/second-countable.md).

## Proof

Take the interiors of the finite unions of network members. This
family is countable. Let $x\in U$ with $U$ open. As an open
subspace, $U$ is core-compact. Its countable network makes it
[hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md).
Choose an open neighbourhood $V$ of $x$ in $U$ way below $U$.

List all network members contained in $U$, allowing repetitions.
If no finite union covers $V$, choose $x_n\in V$ outside the first
$n$ members. By the
[relative subsequence theorem](hereditarily-lindelof-relative-subsequence.md)
a subsequence converges in $U$. Together with its limit this is a
compact subset of $U$, so finitely many members of our list cover it.
This contradicts the choice of $x_n$. A finite union therefore covers
$V$ and its interior contains $x$ and is contained in $U$.
$\blacksquare$
