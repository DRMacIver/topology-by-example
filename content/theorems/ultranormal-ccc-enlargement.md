---
name: Every uncountable ultranormal space with countable sets closed is a closed subspace of a meagre ccc one of the same size
kind: general
concerns: {properties: [ultranormal, countable-chain-condition, countable-sets-closed, second-category]}
status: lean
lean: TopologyByExample.Independence.CccEnvelope.spec
---
## Statement

Let $Y$ be an uncountable [ultranormal](../properties/ultranormal.md)
space with [countable sets closed](../properties/countable-sets-closed.md),
and let $\kappa=|Y|$. Its *ultranormal ccc enlargement* $X$ is constructed
as follows.

* **Points.** Let $X=Y\sqcup D$, where $D$ is the set of rows $(b,s,T,L)$
  with $b\in Y$, $s\subseteq Y$ finite, $T$ a finite family of finite
  subsets of $Y$, and $L\subseteq\mathbb N$ finite.
* **Labels.** There is one column for every ordered pair $(A,B)$ of subsets
  of $X$ and one for each $n\in\mathbb N$. Code the pairs by distinct
  subsets of $Y$. In the row $(b,s,T,L)$ the binary label of a pair coded
  by $Z$ is one when $Z\cap s\in T$, and the label at $n$ is one when $n\in L$.
* **Sides.** The column of $(A,B)$ is admissible if $A$ and $B$ are disjoint
  and have closed traces on $Y$. Its positive side then consists of a chosen
  clopen subset of $Y$ containing $A\cap Y$ and missing $B\cap Y$, the rows
  in $A$, and the rows outside $A\cup B$ with label one. A numerical column
  is always admissible, and its positive side consists of the rows with
  label one.
* **Topology.** Fix a maximal family of admissible columns with the
  following property. For each $x\in X$ and each finite list of columns in
  the family, let $C$ be the set of points on the same sides as $x$ in these
  columns. Then there is a finite list of columns in the family such that
  $C$ contains all but fewer than $\kappa$ of the rows whose labels on that
  list match the sides containing $x$. The positive sides of the columns in
  the family, together with their complements, generate the topology of $X$.

Then $X$ is an ultranormal space of cardinality $\kappa$ with countable
sets closed, it satisfies the
[countable chain condition](../properties/countable-chain-condition.md),
it is [meagre in itself](../properties/second-category.md), and $Y$ is
a closed subspace of $X$.

## Proof

There are $\kappa$ rows, so $|X|=\kappa$. The pairs can be coded by
distinct subsets of $Y$ since there are $2^\kappa$ of them.

**Independent labels.** Any prescribed finite pattern of labels occurs in
$\kappa$ rows. Indeed, choose $s$ distinguishing the finitely many codes in
question, choose $T$ and $L$ to give the prescribed answers, and vary $b$.

**Selection.** The clopen sets required for the sides exist because $Y$ is
ultranormal. The empty family has the required property. The union of a
chain of families with the property has it too, since a finite list of
columns comes from one member. So Zorn's lemma gives a maximal family.
The inclusion of $Y$ is continuous since the traces are clopen.

Every numerical column and every admissible pair prescribing fewer than
$\kappa$ rows must have been selected. Indeed, on adding such a column
append to the old pattern the label matching the new side of $x$
and enlarge the exceptional set by the prescribed rows. Thus when $A$
has closed trace on $Y$ and meets $D$ in fewer than $\kappa$ rows, $A$
is closed in $X$. For each $x\notin A$ the pair $(\{x\},A)$ supplies a
clopen neighbourhood missing $A$. This proves closedness of countable
sets and makes the inclusion of $Y$ a closed embedding.

For any disjoint closed pair $(A,B)$ in $X$, the pair is admissible.
For a point on its positive side, shrink the old cell around that point
to miss $B$. Appending label one puts the resulting
pattern on the positive side. On the negative side shrink to miss $A$
and append label zero. Hence this column too could be added, so was
selected. This gives ultranormality.

**Chain condition and category.** Assign to each nonempty open set a
finite pattern witnessing a cell inside it. Intersecting cylinders in
the binary cube give intersecting open sets, because a common pattern
can avoid the union of two exceptional sets. The
[chain condition for the cube](dyadic-implies-ccc.md) therefore transfers
to $X$.

Finally the union of the positive sides of the numerical columns beyond
any fixed bound is dense open, as a fresh numerical bit can always be
set to one. These countably many dense open sets have empty intersection
since a row has only finitely many numerical tags. $\blacksquare$
