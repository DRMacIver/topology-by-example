---
value: true
status: lean
lean: TopologyByExample.Scatter.countableSetsClosed
---
Let $A$ be a countable subset of $X$ and let $x\notin A$. By the second property of the
[decoding function](index.md) there is a stage $\eta$ such that the code of each
point of $A$ reads the zero bit at every centred tag with stage $\eta$ and input $X$.
Let $i$ be the tag of this kind with centre $x$. It is valid, since $X$ is open. So the set
$$\{x\}\cup\{y:r(y)<r(x),\ e_i(z(y))=1\}$$
is open. It contains $x$ and no point of $A$. Hence $A$ is closed. $\blacksquare$
