---
name: 'Partitioning a space by clopen Lindelöf sets'
kind: general
concerns:
  properties: [lindelof, para-lindelof]
status: lean
lean: TopologyByExample.WSpace.partition_of_hulls
---
## Statement

Suppose each $A\subseteq X$ has a clopen superset $T(A)$, chosen
monotonically in $A$, with $T(A)$ [Lindelöf](../properties/lindelof.md)
for countable $A$ and
$$T(A)=\bigcup_{F\subseteq A,\ F\text{ finite}}T(F).$$
Then $X$ has a partition into clopen Lindelöf subspaces, a
[sufficient condition](clopen-lindelof-partition-implies-para-lindelof.md)
for being [para-Lindelöf](../properties/para-lindelof.md).

## Proof

The operation $T$ preserves unions of nonempty increasing chains,
since each finite subset of such a union is contained in some
member of the chain.

We prove that $T(A)$ has a partition into clopen Lindelöf sets by
induction on $|A|$. The countable case uses $T(A)$ itself.
For uncountable $\kappa=|A|$ enumerate $A$ without repetition as
$\{a_\xi:\xi<\kappa\}$ and set
$B_\xi=T(\{a_\eta:\eta\leq\xi\})$. Each $B_\xi$ has the required
partition by induction. Their union is $T(A)$.

The union $\bigcup_{\eta<\xi}B_\eta$ is clopen. For $\xi=0$
it is empty, and otherwise it equals
$T(\{a_\eta:\eta<\xi\})$ by preservation of increasing unions.
Intersect the partition of $B_\xi$ with the complement of this
earlier union. The pieces remain clopen and Lindelöf since they
are closed in the original pieces. After discarding empty pieces,
these partitions together cover $T(A)$ disjointly.

Finally take $A=X$. $\blacksquare$
