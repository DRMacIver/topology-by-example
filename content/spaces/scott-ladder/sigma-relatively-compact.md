---
value: false
status: lean
lean: TopologyByExample.ScottLadder.not_sigmaRelative
---
Suppose a [relatively compact](../../properties/sigma-relatively-compact.md) family $C\subseteq P$ has unbounded union.
For every $\beta<\omega_1$ choose $f(\beta)\in\bigcup C$ above
$\beta$. By the [choice of rows](index.md) there is a nonzero limit
$\alpha<\omega_1$ with $f[\alpha]\subseteq\alpha$ and no row at $\alpha$.
Thus $(\bigcup C)\cap\alpha$ is unbounded in $\alpha$.

Yet $x\cap\alpha$ is bounded in $\alpha$ for every support $x$.
To see this, induct on the stage of construction. Finite sets have
the property and finite unions preserve it. For a row below $\alpha$
its index bounds its blocks. A row above $\alpha$ has only finitely
many blocks meeting $\alpha$, and the induction hypothesis applies
to each of them.

Take an increasing sequence $(\beta_n)$ cofinal in $\alpha$.
The sets $\{x\in P:x\cap\alpha\subseteq\beta_n\}$ are upper sets
for reverse inclusion and cover $P$. Hence
[one contains $C$](../../theorems/scott-saturated-compact-cover.md),
a contradiction.

So each relatively compact family has bounded union. A countable union of such
families still has bounded union, and therefore misses some singleton.
$\blacksquare$
