---
name: Cozero sets missing the marks of an ultrafilter attachment
kind: general
status: lean
lean: TopologyByExample.UltrafilterAttachment.isCozero_base
concerns:
  operators: [ultrafilter-attachment]
---
## Statement

For any ultrafilter $\mathcal F$ on $A$ and any marked set $K\subseteq X$,
every [cozero set](../glossary/zero-and-cozero-sets.md) in $X$ missing
$K$ remains a cozero set in the
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
$U_{\mathcal F}(X,K)$.

## Proof

Extend a defining real function by zero on $A$. The inverse image of an
open set has open trace on $X$. If it contains a point of $A\cup K$,
it contains all of $A$, since the extension is zero on $A\cup K$.
Thus the extension is continuous and has the original cozero set.
$\blacksquare$
