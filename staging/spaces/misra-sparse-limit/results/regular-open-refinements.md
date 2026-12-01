---
name: Regular-open neighbourhood refinements
status: lean
lean: TopologyByExample.MisraSparse.EnumeratedLimit.regularOpen_neighbourhood
---
## Statement

If $O\subseteq X_\omega$ is open and $z\in O$, there is a regular-open set $V$ with $z\in V\subseteq O$.

## Proof

Start at a stage containing $z$ with a regular-open neighbourhood $U$ inside the trace of $O$. For an initial point use semiregularity of $E_0$. A point added later has a clopen neighbourhood in its copy avoiding both apices; this descends to a clopen neighbourhood in its birth stage.

Extend $U$ to each later stage by apex tails, intersecting each extension with the trace of $O$. Pull back to earlier stages. The traces agree, are open and descend to an open set $V\subseteq O$ with the prescribed starting trace.

Suppose an excluded point were in the interior of $\overline V$. If it is represented at the starting stage, regular openness of $U$ gives an open set meeting that interior trace and disjoint from $U$. Its tail extension is disjoint from $V$, a contradiction. If the point was born later, it is a non-apex point in a designated copy and hence an endpoint of a successor attachment. In that attachment, every neighbourhood meets a cell on the excluded endpoint’s sheet. A sufficiently small singleton patch there is disjoint from the tail bound on $V$; its open extension remains disjoint from $V$, again a contradiction. Thus $\operatorname{int}\overline V=V$. $\blacksquare$
