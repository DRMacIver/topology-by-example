---
name: How many small sets are needed for a full union?
kind: general
concerns:
  properties: [finite]
status: lean
lean: TopologyByExample.TorontoStudy.mk_eq_cof_of_cover
---
## Statement

Let $|X|=\kappa$ be infinite. Let $(B_i)_{i\in I}$ be subsets of $X$
of size less than $\kappa$, with $|I|<\kappa$. Suppose their union has
size $\kappa$ and the union over any set of fewer than $|I|$ indices
has smaller size. Then $|I|=\operatorname{cf}(\kappa)$, the least
cardinality of a cofinal subset of the initial ordinal $\kappa$.

## Proof

If $|I|<\operatorname{cf}(\kappa)$, the cardinalities of the $B_i$
are bounded by a fixed $\mu<\kappa$. Their union would then have size
at most $|I|\cdot\mu<\kappa$.

Choose a cofinal $C\subseteq\kappa$ of size
$\operatorname{cf}(\kappa)$. For each $c\in C$ there is an index
$i(c)$ with $|B_{i(c)}|\ge |[0,c]|$, since otherwise $|[0,c]|$
would uniformly bound the sizes of the sets. These chosen sets have
union of size $\kappa$. Indeed, if that union had size $\nu<\kappa$,
the initial segments $[0,c]$ for $c\in C$ would cover $\kappa$
with at most $|I|$ sets of size at most $\nu$, which is impossible.
Thus the selected indices have cardinality $|I|$, giving
$|I|\le |C|$. $\blacksquare$
