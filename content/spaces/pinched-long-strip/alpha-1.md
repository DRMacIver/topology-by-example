---
value: true
status: lean
lean: TopologyByExample.PinchedStrip.alpha
---
Every countable subspace of $K$ is first countable. Indeed let $A$ be
countable in $K$. The countable set $q^{-1}(A)$ lies in
$$
B=([0,b]\cup\{\infty\})\times I
$$
for some $b<\infty$, since
[countable subsets of the long ray are bounded](../long-ray/results/countable-sets-bounded.md).
The space $B$ is compact and first countable, since $\infty$ is
isolated in the first factor and the
[long ray is first countable](../long-ray/first-countable.md).
The map $B\to q(B)$ is closed by [compactness and Hausdorffness](compact.md)
and its fibres are finite. At each point of $q(B)$ take finite unions
$V$ of basic neighbourhoods, one from a countable open base at each point
of the fibre. The sets $q(B)\setminus q(B\setminus V)$ form a countable
neighbourhood base.

Now let $D\subseteq X$ be countable. At each point of $D\cap K$ pull
back a countable base in $p(D)$ along $p|_D$. This gives a neighbourhood
base since each open set of $X$ contains the inverse image of its trace
on $K$. At points of $D\cap I^+$ use the open interval copy. Thus $D$
is first countable. Apply
[the first-countable case](../../theorems/first-countable-implies-alpha-1.md)
to the union of the given converging sets and their common limit.
Convergence to that point in the subspace implies convergence in $X$.
$\blacksquare$
