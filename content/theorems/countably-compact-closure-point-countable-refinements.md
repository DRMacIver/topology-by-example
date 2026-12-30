---
name: Compact closures from a sequence of open refinements
kind: general
concerns: {properties: [regular, meta-lindelof, submetacompact, countably-compact, compact]}
status: lean
lean: TopologyByExample.StronglyKCCriteria.compact_closure_of_stages
references:
  - {source: wicke-worrell-1976-point-countability, locator: "pp. 427–431", note: "Related theorem: countably compact T₁ weakly δθ-refinable spaces are compact."}
---
## Statement

Let $X$ be [regular](../properties/regular.md). Suppose each open
cover has a sequence of open covers refining it such that, for each
point of $X$, some cover in the sequence has only countably many
members containing the point. Then every
[countably compact](../properties/countably-compact.md) subset of $X$
has [compact](../properties/compact.md) closure.

This applies to [meta-Lindelöf](../properties/meta-lindelof.md) spaces,
by repeating one refinement, and to
[submetacompact](../properties/submetacompact.md) spaces, by using
the stage at which the point belongs to only finitely many members.

## Proof

First, for a countably compact set $A$ and an open cover of $X$,
finitely many members cover $A$. To see this take the refinements
$\mathcal V_n$ and let $D_n$ consist of points of $A$ belonging to
only countably many members of $\mathcal V_n$. Finitely many points
of $D_n$ suffice for the members of $\mathcal V_n$ that meet these
points to cover $D_n$. Otherwise choose successive points of $D_n$
outside all members containing a previous choice. A cluster point in
$A$ would lie in an open member of $\mathcal V_n$, which would have
to contain infinitely many choices. Thus countably many members cover
$D_n$. Combine the countable families, pass to the original cover,
and use countable compactness of $A$.

Now let $\mathcal U$ be a cover of $\overline A$ by open subsets of
$X$. By regularity each point of $\overline A$ has an open neighbourhood
whose closure lies in some member of $\mathcal U$. Adjoin
$X\setminus\overline A$ to these neighbourhoods and apply the first
step. The finitely many neighbourhoods obtained cover $A$, so their
closures cover $\overline A$. The corresponding members of
$\mathcal U$ give the required finite subcover. $\blacksquare$
