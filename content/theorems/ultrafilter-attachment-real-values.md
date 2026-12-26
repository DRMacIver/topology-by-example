---
name: Real functions at the marks of an ultrafilter attachment
kind: general
status: lean
lean: TopologyByExample.UltrafilterAttachment.eq_of_marked
concerns:
  operators: [ultrafilter-attachment]
---
## Statement

For any ultrafilter $\mathcal F$ on $A$ and any marked set $K\subseteq X$,
each continuous real-valued function on the
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
$U_{\mathcal F}(X,K)$ takes the same value at all points of $A\cup K$.

## Proof

Every open neighbourhood of a point of $A\cup K$ has trace on $A$
belonging to $\mathcal F$. If two such points had different values,
the inverse images of disjoint open intervals around those values would
have disjoint traces in $\mathcal F$. $\blacksquare$
