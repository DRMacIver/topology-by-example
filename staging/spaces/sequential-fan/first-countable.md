---
value: false
status: lean
lean: TopologyByExample.SequentialFan.not_firstCountableTopology
---
We show that the vertex has no countable neighbourhood base. Let
$U_0, U_1, \dots$ be neighbourhoods of $v$. Each $U_k$ contains all but finitely
many points of the spine $S_k$; choose $n_k$ with $(k, n_k) \in U_k$. The set
$$W = X \setminus \{(k, n_k) : k \in \mathbb{N}\}$$
contains $v$ and misses exactly one point of each spine, so it is a neighbourhood of
$v$. But no $U_k$ lies inside $W$, since $(k, n_k) \in U_k \setminus W$. So the
$U_k$ do not form a neighbourhood base at $v$. $\blacksquare$

Consequently the space is not second countable, since
[second countable spaces are first countable](../../theorems/second-countable-implies-first-countable.md).
