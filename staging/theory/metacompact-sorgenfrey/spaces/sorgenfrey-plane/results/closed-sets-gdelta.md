---
name: Closed subsets are G-delta
status: lean
lean: TopologyByExample.SorgenfreyLine.isGδ_of_isClosed_prod
references:
  - {source: heath-michael-1971, locator: "Lemma 2.3, pp. 186–187"}
---
## Statement

Every closed subset of the Sorgenfrey plane is Gδ.

## Proof

For open $U$, let $U_1,U_2$ be its interiors when the first or second
coordinate, respectively, has the ordinary real topology. Both are Fσ in
the corresponding mixed topologies by
[the product theorem](../../../theorems/closed-gdelta-product-second-countable.md),
and hence also in the finer Sorgenfrey plane topology. For $r>0$, write $W_r(x)=[x_1,x_1+r)\times[x_2,x_2+r)$ and
$$A_r=\{x\notin U_1\cup U_2:W_r(x)\subseteq U\}.$$
Then $U=U_1\cup U_2\cup\bigcup_n A_{1/(n+1)}$.

Each $A_r$ is closed. Fix $x\notin A_r$ and partition $A_r$ according to
which coordinates equal those of $x$. A part missing $W_r(x)$ is excluded
by $W_r(x)$ itself. For a part meeting $W_r(x)$, choose
$z$ in the intersection. Shrink $W_r(x)$ by requiring $y_i<z_i$ whenever
$z_i>x_i$. If a point $y$ of the same part remained, then $z\in W_r(y)$,
and $y_m<z_m$ for some coordinate $m$. The rectangle $W_r(y)$ with its
$m$th lower edge removed is open in the corresponding mixed topology,
contains $z$, and lies in $U$. This contradicts $z\notin U_m$.
Intersecting the four resulting neighbourhoods excludes $A_r$.
Thus $U$ is Fσ and its complement is Gδ. $\blacksquare$
