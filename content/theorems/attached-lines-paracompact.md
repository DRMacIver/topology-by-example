---
name: "Paracompactness after attaching lines"
kind: transfer
operator: attached-lines
rule: iff-all
property: paracompact
status: lean
lean: TopologyByExample.AttachedLines.paracompactSpace_iff
---
## Statement

The space $L(X)$ with [attached lines](../operators/attached-lines.md)
is [paracompact](../properties/paracompact.md) if and only if $X$ is.

## Proof

*If $X$ is paracompact.* Restrict an open cover $(U_i)$ to the zero section and take
a locally finite open refinement $(V_i)$ with $V_i$ inside the trace of
$U_i$. Such an indexing is obtained by grouping the refining sets under
chosen members of the original cover. If $\pi:L(X)\to X$ is projection,
then $A_i=U_i\cap\pi^{-1}(V_i)$ form a locally finite family whose union
contains the zero section.

For each $x$ choose $r_x>0$ such that the part $|t|<r_x$ of its line is
covered by the $A_i$. On that line take a locally finite open refinement
$(W_{x,i})_i$ of the traces of the $U_i$, again keeping the indices.
Let $B_i$ contain the points $(x,t)$ with $t\in W_{x,i}$ and
$|t|>r_x/2$. These sets are open and refine the original cover. At
nonzero heights their local finiteness follows on each punctured line,
which is open. The open set $|t|<r_x/2$ around the zero section misses
them all. Thus $(A_i\cup B_i)$ is the required refinement.

*If $L(X)$ is paracompact.* The [zero section](attached-lines-zero-section.md) is a
[closed subspace](closed-subspace-paracompact.md), so it is paracompact. $\blacksquare$
