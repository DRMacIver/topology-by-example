---
name: Compact regions
order: 5
status: lean
lean: TopologyByExample.UltrafilterIntervals.Domain.compactSpace_iff
---
## Statement

The space $Y(U)$ is compact if and only if $U$ is a finite union of
bounded open intervals.

## Proof

*From finite unions to compactness.* Adding one interval $(a,b)$ to
an open set $V$ adds precisely the corresponding segment, in the sense that
$$
Y((a,b)\cup V)=K(a,b)\cup Y(V),
$$
where $Y(\varnothing)=\varnothing$. Indeed, on either side of a
coordinate $x$, the interval $(a,b)$ either contains or misses a
sufficiently short one-sided interval ending at $x$. In the first
case the corresponding fibre is in $K(a,b)$. In the second case the
fibre occurs in the union on the left only if $V$ itself contains
a one-sided interval there.

Consequently a finite decomposition of $U$ gives a finite union of
[compact segments](segments.md).

*From compactness to finite unions.* The segments $K(a,b)$ for
$(a,b)\subseteq U$ form an [open](neighbourhoods.md) cover of $Y(U)$.
A finite subcover restricts on the ordinary line to the required
decomposition of $U$. $\blacksquare$
