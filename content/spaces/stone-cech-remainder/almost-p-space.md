---
value: true
status: lean
lean: TopologyByExample.StoneCechRemainder.almostP
---
Let $u$ belong to the intersection of open sets $U_n$ for $n\in\mathbb N$.
Choose $A_n\in u$ with $A_n^*\subseteq U_n$. Each finite intersection
of the $A_n$ lies in the free ultrafilter $u$ and is therefore infinite.
Choose strictly increasing integers $k_n\in A_0\cap\cdots\cap A_n$.

For $T=\{k_n:n\in\mathbb N\}$, each difference $T\setminus A_n$ is
finite. By the [inclusion criterion](results/clopen-inclusion.md)
the nonempty open set $T^*$ lies in every $A_n^*$, hence in every $U_n$.
$\blacksquare$
