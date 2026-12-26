---
value: false
status: lean
lean: TopologyByExample.StoneCechPairs.not_countablyParacompact
---
Consider the countable open cover by $Q$ and the pairs $D_n$.
In any open refinement covering $X$, a member containing $b_n$ must
lie in $D_n$. As $D_n$ is the least open neighbourhood of $b_n$, that
member must equal $D_n$.

Thus infinitely many members of the refinement meet $Q$. If it were
locally finite, each point of $Q$ would have an open neighbourhood
meeting only finitely many members. Finitely many such neighbourhoods
would cover the [compact subspace $Q$](../stone-cech-naturals/compact.md),
a contradiction. $\blacksquare$

It follows that $X$ is
[not paracompact](../../theorems/paracompact-implies-countably-paracompact.md).
