---
value: true
status: lean
lean: TopologyByExample.OpcRationals.countableKNetwork
---
Let $\mathcal{B}$ consist of all finite unions of members of a countable base for $\mathbb{Q}$. Adjoin the complements of these sets in $X^*$ to obtain a countable family.

Suppose $K \subseteq U$ with $K$ compact and $U$ open. If $\infty \notin K$, compactness gives $B \in \mathcal{B}$ with $K \subseteq B \subseteq U$. Otherwise $X^* \setminus U$ is compact in $\mathbb{Q}$ and $X^* \setminus K$ is open, since [the one-point compactification of a first-countable Hausdorff space is KC](../../theorems/one-point-compactification-domain-transfers.md). Hence some $B \in \mathcal{B}$ satisfies $X^* \setminus U \subseteq B \subseteq X^* \setminus K$, and its complement works. $\blacksquare$
