# Covered nodes and refined splitting in the power gap

The four rows below have $\mathfrak c=\aleph_2<2^{\aleph_1}$, no Souslin
trees and $\operatorname{cov}(\mathcal M)=\operatorname{non}(\mathcal M)=\mathfrak c$.
The [free branch models](free-branches.md) give $L$. In each row a different
iteration preserves covered nodes. The resulting perfectly normal
nonseparable compact Hausdorff space refutes $L$. The two rows with large
bounding number are proved in [Hechler](../../../lean/TopologyByExample/Forcing/ForestNodes/Hechler.lean)
and the two with small bounding number in [Small](../../../lean/TopologyByExample/Forcing/ForestNodes/Small.lean).

| Profile | Other iterands alongside specialisation | Theorem in `PnRows` |
|---|---|---|
| `realised_mathias_cohen_noTree_power` | Hechler and Laver–Prikry | `exists_coveredNodes_large_power` |
| `realised_bigFamilies_cohen_noTree_power` | Canjar | `exists_coveredNodes_canjar_power` |
| `realised_hechler_noTree_power` | Hechler | `exists_coveredNodes_hechler_power` |
| `realised_narrow_noTree_power` | Avoiding narrow sets | `exists_coveredNodes_narrow_power` |

These constructions and the two below start from a countable transitive model of
$\mathrm{ZFC}+V=L$, which the library [constructs](../../../lean/TopologyByExample/Forcing/Constructible/Consequences.lean)
without further hypotheses. No large cardinal is used, so by the usual reflection argument
each of these combinations is consistent if ZFC is.

All six cells already had informal arguments checked by a second reader. They are in
[part 25](../universe-principles/perfect-normality-25.md) (with the repair of its
[check](../universe-principles/perfect-normality-check-33.md)) for the two rows with large bounding number,
[part 18](../universe-principles/perfect-normality-18.md) and its
[check](../universe-principles/perfect-normality-check-24.md) for the two with small bounding number, and
[section 2.5 on property B](../universe-principles/property-B-10.md) (with its
[check](../universe-principles/property-B-check-19.md)) for $\neg B$.

## The common forest

Use [the joint preparation](../../../lean/TopologyByExample/Forcing/TraceForest/Nodes.lean).
First force the nodes over the
constructible model. Adding the subsets of $\omega_1$ and then preparing
the common forests are countably closed steps. They
[preserve the node conditions](../../../lean/TopologyByExample/Forcing/GenericLSpace/CountablyClosed.lean).
The model still satisfies CH.

Take a finite support iteration of length $\omega_2$. At cofinally many
stages specialise the trimmed forest which treats the whole family of
trees specified by the preparation. This avoids having to list all names
for trees in $\omega_2$ steps. The other iterands are $\sigma$-centred.
To apply the centred-family iteration theorem to the node class it
remains to check the specialisation successor.

## Why finitely many alternatives suffice

Let $P$ be the iteration so far. The forest $T$ in a $P$-extension has
nodes in $\omega_1$ and edges in increasing ordinal order. For any cut
$\alpha<\omega_1$ only countably many sets of predecessors below $\alpha$
occur. Indeed, the trimming gives an early representative for each nonempty
trace. This property concerns sets of predecessors. Countable traces of
*compatibility* in the specialising order are used separately to calculate
the cardinal characteristics.

Use one ground enumeration of the finite relations on
$\omega_1\times\omega$. Read illegal colourings as the greatest condition.
Given an uncountable family of conditions at the successor, thin the last
coordinates so that their domains form a $\Delta$-system, with common
assignments on the root. The remaining blocks are separated and have at
most $m$ numbered positions each.

A generic for $P$ contains unboundedly many of the prefix conditions.
For every $\alpha$ choose $m+1$ such blocks with increasing indices above
$\alpha$. At each position require the same predecessor trace below
$\alpha$ and pairwise incomparable nodes among the alternatives in this
row. For the first requirement thin one position at a time. For the
second, temporarily colour each block by its position numbers. A generic
for the ccc specialising order contains unboundedly many of these
conditions. Only a finite tuple of indices is needed. The forcing theorem
and selection in the ground model now give the rows and conditions $p_\alpha$
extending the corresponding prefixes and forcing the requirements.

Apply the centred-family hypothesis to these $p_\alpha$. In the witnessing
model there is a tree order $R$ approximated on finite sets by generic
evaluations of $T$, with the selected conditions in the generic. The row
requirements hold in $R$ since each failure is visible on at most three
nodes. Thin the rows so all nodes and indices on one row lie below the
next row ordinal.

The order $R$ might have cofinal chains. Consider the alternatives in
turn. If one alternative has a cofinal chain through its blocks, restrict
to unboundedly many rows where a fixed position lies on that chain.
For rows $\alpha<\beta$, let $x<_R y$ be the two chain nodes there.
For a later alternative at the same position let $x',y'$ be the
corresponding nodes, if present. Since $x<\beta$, agreement on the cut
gives $x<_R y'$. But $x$ and $x'$ are incomparable. Thus $x'<_R y'$
is impossible. This position cannot witness a chain for any later
alternative on these rows. There are only $m$ positions. Some alternative
therefore gives an unbounded family whose union has no cofinal chain.

Apply the node class thinning theorem to that family. In a further
witnessing model we have an unbounded set of pairwise incomparable
blocks. Each finite subfamily can be realised in one generic for $P$
containing all its prefixes. The union of the legal colourings then
has a code and gives a common lower bound at the successor. This proves
[the successor step](../../../lean/TopologyByExample/Forcing/ForestNodes/Successor.lean).
The usual limit theorem finishes the
iteration, and `ForestSchedule.covered` extracts covered nodes in the
final extension.

## Choosing the cardinal characteristics

Hechler stages make $\mathfrak b$ and $\operatorname{cov}(\mathcal M)$
large. They and the specialisations preserve an eventually splitting
sequence from the ground model. Adding cofinally many Laver–Prikry stages
instead makes $\mathfrak s$ large. For the two rows with small $\mathfrak b$,
Canjar forcing adds unsplit reals while preserving an increasing unbounded
family, and the order avoiding narrow sets has a clustered colouring
that keeps both $\mathfrak b$ and $\mathfrak s$ small. The three rows
with small $\mathfrak b$ or small $\mathfrak s$ use compatibility traces
at the specialisation stages to preserve those bounds.

## Refined splitting

The [two refined splitting models](../../../lean/TopologyByExample/Forcing/TraceForest/Refined.lean)
have $\mathfrak c=\aleph_2<2^{\aleph_1}$ and no Souslin trees. Refined
splitting gives tree splitting, hence a completely normal compact Hausdorff
space which is not sequentially compact. This gives $\neg B$. In the first
row of the table above, the two negative answers come from different
models.

The [specialisation rule](../../../lean/TopologyByExample/Forcing/TraceForest/Rule.lean)
asks also for a sorting of the order of finite colourings. Thinness of the
trimmed forest gives this sorting. Cofinally many specialisation stages
suffice, since a name for a supposed Souslin tree is captured before
one of them. This leaves room to [schedule the Cohen blocks](../../../lean/TopologyByExample/Forcing/TraceForest/Blocks.lean)
at limits and the specialisations at second successors of limits.

* In `realised_noSouslin_cohen_power`, fill the other successor stages with
  copies of Cohen forcing. All factors have countable compatibility traces.
  The resulting extension has refined splitting, a traced filtration
  and $\operatorname{cov}(\mathcal M)>\aleph_1$. The last two give
  $\neg Tr$, so the model witnesses $\neg B$ and $\neg Tr$ together.
* In `realised_mathias_cohen_noTree_power`, put the Laver–Prikry order
  associated to each Cohen block immediately after it. Use later stages
  adding dominating and Cohen reals to make the bounding and covering
  numbers large. The proof that the pairs increase the splitting number
  uses [preservation of diamond](../../../lean/TopologyByExample/Forcing/FreeBranches/Diamond.lean)
  during the countably closed preparation.

The [matrix](matrix.md) records both signs in all six cells. To check a
pair of witnesses and the implication rules used, run
`uv run python -m topology_by_example.universes matrix --row realised_mathias_cohen_noTree_power --csv`.

This note was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
