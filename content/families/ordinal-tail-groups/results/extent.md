---
name: 'Countable extent and locally finite families'
order: 7
status: lean
lean: TopologyByExample.OrdinalTail.extent_profile
---
## Statement

The following are equivalent.

* Every closed discrete subset of $G$ is countable.
* Every locally finite family of nonempty open subsets of $G$ is countable.
* $\operatorname{cf} I\ne\aleph_1$.

When $\operatorname{cf} I=\aleph_1$ there is a closed discrete
subset of cardinality $\aleph_1$.

## Proof

*From the cofinality condition to countability.* If
$\operatorname{cf} I\le\aleph_0$, then $G$ is [Lindelöf](covers.md).
If $\operatorname{cf} I>\aleph_1$, any $\aleph_1$ points lie on a
single [Lindelöf level](levels.md) by bounding their stabilisation
points. A Lindelöf subspace meets a closed discrete set in only
countably many points. It also meets only countably many members
of any locally finite family, by a countable cover by neighbourhoods
each meeting only finitely many. Thus neither kind of uncountable
family is possible, taking one point per member in the second case.

*From countability to the cofinality condition.* If
$\operatorname{cf} I=\aleph_1$, take a strictly increasing
cofinal sequence $(b_i)_{i<\omega_1}$. Partition the clopen set
$\{x:x(\infty)=1\}$ by the first $i$ with $x(b_i)=1$.
Such an index exists by eventual constancy and the cell is open,
since only countably many coordinates up to and including $i$
are tested. The cells form a locally finite family in $G$.
Each contains its own $t_{b_i}$, so these tails form a closed
discrete set of the required size. $\blacksquare$
