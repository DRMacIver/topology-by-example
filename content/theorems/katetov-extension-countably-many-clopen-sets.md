---
name: Clopen sets of the Katětov extension
kind: transfer
operator: katetov-extension
rule: iff-all
property: countably-many-clopen-sets
status: lean
lean: TopologyByExample.KatetovExtension.countablyManyClopens_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$
has [countably many clopen sets](../properties/countably-many-clopen-sets.md)
if and only if $X$ does.

## Proof

For any clopen $A\subseteq X$ adjoin to $A$ the added points whose
traces contain $A$. The resulting set is open. For every added point,
its trace contains just one of $A$ and $X\setminus A$, since both
are open and the trace comes from an ultrafilter. Thus the complement
is obtained by extending $X\setminus A$ in the same way, so it too
is open. Every clopen set in the extension is recovered in this way
from its trace on $X$, since two clopen sets agreeing on the
[dense copy of $X$](katetov-extension-dense.md) agree everywhere.
$\blacksquare$
