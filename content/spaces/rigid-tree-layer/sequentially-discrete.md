---
value: true
status: lean
lean: TopologyByExample.RigidTreeLayer.sequentiallyDiscrete
---
Suppose $x_n \to x$ with $x_n \ne x$ for all $n$. For a set $S \in u_x$, the word $x$ together with all words extending a child $xd$ with $d \in S$ is open, so for all large $n$ the word $x_n$ extends a child $x d_n$ with $d_n \in S$. So the sequence $(d_n)$ is eventually in every member of the free ultrafilter $u_x$. Then each letter occurs only finitely often among the $d_n$, so the letters can be split into two sets each containing $d_n$ for infinitely many $n$; one of them belongs to $u_x$, but the sequence is not eventually inside it, a contradiction. Hence every convergent sequence is eventually constant. $\blacksquare$
