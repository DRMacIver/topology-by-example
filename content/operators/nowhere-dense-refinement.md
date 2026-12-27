---
name: Nowhere dense refinement
arity: 1
lean: TopologyByExample.NowhereDenseRefinement {arg1}
notation: '{arg1}^{\alpha}'
phrase: the nowhere dense refinement of {arg1}
---
## Definition

The **nowhere dense refinement** $X^\alpha$, also called the
**$\alpha$-topology**, has the same underlying set as $X$. A base consists
of the sets $U\setminus E$ with $U$ open in $X$ and $E$ nowhere dense
in $X$. Finite unions of nowhere dense sets are nowhere dense, so these
sets are closed under finite intersections.

## Notes

In fact [each open set](../theorems/nowhere-dense-refinement-difference.md)
in $X^\alpha$ has this form. The
[usual criterion for $\alpha$-openness](../theorems/nowhere-dense-refinement-open.md)
is
$$
 A\subseteq\operatorname{int}_X\overline{\operatorname{int}_X A}.
$$
The construction retains the [dense](../theorems/nowhere-dense-refinement-dense.md)
and [nowhere dense](../theorems/nowhere-dense-refinement-nowhere-dense.md)
sets. Every nowhere dense set now has open complement, so
$X^\alpha$ is [nodec](../theorems/nowhere-dense-refinement-nodec.md).
This gives a way to impose the nodec property while retaining all
[continuous maps into regular spaces](../theorems/nowhere-dense-refinement-regular-targets.md).
