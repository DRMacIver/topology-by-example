---
name: The sets $\widetilde{A}$ are clopen
status: lean
lean: TopologyByExample.StrongUltrafilter.isClopen_clopenSet
order: 1
---
## Statement

For every $A \subseteq \mathbb{N}$, the set $\widetilde{A} = A \cup \{F \in M : A \in F\}$ is
open and closed.

## Proof

*$\widetilde{A}$ is open.* If $F \in M$ lies in $\widetilde{A}$, then
$\widetilde{A} \cap \mathbb{N} = A \in F$.

*$\widetilde{A}$ is closed.* A free ultrafilter contains exactly one of $A$ and
$\mathbb{N} \setminus A$, so $X \setminus \widetilde{A} = \widetilde{\mathbb{N} \setminus A}$,
which is open. $\blacksquare$
