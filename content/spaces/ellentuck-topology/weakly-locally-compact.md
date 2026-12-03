---
value: false
status: lean
lean: TopologyByExample.Ellentuck.not_weaklyLocallyCompactSpace
---
Every neighbourhood of a point contains a nonempty basic clopen set $[s, A]$ (every basic set is closed by the [zero-dimensionality proof](zero-dimensional.md)). For each $k \in A \setminus s$, let $U_k = [\{k\}, \mathbb{N}]$, the basic open set of infinite subsets containing $k$. Because every $B \in [s, A]$ is infinite while $s$ is finite, $B \setminus s$ is nonempty, so $\{U_k : k \in A \setminus s\}$ is an open cover of $[s, A]$. For any finite subset $F \subseteq A \setminus s$, the set $A \setminus F$ is infinite and lies in $[s, A] \setminus \bigcup_{k \in F} U_k$, so no finite subcollection covers $[s, A]$. Thus $[s, A]$ is not compact.

If a neighbourhood were compact, the basic clopen set $[s, A]$ it contains would be a closed subset of a compact set and hence compact, a contradiction. $\blacksquare$
