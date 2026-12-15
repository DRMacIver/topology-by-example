---
name: A winning strategy from cocountable neighbourhoods
kind: general
status: lean
lean: TopologyByExample.ForbiddenTriples.strategic_k_of_cocountable
concerns:
  properties: [anticompact, strategically-k-rothberger]
---
## Statement

Suppose that $X$ is [anticompact](../properties/anticompact.md) and
some point $p$ has only cocountable open neighbourhoods.
Then $X$ is [strategically $k$-Rothberger](../properties/strategically-k-rothberger.md).

## Proof

Fix a listing of each countable subset of $X$, allowing finite lists.
On turn $n$ the second player chooses a member $U_n$ of the offered
$k$-cover containing $p$ and the first $n$ terms of the list for
each earlier complement $X\setminus U_i$, taking a whole list if shorter.
This is possible since the prescribed set is finite, hence compact.
Each new complement is countable because $p\in U_n$.

After a point is missed for the first time, its position on the corresponding
list ensures that all sufficiently late choices contain it. Consequently
every finite set lies in some $U_n$. Every compact set is finite, so the
choices form a $k$-cover. $\blacksquare$
