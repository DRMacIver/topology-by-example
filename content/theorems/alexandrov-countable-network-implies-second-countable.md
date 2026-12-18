---
name: Alexandrov spaces with a countable network are second countable
kind: implication
hypotheses: [alexandrov, countable-network]
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountable_of_alexandrov_countableNetwork
---
## Statement

An [Alexandrov](../properties/alexandrov.md) space with a
[countable network](../properties/countable-network.md) is
[second countable](../properties/second-countable.md).

## Proof

Replace each network member $N$ by the intersection of all open
sets containing $N$. This is open by the Alexandrov property.
Given $x\in U$ with $U$ open, choose $N$ with $x\in N\subseteq U$.
Its replacement still contains $x$ and lies in $U$. Thus the
resulting countable family is a base. $\blacksquare$
