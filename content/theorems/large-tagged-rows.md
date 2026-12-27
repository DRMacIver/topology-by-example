---
name: 'A model with more than ℵ₂ rows admitting countable representatives'
kind: general
status: lean
lean: TopologyByExample.Forcing.TaggedRows.has_model
---
## Statement

There is a countable transitive model of ZFC in which
$\omega_2$ admits more than $\aleph_2$ unbounded rows with
pairwise bounded intersections and
[countable representatives](../families/tagged-rows/index.md).

## Proof

Use the [matrix forcing](tagged-row-matrices.md), with ground
cardinals $\mu=\mathfrak c$, $\kappa=\mu^+$ and $\lambda=\kappa^+$.
Its [countable closure](tagged-row-assignments.md) preserves
$\omega_1$ and adds no countable sequences of ground-model
columns.

*The two sizes.* The union of the partial functions maps
$\omega_1$ onto the old real line. Giving any unassigned
argument a value is dense, as is hitting any prescribed real
at a fresh argument. Hence every ordinal below $\kappa$ in
the ground model injects into $\omega_1$ in the extension.

There is no injection of $\kappa$ into $\omega_1$ in the
extension, nor of $\lambda$ into $\kappa$. In either case
write $A$ for the proposed domain and $J$ for the target.
For any name for the graph, work below an arbitrary condition.
If no strengthening can prevent all assignments at some
argument, choose for each $a\in A$ a strengthening forcing
the graph to contain $(a,j_a)$ for some $j_a\in J$.
Since $|A|>\max(\mu,|J|)$ some value occurs at more than
$\mu$ arguments. Two of the corresponding conditions have
a [common strengthening](tagged-row-matrices.md), forcing
a collision. Thus failure of totality or injectivity is
dense. It follows that $\kappa$ becomes $\omega_2$ and
$\lambda$ still has size greater than $\aleph_2$.

*The rows.* For each $d<\lambda$ take the positions of
the ones in its row in the generic union. To put a one
arbitrarily high, choose a fresh column in $S_d$ and adjoin
label $d$ if necessary. Fill the remaining new cells with
zeros. A new label then agrees on the old columns with
the distinguished row cut at zero. This gives unbounded
rows, and their pairwise intersections are bounded by those
of the $S_d$.

*Countable representatives.* Given a name for an assignment
$d\mapsto F_d$ of countable sets of columns, take a name
for the relation $i\in F_d$. Let $Z(p,d,i)$ say that $p$
forces the checked pair $(d,i)$ to belong to this relation.
Take $q$ in the generic filter satisfying the
[dense alternative](tagged-row-assignments.md). Its first
case is impossible. The actual countable section at the
indicated $d$ is a ground-model countable set $S$. Densely
below $q$ a condition forces an entry outside $S$, contradicting
the choice of $S$.

Hence $F_d\subseteq C_q$ for $d\in D_q$. Indeed, a condition
in the filter forcing any particular entry can be strengthened
in the filter together with $q$. For each $d<\lambda$ take
a strengthening in the filter including that row. Its cut
comparison with $q$ persists on $C_q$ under all further
extensions. Thus $D_q,C_q$ witness the representative property.

*The model.* The ground data needed here are first-order
conditions on the preordered set, the two relations recording
positive entries and function values, and the sets of labels,
columns and collapse arguments and values. These conditions
include countable closure, the dense decisions for arbitrary
ground relations on conditions and pairs, and dense sets for
the cut comparisons and the unbounded rows. The preceding
ground calculations supply these data in the universe. Pass
to a countable elementary substructure and take its transitive
collapse. The generic extension of this countable ground
model satisfies the assertion. $\blacksquare$
