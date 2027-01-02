---
value: true
status: lean
lean: TopologyByExample.CoherentContinuum.preconnectedSpace
---
It suffices to show that the order of $X$ is dense and that every nonempty subset with an upper bound has a least upper
bound. A linearly ordered space with these two properties is connected.

*Density.* Let $p<q$ be cuts. Choose $a\in q\setminus p$ and $b\in q$ with $b>a$. The set $c=\{x\in B:x<b\}$ is a cut, as $B$
[is densely ordered without end points](index.md). It contains $a$, so $p<c$, and it does not contain $b$, so $c<q$.

*Least upper bounds.* Let $S$ be a nonempty set of cuts with an upper bound $q$. The union of the members of $S$ is a nonempty lower
set without a greatest element, and it is contained in $q$. So it is a cut, and it is the least upper bound of $S$. $\blacksquare$
