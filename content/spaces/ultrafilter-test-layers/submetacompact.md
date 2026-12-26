---
value: false
status: lean
lean: TopologyByExample.TestLayerColumns.not_submetacompact
---
Cover $X$ by the open sets $Q\cup B_i$ for $i\in I$. Let
$(\mathcal V_n)_{n\in\mathbb N}$ be any sequence of open refinements.
For each $n$ assign every member of $\mathcal V_n$ to one label $i$
such that the member lies in $Q\cup B_i$. Let $W_n(i)$ be the union
of the members assigned to $i$. It contains $B_i$, since none of the
other original sets meets $B_i$.

Consequently $W_n(i)\cap Q$ is an open neighbourhood of $K_i$.
The [compact](compact-open-basis.md) set $Q\setminus W_n(i)$
is covered by the complements of the sets $A_{i,c}$ in $Q$.
Taking a finite subcover gives a finite $E_n(i)\subseteq D$ with
$$
\bigcap_{c\in E_n(i)} A_{i,c}\subseteq W_n(i).
$$

The [selection argument for matching tests](../../theorems/row-colour-coverings.md)
gives a single $t\in T$ such that for every $n$ there are infinitely
many $i$ with $\{i\}\times E_n(i)\subseteq t$. The principal ultrafilter
at $t$ belongs to $W_n(i)$ for each of those $i$. Since assignments
are single-valued, this point belongs to infinitely many distinct
members of $\mathcal V_n$ at every stage $n$. $\blacksquare$

Thus $X$ is [not metacompact](../../theorems/metacompact-implies-submetacompact.md)
and [not subparacompact](../../theorems/subparacompact-implies-submetacompact.md).
