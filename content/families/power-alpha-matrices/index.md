---
name: Matrix spaces with Fréchet–Urysohn countable powers
parameters: 'two amalgamation conditions $P,Q$, an ideal $\mathcal I$ on the matrix and a family $\mathcal J$ of tests satisfying the requirements below'
conditions:
  - {id: half, statement: 'both ideal tests use the ultrafilter', lean: 'm.plan = TopologyByExample.Alpha.Matrix.half'}
  - {id: two, statement: 'only the ideal test within each row uses the ultrafilter', lean: 'm.plan = TopologyByExample.Alpha.Matrix.two'}
  - {id: three, statement: 'only the ideal test on the row indices uses the ultrafilter', lean: 'm.plan = TopologyByExample.Alpha.Matrix.three'}
  - {id: four, statement: 'both ideal tests use finiteness', lean: 'm.plan = TopologyByExample.Alpha.Matrix.four'}
lean:
  binders: '(m : TopologyByExample.Alpha.PowerMatrices.Data)'
  space: TopologyByExample.Alpha.PowerMatrices.Point m
  module: TopologyByExample.Theorems.AlphaProductsTestSpace
forms:
  subject: a matrix space with Fréchet–Urysohn countable power
---
## Definition

Let $D=\mathbb N\times\mathbb N$, $o=(0,0)$ and $R_i=\{i\}\times\mathbb N$.
Choose $P,Q$ and an ideal $\mathcal I$ on $D$ as in the
[matrix construction for sequence amalgamation](../alpha-matrices/index.md).
Thus each row belongs to $\mathcal I$, every sequence eligible for $P$
has a $P$-amalgamation in $\mathcal I$, and the rows have no
$Q$-amalgamation there. These conditions ignore convergence.

In the named cases the tests specify both the ideal and the pair
$(P,Q)$. Using the ultrafilter for both tests goes with
$(\alpha_{1.5},\alpha_1)$. Using it only within rows goes with
$(\alpha_2,\alpha_{1.5})$. Using it only on the row indices goes
with $(\alpha_3,\alpha_2)$. Two finiteness tests go with
$(\alpha_4,\alpha_3)$.

Choose a family $\mathcal J$ of subsets of $D$. Call a set *admissible*
if it meets each member of $\mathcal J$ in only finitely many points.
Require all of the following.

1. Each row is admissible.
2. Each admissible set belongs to $\mathcal I$.
3. Each sequence of admissible sets eligible for $P$ has an admissible
   $P$-amalgamation.
4. Let $x\in D^{\mathbb N}$ and let $S$ be a countable subset of
   $D^{\mathbb N}$. A request specifies a coordinate $i$ and a set $T$
   in $\mathcal J$ or a singleton in $D$. To meet it, a point $y$ must
   have $y_i=x_i$ or satisfy both $x_i=o$ and $y_i\notin T$.
   Suppose each finite list of requests can be met by a member of $S$.
   Then some sequence of members of $S$ eventually meets each singleton
   request and has admissible range in each coordinate.

Declare all points other than $o$ isolated. A set containing $o$ is
open if it contains all but finitely many points of every admissible
set. Enlarging a set or taking finite intersections preserves this
condition, so it defines a topology.

## Description

An infinite set converges to $o$ exactly when it is admissible.
Indeed, for $T\in\mathcal J$, the complement of $T\setminus\{o\}$
is a neighbourhood of $o$. The reverse implication is the definition
of the topology.

The third condition therefore gives $P$ at the corner. The first two
make the rows a witness against $Q$. The fourth condition makes the
[countable power Fréchet–Urysohn](results/power.md).

When [the pseudo-intersection number equals the continuum](../../axioms/pseudo-intersection-number-continuum.md),
[tests exist](results/tests.md) for every such choice of $P,Q,\mathcal I$.
The four examples use the same ideals as the original matrix spaces.
Their families of tests include the extra requirement on countable powers.
