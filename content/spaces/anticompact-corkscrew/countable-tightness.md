---
value: false
status: lean
lean: TopologyByExample.AnticompactCorkscrew.not_countablyTightSpace
---
*Countable sets.* We show that a countable set $S$ with $a^+,a^-\notin S$ is closed. Each point of $S$ lies at a vertex $F$ or on the edge between two vertices $F$ and $F\cup\{\alpha\}$. The union $C$ of the finite sets $F$ and $F\cup\{\alpha\}$ that occur is countable, and the tail neighbourhoods of $a^+$ and $a^-$ given by $C$ and $n=1$ do not meet $S$. A point outside $S$ on an edge of a copy of $P$ has a neighbourhood that does not meet $S$, because countable sets may be removed from its neighbourhoods. The remaining points are isolated.

*Tightness.* Let $A$ be the set of all points other than $a^+$ and $a^-$. Every neighbourhood of $a^+$ meets $A$, since for every countable $C\subseteq I_1$ and every $n$ there is a finite set $F\subseteq I_1\setminus C$ with more than $n$ elements. So $a^+\in\overline A$. But every countable subset of $A$ is closed, so $a^+$ is not in its closure. $\blacksquare$
