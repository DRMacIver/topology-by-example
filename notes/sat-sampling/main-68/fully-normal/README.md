# Fully normal spaces on the 68 main properties

See the [December checkpoint](checkpoint.md) for the latest counts, query engine results and work in progress.

The [restricted search](../quadruples/resolutions/search.cnf) gives 11,972
fully normal assignments. The [metric batch](../metric/README.md) ruled out
1,256 of these, including nonmetrizable cases of the dispersion theorem.
Of the remaining assignments, 773 already had [witnesses](prior.txt).
The [9,943 targets](rows.csv) are numbered from zero in file order.
The [ledger](coverage.csv) uses the same numbering. Blank entries are
unresolved. Run `uv run python notes/sat-sampling/main-68/fully-normal/replay.py`
to enumerate the original search, check the partition and verify the
witnesses against the unconditional catalogue.

Exclusions are tested separately. For each cited theorem the replay checks
its axiom context against the consistency records, removes the other cited
exclusion rules, and tests the assignment for unsatisfiability. In
particular, an exclusion under Martin’s axiom at $\aleph_1$ does not also
assume $2^{\aleph_1}>\mathfrak c$.

The [PFA size bound](../../../../content/theorems/pfa-lindelof-countable-tightness-weight.md)
accounts for 100 exclusions. The Proper Forcing Axiom has a stronger
consistency hypothesis than the other assumptions used here. Its
[consistency record](../../../../content/axioms/pfa.md) assumes a
supercompact cardinal. The replay uses the same axiom records as the
original restricted search. To omit that extra consistency hypothesis,
return those 100 cases to the unresolved set.

## Choosing examples to construct

After replay, run
`uv run python notes/sat-sampling/main-68/fully-normal/generators.py --steps`.
The report treats each unresolved row as a hypothetical space. It looks
for other rows obtainable by sums and closed-point wedges, using either
another unresolved row or a witnessed row in this ledger. It checks all
68 conclusions of each selected step using the catalogue's transfer
rules. Every operand is nontrivial since all targets are nondiscrete.

A direct target has no proposed recipe in this search. The conditional
rows follow by taking the closure of those direct targets. The cyclic
column counts anything still unreachable, including dependants of a
cycle. The ranking greedily chooses a direct or unreached target giving
the most additional rows after closure. For example, pass
`biconnected '~has-dispersion-point'` to restrict the choice of targets
while counting their effects on the whole ledger.

These are conditional lower bounds on what the chosen examples would
generate together. An exclusion of a proposed example leaves its
dependants unresolved. Rerun the report when the ledger changes.
The [apex wedge](../../../../lean/TopologyByExample/Operators/ApexWedge.lean)
requires compatible marked families and a retraction after deletion.
The 68 signs alone do not certify these hypotheses, so the search
does not assume them. The [fan and uniform tree example](../../../../content/spaces/fan-uniform-wedge/index.md)
verifies the hypotheses for row 7838.

## The seven countable cases

All seven are witnessed in ZFC. The first four are sequential spaces.
For the two of second category, take the sum of the rationals with
Arens space (4462) or the sequential fan (4463). The isolated points
give second category, and the rational summand prevents scatteredness.

The meagre cases need a different way of bringing in the rationals.
In [4460](../../../../content/spaces/rational-attachment/index.md) attach
a rational line at every point of Arens space. The copy of Arens space
still prevents the Fréchet–Urysohn property. In
[4461](../../../../content/spaces/rational-fan/index.md) replace the isolated
points of the sequential fan by rational lines. A sequence converging to
the vertex lifts to a convergent sequence for every choice of points on
the corresponding lines. This preserves the Fréchet–Urysohn property.
Both spaces are countable, T₁ and without isolated points, hence meagre.

For the last three start from the
[rigid tree layer](../../../../content/spaces/rigid-tree-layer/index.md).
Its product with Appert space gives 9847. The sum with Appert space
gives 9848 and the sum with a three-point discrete space gives 9849.
The product has no isolated points, while both sums have isolated points.
Only the last is extremally disconnected.

## Catalogue problems

A problem identifier in the exclusion column marks an open case. These
are counted separately from mathematical exclusions. For
[TBE-OP-1681](../../../../lean/TopologyByExample/OpenProblems/PearlTopologyProceedings2.lean#L662),
Arhangel’skii’s question A8, the replay checks all four hypotheses and
the failure of the conclusion. Countable cellularity means that every
disjoint family of nonempty open sets is countable. The definition of
cellularity takes the supremum of the sizes of those families. The
negative signs for both equality with and strict inequality below the
continuum force size strictly above the continuum. Thus any example in
one of these rows would answer A8 negatively. The converse need not hold.

For [Tall’s G4](../../../../lean/TopologyByExample/OpenProblems/CardinalInvariantsAndPartitions.lean#L635),
the replay checks first countability, hereditary normality, Hausdorff
separation, the countable chain condition and failure of hereditary
separability. The [Souslin line argument](../../../../lean/TopologyByExample/OpenProblems/Solutions/TallG4.lean)
establishes one consistency direction for the catalogue problem. It
does not witness the full rows. [Larson and Tall, Theorem 3 I(1)](https://www.math.toronto.edu/tall/publications/LT.pdf#page=3)
give a model ruling out all these rows. The latter direction is still
unformalised here, so these cases use the half-solved catalogue
problem rule and are kept out of the certified exclusion count.

For [TBE-OP-5151](../../../../lean/TopologyByExample/OpenProblems/FrontierMined/OtherProperties.lean#L268),
the space itself need not be separable. The
[dispersion argument](../../../../lean/TopologyByExample/Theorems/DispersionCore.lean)
gives the required subspace. Outside the closure of a countable
dispersion set, every point has a connected open neighbourhood missing
the set, hence is isolated. In a T₁ space such a point forms a component.
The closure is therefore a union of open components, so it is clopen.
If it were perfectly normal then so would be the entire space, by
taking the sum with its discrete complement.

The other reduction to TBE-OP-5151 uses
[scattered extremally disconnected spaces](../../../../lean/TopologyByExample/Theorems/ScatteredEDReduction.lean).
Their isolated points are dense, so countable tightness puts each
point in the closure of countably many isolated points. This closure
is clopen by extremal disconnectedness. If each of these separable
neighbourhoods were perfectly normal, a locally finite open refinement
would give perfect normality of the whole space.

For the [Lindelöf question](../../../../content/problems/lindelof-ccc-complete-normality.md)
the replay checks all five signs directly and verifies the conditional
example separately under diamond. That example establishes consistency
only for the five signs together. None of these open cases contributes
to the count of unconditional witnesses.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
