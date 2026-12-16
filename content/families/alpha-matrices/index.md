---
name: Matrix spaces for sequence amalgamation
parameters: 'two amalgamation conditions $P,Q$ and an ideal $\mathcal I$ on the matrix satisfying the requirements below'
conditions:
  - {id: half, statement: 'both tests use the ultrafilter', lean: 'p = TopologyByExample.Alpha.Matrix.half'}
  - {id: two, statement: 'only the test within each row uses the ultrafilter', lean: 'p = TopologyByExample.Alpha.Matrix.two'}
  - {id: three, statement: 'only the test on the row indices uses the ultrafilter', lean: 'p = TopologyByExample.Alpha.Matrix.three'}
  - {id: four, statement: 'both tests use finiteness', lean: 'p = TopologyByExample.Alpha.Matrix.four'}
lean:
  binders: '(p : TopologyByExample.Alpha.Matrix.Plan)'
  space: TopologyByExample.Alpha.Matrix.Point p
  module: TopologyByExample.Spaces.AlphaSeparations
forms:
  subject: a matrix space for sequence amalgamation
references:
  - source: tsaban-zdomskyy-2016-amalgamation
    locator: 'Definition 1.1 and the subsequent discussion of reversibility'
    note: 'Background on the hierarchy of amalgamation properties.'
---
## Definition

Put $D=\mathbb N\times\mathbb N$, $o=(0,0)$ and $R_i=\{i\}\times\mathbb N$.
Given a sequence of infinite subsets $S_i$ of $D$, an amalgamation is an
infinite subset $A$ of their union. The five conditions on $A$ are those
in the definitions of [$\alpha_1$](../../properties/alpha-1.md),
[$\alpha_{1.5}$](../../properties/alpha-1-5.md),
[$\alpha_2$](../../properties/alpha-2.md),
[$\alpha_3$](../../properties/alpha-3.md) and
[$\alpha_4$](../../properties/alpha-4.md), with convergence temporarily
omitted. For $\alpha_{1.5}$ only pairwise disjoint inputs are considered.

Choose two such conditions $P,Q$ and an ideal $\mathcal I$ of subsets of
$D$ containing every row. Require that every sequence eligible for $P$
have a $P$-amalgamation in $\mathcal I$, while the sequence of rows has
no $Q$-amalgamation in $\mathcal I$.

Under the [continuum hypothesis](../../axioms/ch.md), take a
[family of tests](results/tests.md) $\mathcal J$ as constructed below.
Call a set admissible if it meets every member of $\mathcal J$ in
only finitely many points. Declare the points other than $o$ isolated.
A set containing $o$ is open if it contains all but finitely many points
of each admissible set. Unions and finite intersections preserve this
condition. For definiteness take $\mathcal J=\varnothing$ if the
continuum hypothesis fails.

## Description

The four examples under the continuum hypothesis use consecutive pairs
in the hierarchy, with $P$ the weaker condition. Each
[satisfies $P$ and fails $Q$](results/separation.md) when convergence
is required.

To specify the ideals, fix a free ultrafilter $\mathcal U$ on
$\mathbb N$. A set of integers passes the **finiteness test** if it is
finite and the **ultrafilter test** if it does not belong to $\mathcal U$.
First test the set of second coordinates occupied by a subset of $D$
within each row. Then test the set of indices of the rows where the first
test failed. The subset belongs to $\mathcal I$ if this second test
passes. Both tests define ideals containing the finite sets. Thus
subsets and finite unions remain in $\mathcal I$, and each individual
row belongs to $\mathcal I$.
