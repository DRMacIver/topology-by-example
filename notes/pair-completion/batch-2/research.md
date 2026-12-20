# Directed implications over all spaces

The question for distinct properties $P,Q$ is whether every space
satisfying $P$ also satisfies $Q$. We look for a space satisfying
$P\land\neg Q$, including the empty space. The reverse direction is
a different question. The other two cells of the square do not enter
these counts.

## What changed

At `cf7053e46` there were 305 properties and 92,720 directions.
The initial calculation found 85,420 ZFC counterexamples, 6,904 ZFC
implications and 298 directions with opposing conditional answers.
Of the [remaining 98](original.csv), 53 had only a conditional
counterexample, 35 only a conditional implication and **ten had
neither**. Using products of $\omega_1$ with countable
spaces gave seven counterexamples, bringing the list down to 91.

The ten with no answer were the two proximal questions, four
implications from winning strategies to 2-Markov Menger, two
Toronto questions about loops, and two manifold questions.
The two proximal questions went opposite ways. Every proximal
space [is shrinking](../../../content/theorems/proximal-implies-shrinking.md),
but a [proximal space of branches](../../../content/spaces/proximal-branch-space/index.md)
need not embed in a topological $W$-group. The
[fortissimo product](../../../content/spaces/fortissimo-product/index.md)
refutes all four memory implications. The
[fortissimo square](../../../content/spaces/fortissimo-square/index.md)
on the updated main branch also answers them.

In total the 98 yielded **54 counterexamples and two implications in
ZFC**, 33 pairs of opposing conditional answers and nine directions
covered by bounties. The second positive implication says that
[hereditarily realcompact spaces lie below every measurable cardinal](../../../content/theorems/hereditarily-realcompact-implies-below-measurable.md).
Of the 33, one concerns
[the weight of spaces of cardinality $\aleph_1$](../../../content/theorems/continuum-power-aleph-one-cardinality-aleph-one-implies-weight-at-most-c.md).
The bound by the continuum holds if $2^{\aleph_1}=\mathfrak c$
and fails under CH. The other 32 depend on measurable cardinals.

### Some of the ZFC constructions

* [Increasing words](../../../content/spaces/increasing-word-tree/index.md)
  and a [labelled almost disjoint family](../../../content/spaces/labelled-almost-disjoint-space/index.md)
  distinguish the lower levels of the $\alpha$ hierarchy. The proof of
  $\alpha_4\nRightarrow\alpha_3$ uses two labels on a maximal almost
  disjoint family.
* The [threshold space](../../../content/spaces/ordinal-threshold/index.md)
  separates selections from strategies. The
  [paired Moore space](../../../content/spaces/paired-moore/index.md)
  is Rothberger but fails even $\omega$-Lindelöfness.
* The [Fort plank](../../../content/spaces/fort-plank/index.md)
  separates Eberlein compactness from hereditary realcompactness.
  [Scattered ranks](../../../content/spaces/scattered-rank/index.md)
  separate perfect normality, even with $T_1$, from Dieudonné completeness.
* The [Bernstein graph](../../../content/spaces/ordinal-bernstein-graph/index.md)
  has countable extent but fails Lindelöfness, hence fails the D-space
  property. [Ranked supports](../../../content/spaces/ranked-supports/index.md)
  and [oscillating supports](../../../content/spaces/oscillating-supports/index.md)
  yield Lindelöf and hereditarily Lindelöf counterexamples to the D-space
  property, respectively.
* A [choice of marking](../../../content/spaces/branch-vectors/results/marking.md)
  removes the use of Martin's axiom from the
  [failure of cozero complementation](../../../content/spaces/branch-vectors/cozero-complemented.md)
  for a space of branch vectors.

## Seven additional properties

At `0f569288f` the list on main had grown to 312 properties. Of the
4,312 directions involving at least one added property, the first
combined audit left [28 with no answer](new-properties.csv). All 28
now have answers, 26 in ZFC and two with opposite conditional answers.

| Directions investigated | Count | Decisive evidence |
| --- | ---: | --- |
| Pointed contractions | 8 | [Hereditary connectedness](../../../content/theorems/hereditarily-connected-pointed-contractions.md), [local contractions](../../../content/theorems/pointed-contractions-imply-lc.md) and the [open extension of the descending circles](../../../content/spaces/open-extension-descending-circles/index.md) |
| Nontrivial point stabilizers | 6 | [Empty space](../../../content/theorems/empty-implies-nontrivial-point-stabilizers.md), [six-point order](../../../content/spaces/rigid-six-point-order/index.md) and [branching line](../../../content/spaces/rigid-branch-line/index.md) |
| Fan tightness, Pytkeev and Reznichenko | 6 | [Kannan fan](../../../content/spaces/kannan-fan/countable-fan-tightness.md), [ultrafilter space](../../../content/spaces/single-ultrafilter/pytkeev.md) and [almost disjoint family](../../../content/spaces/mad-limit/index.md) |
| Groupable $\omega$-subcovers | 8 | [Polish spaces](../../../content/theorems/polish-implies-omega-choose-groupable.md), Baire space and the two filter examples below |

For the last family use the coordinate cover of a space of filter
members. Gaps in the filter defeat every proposed grouping. Allowing
countable deletions from basic open sets makes every compact set
finite. The [finite selection construction](../../../content/theorems/gap-filter-finite-selections.md)
works both when $\mathfrak b<\mathfrak d$ and when
$\mathfrak b=\mathfrak d$. It gives an
[$\omega$-Menger and $k$-Menger counterexample](../../../content/spaces/menger-filter/index.md)
in ZFC. Under CH [single selections](../../../content/theorems/gap-filter-under-ch.md)
give an [$\omega$-Rothberger and $k$-Rothberger counterexample](../../../content/spaces/rothberger-filter-under-ch/index.md).
Under the Miller principles both
[$\omega$-Rothberger](../../../content/theorems/miller-omega-rothberger-implies-omega-choose-groupable.md)
and [$k$-Rothberger](../../../content/theorems/miller-k-rothberger-implies-omega-choose-groupable.md)
imply groupable $\omega$-subcovers.

## Questions still requiring a proof or model

The [research log](attempts.md) records more than half an hour of work
on each direction. These are gaps in the verified mathematics. A
literature search may reveal a solution. The identifiers refer to the
[problem catalogue](../../open-problems-survey/catalogue.json).

| Problem | Premise | Conclusion | Verified side | Available points |
| --- | --- | --- | --- | ---: |
| TBE-OP-11568 | Toronto | Cozero complemented | Yes under GCH | 40 |
| TBE-OP-11569 | Toronto | Strongly zero-dimensional | Yes under GCH | 40 |
| TBE-OP-11570 | Toronto | Finitely generated fundamental group | Neither | 40 |
| TBE-OP-11571 | Toronto | Semilocally simply connected | Neither | 40 |
| TBE-OP-11572 | $\alpha_{1.5}$ | $\alpha_1$ | No under CH | 120 |
| TBE-OP-11573 | $\alpha_2$ | $\alpha_1$ or, equivalently, $\alpha_{1.5}$ | No under CH for both | 120 |
| TBE-OP-11574 | Manifold without boundary | Admits a CW structure | Neither | 360 |
| TBE-OP-11575 | Manifold allowing boundary | Admits a CW structure | Neither | 360 |

The [equivalence](../../../content/theorems/alpha-two-universal-implications.md)
concerns the two universal implications. This accounts for nine directions
under eight bounties. The four previously known conditional sides are
recorded with points waived. All 1,120 points remain available.
The [countable reduction](../../../content/theorems/alpha-countable-frechet-test.md)
allows the $\alpha$ questions to be tested on countable Hausdorff
Fréchet–Urysohn spaces. The further [Toronto](toronto.md) and
[manifold](manifolds.md) arguments are informal.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
