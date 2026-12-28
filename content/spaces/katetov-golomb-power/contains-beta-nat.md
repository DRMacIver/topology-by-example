---
value: true
status: lean
lean: TopologyByExample.KatetovGolombPower.containsBetaNat
---
## Proof

Choose distinct $a,b\in K$. For an ultrafilter $p$ on $\mathbb N$
take the point whose $A$-coordinate is $a$ if $A\in p$ and $b$
otherwise. In the [ultrafilter topology](../stone-cech-naturals/index.md)
the test $A\in p$ defines a clopen set, so each coordinate is
continuous. Distinct ultrafilters disagree on some $A$, giving
injectivity. This continuous injection from a
[compact space](../stone-cech-naturals/compact.md) into a
[Hausdorff space](h-closed.md) is an embedding. $\blacksquare$
