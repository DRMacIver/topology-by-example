---
value: false
status: lean
lean: TopologyByExample.VanDouwen.not_biconnectedSpace
lean_proof: TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
---
Since $\mathcal A$ is infinite, choose a sequence of distinct members
$A_0, A_1, \dots \in \mathcal A$ and set
$$B_n = A_n \setminus \bigcup_{k<n} A_k.$$
Each $B_n$ is infinite (by almost disjointness, $A_n$ meets each earlier $A_k$
only finitely), and the sets $B_n$ are pairwise disjoint. Partition each $B_n$
into two infinite sets $D_n$ and $B_n \setminus D_n$, and put
$S = \bigcup_{n \in \mathbb N} D_n$.
Because the sets $B_n$ are pairwise disjoint, $B_n \setminus D_n$ is disjoint
from $S$ for every $n$. Hence both $S$ and $X \setminus S$ meet every $A_n$
infinitely, so both are positive.

Every positive set $T$ is dense: for any $x\in X$, the labelling property
gives a member $A \in \mathcal A$ with $L(A)=x$ and $A\cap T$ infinite, and
an injective sequence in $A \cap T$
[converges to $x$](results/convergent-members.md).
A dense subset of a [hyperconnected](hyperconnected.md) space is hyperconnected
in its subspace topology: two ambient open sets meeting it have nonempty open
intersection, which density forces to meet the subset. In particular, every
dense subset is connected. Thus $S$ and $X\setminus S$ partition $X$ into two
disjoint infinite (hence nondegenerate) connected sets, so $X$ is not
biconnected. $\blacksquare$
