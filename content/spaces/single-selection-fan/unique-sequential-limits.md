---
value: true
status: lean
lean: TopologyByExample.Coloured.uniqueLimits
---
Let a sequence $(x_k)$ converge to two points. If one of them is in $I$,
then the sequence is eventually constant, and the other limit is the same
point because the space is [$T_1$](t1.md).

Suppose the limits are $p_m$ and $p_n$ with $m\ne n$. The sets
$\{p_m\}\cup I$ and $\{p_n\}\cup I$ are open, so after dropping finitely
many terms every $x_k$ lies in $I$. Let $R$ be the set of remaining terms.
Some support $A_i$ of colour $m$ meets $R$ in infinitely many points.
Otherwise $\{p_m\}\cup(I\setminus R)$ would be a neighbourhood of $p_m$
containing no term.

Every support of colour $n$ differs from $A_i$ and so meets it in a
[finite set](index.md). Hence $\{p_n\}\cup(I\setminus A_i)$ is open and
contains all but finitely many terms. Then $R\cap A_i$ is finite, which is a
contradiction. $\blacksquare$
