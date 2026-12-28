---
value: false
status: lean
lean: TopologyByExample.UltrafilterLevels.large_cardinality
---
There are $2^{2^{\mathfrak c}}$ ultrafilters on the bottom level $L_0$.
To see the lower bound, use the [independent family argument for
$\beta\mathbb N$](../stone-cech-naturals/results/cardinality.md)
with $L_0$ in place of $\mathbb N$. The set of pairs of a finite
subset of $L_0$ and a finite family of finite subsets of $L_0$
has size $\mathfrak c$, and the same finite tests give an independent
family of size $2^{\mathfrak c}$. Each choice of signs on the family
extends to an ultrafilter. The upper bound counts all families of
subsets of $L_0$.

Only $\mathfrak c$ ultrafilters are principal. The remaining ones
form $L_1$, which already has more than $2^{\mathfrak c}$ points.
$\blacksquare$
