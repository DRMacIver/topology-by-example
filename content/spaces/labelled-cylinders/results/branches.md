---
name: Disjoint clopen sets in every open set
order: 4
status: lean
lean: TopologyByExample.LabelledCylinders.branches
---
## Statement

Every nonempty open set in $X$ contains a family of pairwise disjoint
nonempty clopen sets indexed by $A$.

## Proof

By [density](dense-product.md) the open set contains a word $d$, and
therefore some $\widehat{[d]_m}$. For each letter $a\in A$ take
$$
F_a=\{e\in[d]_m:e(m)=a\}.
$$
These are disjoint nonempty cylinders. Their enlargements are
[clopen](../zero-dimensional.md) and contained in $\widehat{[d]_m}$.
They remain disjoint since two tails of any one row intersect.
$\blacksquare$
