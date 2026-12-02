---
value: false
status: lean
lean: TopologyByExample.VanDouwen.not_biconnectedSpace
lean_proof: TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
---
Choose distinct $A_n\in\mathcal A$ and set
$$B_n=A_n\setminus\bigcup_{k<n}A_k.$$
The $B_n$ are pairwise disjoint and infinite. Divide each into two infinite
sets $D_n$ and $B_n\setminus D_n$, and put $S=\bigcup_nD_n$.
Both $S$ and $X\setminus S$ meet every $A_n$ infinitely, so both are positive.

Every positive set $T$ is dense. For any $x\in X$, the labelling property
gives a member $A$ with $L(A)=x$ and $A\cap T$ infinite; an injective sequence
in that intersection [converges to $x$](results/convergent-members.md).
A dense subset of a hyperconnected space is hyperconnected in its subspace
topology: two ambient open sets meeting it have nonempty open intersection,
which density forces to meet it. In particular, the subset is connected.
Thus $S$ and $X\setminus S$ are complementary infinite connected sets.
$\blacksquare$
