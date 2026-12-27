---
value: true
status: lean
lean: instance
---
## Proof

Give empty members empty expansions and consider the remaining discrete
family of nonempty closed sets. The family has size at
most $\aleph_1$ by the [cardinality](results/cardinality.md), so assign
its members distinct subsets of $\mathbb N$. For each $n$ the unions
of members whose codes do and do not contain $n$ are disjoint closed
sets, by discreteness. At a point outside a union take a neighbourhood
meeting at most one member and remove that closed member if necessary.
Take a level above their
[separating levels](results/separate.md) for all $n$. No strict cone
rooted there can meet two members, since their codes differ somewhere and the cone is
contained in the cone at the corresponding predecessor at each separating
level.

Each member can now be enlarged above this level to the union of the
[open cones](results/cones.md) it meets. The complementary initial segment
is clopen and countable. It is normal by
[clopen separation](ultranormal.md), and has countable spread, so
[disjoint open expansions](../../theorems/normal-countable-spread-implies-collectionwise-normal.md)
exist there as well. Combining the two expansions proves the assertion. $\blacksquare$
