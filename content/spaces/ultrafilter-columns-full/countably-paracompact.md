---
value: false
status: lean
lean: TopologyByExample.UltrafilterColumns.not_countablyParacompact
lean_proof: TopologyByExample.UltrafilterColumns.not_countablyParacompact false
---
Cover $X$ by the countably many rows $\widehat R_n$ and the single open
set $\bigcup_a\widehat C_a$. Suppose there were a locally finite open
refinement covering $X$. Let $W$ be the union of its members contained
in individual rows. The compact set $\widehat R_n\setminus W$ lies in
the union of the columns, so finitely many columns cover it.

Fix $a\in B$. For every $n$ the principal ultrafilter at
$(n,a,(a,a,\ldots))$ belongs to $\widehat R_n$ and to $\widehat C_a$,
and to no other column. If all these points belonged to $W$, the
[compact column](compact-open-basis.md) $\widehat C_a$ would meet
infinitely many distinct members of the refinement, one in each row.
This contradicts local finiteness, since finitely many neighbourhoods
meeting only finitely many members cover any compact set.

Thus for some $n$ the chosen columns covering $\widehat R_n\setminus W$
must include $\widehat C_a$. Countably many finite choices cannot
include every $a\in B$. The same argument applies to the
[sparse columns](../ultrafilter-columns-sparse/index.md). $\blacksquare$

Hence $X$ is
[not paracompact](../../theorems/paracompact-implies-countably-paracompact.md).
