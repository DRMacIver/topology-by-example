---
value: true
status: lean
lean: TopologyByExample.LuzinTraces.Family.pseudonormal
lean_proof: TopologyByExample.LuzinTraces.Family.pseudonormal TopologyByExample.LuzinTraces.exampleFamily
---
By the [pseudonormality criterion for Ψ-spaces](../../families/psi-spaces/results/pseudonormality.md)
it suffices to separate each countable set $C$ of indices by a
partitioner. Choose $i<\omega_1$ with $C\subseteq[0,i]$, possible
because the supremum of countably many countable ordinals is countable.

Number the indices $j\le i$ by distinct natural numbers $e(j)$.
Put
$$
B_j=A_j\setminus\bigcup_{\substack{t\le i\\e(t)<e(j)}} A_t.
$$
The $B_j$ are pairwise disjoint. Each omits only finitely many
points of its trace, since each trace meets only finitely many
points of each of the finitely many traces removed from it.

Now $S_i\cap\bigcup_{j\in C}B_j$ contains all but finitely many
points of each $A_j$ with $j\in C$. For $j\le i$ outside $C$ it
misses $B_j$, and for $j>i$ it lies in $S_i$, which meets $A_j$
only finitely. This is the required partitioner. $\blacksquare$
