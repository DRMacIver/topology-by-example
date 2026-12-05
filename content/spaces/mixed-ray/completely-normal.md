---
value: true
status: lean
lean: instance
---
## Proof

Let $A$ and $B$ be separated sets. They are also separated in the finer Euclidean topology. If both lie in $(-\infty,0)$, take disjoint Euclidean open neighbourhoods and intersect each with $(-\infty,0)$. These neighbourhoods are open in the given topology.

Otherwise, interchange the sets if necessary and fix $a\in A$ with $a\geq 0$. No $b\in B$ can be nonnegative, since every neighbourhood of the larger of $a,b$ contains the smaller. Also $0$ cannot belong to the Euclidean closure of $B$, since every neighbourhood of $a$ contains a Euclidean neighbourhood of $0$. The Euclidean closure of $B$ thus misses $[0,\infty)$. Consequently $A\cup[0,\infty)$ and $B$ are Euclidean separated. Choose disjoint Euclidean open neighbourhoods of these enlarged sets. One contains the whole nonnegative half-line and the other misses it, so both are open in the given topology. $\blacksquare$
