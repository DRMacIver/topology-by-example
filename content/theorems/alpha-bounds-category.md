---
name: 'Consistency of the row bounds with $\operatorname{non}(\mathcal M)=\aleph_1<\operatorname{cov}(\mathcal M)$'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.with_category
---
## Statement

There is a closed first-order sentence of set theory expressing
in the ambient universe of sets the conjunction of the
[row bounds hypothesis](alpha-scheduled-bounds.md) and
$$
 \operatorname{non}(\mathcal M)=\aleph_1,\qquad
 \aleph_1<\operatorname{cov}(\mathcal M),
$$
where the two cardinals are the
[uniformity](../axioms/meagre-uniformity-aleph-one.md) and
[covering number](../axioms/meagre-covering-aleph-one.md)
of the meagre ideal. A countable transitive model of ZFC
satisfies this sentence.

## Proof

Use the [sentence for the row bounds hypothesis](alpha-bounds-consistent.md)
and append the two assertions about codes in the
[model obtained by adding Cohen reals after the bounds](alpha-bounds-product.md).
They are first-order. Finite binary strings are functions from a
member of $\omega$ to $2$, the code condition quantifies over
strings, and membership of $x$ in $[T]$ requires each finite
initial segment of $x$ to lie in $T$. Countability and size at most
$\aleph_1$ use injections into $\omega$ and $\omega_1$, respectively.

*The codes and category.* The basic open cylinder of a string
consists of its infinite extensions. Each $[T]$ is closed, since
a missing initial segment witnesses nonmembership. For a code
$T$, every cylinder contains a cylinder disjoint from $[T]$
by the extension requirement. Conversely, given a closed nowhere
dense set $C$, let $T$ consist of all strings whose cylinders
meet $C$. Then $T$ is a code by nowhere denseness, and $[T]=C$
by closedness. Thus a set is meagre exactly when it is covered by countably
many such $[T]$, taking closures of nowhere dense sets. A cover
by at most $\aleph_1$ meagre sets can likewise be replaced by
one using at most $\aleph_1$ codes.

*The two cardinals.* Countable sets are meagre, so the assertion
about $Y$ gives exactly $\operatorname{non}(\mathcal M)=\aleph_1$.
The failure of a cover gives exactly
$\aleph_1<\operatorname{cov}(\mathcal M)$. These computations in
Cantor space also apply in Baire space. Indeed, take a
[dense $G_\delta$ copy of Baire space](crowded-polish-baire-embedding.md)
in Cantor space. Its complement is meagre. A subset of this copy
is nowhere dense there precisely when it is nowhere dense in the
whole space. Indeed, for any nonempty open $U$ the closure in
Cantor space contains $U$ exactly when it contains the dense
part of $U$ in the copy. Thus meagreness also agrees. A nonmeagre
set remains nonmeagre on restriction to the copy, and a cover of
the copy extends to the whole space by adjoining the meagre
complement. This gives the same two cardinals.

The [joint model](alpha-bounds-product.md) satisfies all these
conjuncts with its own functions, sets and cardinals. $\blacksquare$
