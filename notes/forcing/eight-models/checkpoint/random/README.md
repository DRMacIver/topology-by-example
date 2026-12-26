# Measure representations of forcing

Goal: Convert statements that hold at almost every point of a `MeasureRep`
into forcing statements relative to a condition, or statements at every
generic. This permits composing the capture Q-set recipe with **actual**
one-random-real forcing. It removes a repeat construction of the initial
model in `UniverseSpectrum/Rows/Capture` and isolates the tree question.

## Proof

Fix a measure representation of a forcing P in a countable transitive
model M. Almost every point x gives a generic filter G(x). For any nonzero
ground Boolean value a, its regular open contains a condition p. At each
point of the positive set representing p where G(x) is generic, G(x)
hits a. Conversely no generic hits bottom. Thus positive Boolean values
are exactly those seen on sets of positive outer measure. Apply this to
a ∧ ¬b to see that implication at almost every point reflects a ≤ b.
For the principal value of p the point test is just membership in the
set representing p. The Boolean truth lemma now gives the result for
formulae with name parameters. A signed list uses the meet of the values.
The same result holds for any endpoint predicate recognised by such a list.
It does not assert that arbitrary external properties of generics transfer.

For one random real take the conjunction of the predicates small category
cover, small splitting number and existence of an uncountable Q-set.
Use their closed sentences and the almost-everywhere results of
`CaptureSmall/{Cover,Split,QSet}`. Preservation of the first uncountable
ordinal follows from ccc, and preservation of a large bounding number from
random bounding. In a ground satisfying these assumptions and failure of
Borel's conjecture the other fields are forced as in `CaptureSmall/Model`,
except for the status of Souslin's hypothesis. When a binary Souslin tree
already exists it remains Souslin. Thus over 2 Q T every generic for this
forcing gives 6 Q T. The splitting number changes, so the step is strict.
For a ground without a tree an argument that no tree appears is still needed.
The available Laver argument over MA does not apply to a small covering
number. The December redesign explicitly rules out the 6 Q S shortcut.

For the second client, consider a pure formula applied to the generic set
and a sequence of ground parameters. Give it the environment consisting
of the canonical generic name and the check names of those parameters.
Its truth has a Boolean value as above. For a definable map on sequences of
coins that pulls null sets back to null sets, suppose that above two
conditions almost every point belongs to one of a specified ground family
of conditions. The assertion that the image of the generic misses all of
these conditions while meeting both of the first two is a pure formula.
It fails almost surely by the null-set hypothesis and therefore fails
at every generic. Apply this to directedness and meeting a dense set as
in `RandomAutomorphisms/Homogeneity`. There is no need to find a condition
forcing a counterexample or to handle its positive measure separately.

## Integration

The staged files are in `lean/TopologyByExample/Wip/RandomSH/`.
`Measure.lean` belongs at `Forcing/Boolean/Measure.lean`.
`Model.lean`, `Homogeneity.lean` and `Capture.lean` replace the files in
`Forcing/CaptureSmall/`, `Forcing/RandomAutomorphisms/` and
`Forcing/UniverseSpectrum/Rows/` respectively. Replace imports of
`Wip.RandomSH.Measure` by `Forcing.Boolean.Measure` and
`Wip.RandomSH.Model` by `Forcing.CaptureSmall.Model`.

Targeted `lake build --wfail` passed for `Measure`, `Model` and
`Homogeneity` at 01:28 UTC. `Capture` still awaits the large model build.

Authored by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
