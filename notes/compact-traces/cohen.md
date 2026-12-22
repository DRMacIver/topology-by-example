# A Cohen model for the prediction hypothesis

## Scope

The [finite observation argument](../../content/theorems/cohen-finite-tests.md)
now has a Lean proof. It gives a single countable transitive model of
escape from finite positive observations and cov(ℳ) > ℵ₁. The conjunction
has a closed sentence, proved faithful and independent in
`Forcing.CohenEscape.independent`. Its negative model satisfies CH.

The [singleton test argument](forcing/research.md#separating-prediction-at-fixed-large-covering-number)
also separates finite observation escape itself. In
`Forcing.CohenEscape.escapeIndependent` both models have cov(ℳ) > ℵ₁.
The negative model satisfies MA(ℵ₁), which makes 𝔟 too large for escape.

The [translation to tables](../../content/theorems/finite-tests-stationary-escape.md)
proves stationary escape from this form of prediction. The resulting
[space](../../content/theorems/stationary-escape-k-rothberger.md) has size
and compact cofinality ℵ₁. The alternative assumption MA(ℵ₁) also
raises cov(ℳ) but precludes such a space. The certificate
`Forcing.CohenEscape.smallCounterexampleSplit` concerns these two
hypotheses. The implications about spaces are proved separately in Lean.
The direct product argument below gives the original motivation and
allows any κ ≥ ℵ₂. The formal proof uses κ = ℵ₂ and binary Cohen reals.

## Why the dependence on the stage matters

At stage α the total information available to a bound is the restriction
of a table to pairs (s,n), where s is a finite subset of α and n is a
natural number. An answer is a countable ordinal and two natural numbers.
The output for a fixed natural number is determined at each table by
finitely many allowed entries. Those entries can depend on the table.

Stationary escape says that for any stationary S and family of such bounds
T indexed by S there are functions g indexed by S such that for each
table t, stationarily many α in S satisfy gα ≰* Tα(t).
An unbounded family of size ℵ₁ beats each fixed real somewhere. In the
application the enumeration of α and the choices of points above its
gates both vary with α. Consequently an unbounded family alone has no
immediate application to the sequence of different bounds. This is the
remaining step for this approach even in the case 𝔟 = ℵ₁ < 𝔡.
When ℵ₁ < 𝔟, the finite-pool predictor used here is itself impossible.

## An informal forcing argument

Force with finite partial functions from κ × ω to ω, where κ ≥ ℵ₂.
The countable chain condition preserves cardinals and stationary subsets
of ω₁. Every name for an ordinal value can be decided by a countable
maximal antichain, so it uses only countably many coordinates in κ.

Work in the extension. Fix S and T as above. For stages in S, code each output by all
finite partial tables on allowed entries that force a constant value
on their cylinder, together with that value. Here a cylinder consists
of the tables extending the given finite assignment. Every table is
covered by such a cylinder for each output. The collection of possible
records over all stages and outputs has cardinality ℵ₁ and is available
in the ground model, since finite sequences of ordinals are absolute.
Thus the code and S together are supported by at most ℵ₁ coordinates,
by taking a countable deciding antichain for each membership question.
In particular there is no presupposition that the rule T itself belongs
to the ground model.

Fix, in the ground model, an injection j from ω₁ into the unused
coordinates. To justify the order of these choices, take the supports
from the names for the code and S. Their union is already a ground-model
set of size at most ℵ₁. Use the Cohen real at j(α) as gα.

Now take an arbitrary table t, with a name, and any club C of ω₁ in the
extension. For each entry choose in the ground model a countable support
deciding its answer. There is a club of α such that for every finite
s contained in α and every n, the support for (s,n) avoids j(α).
Indeed, for each β strictly bound all the indices ξ for which j(ξ)
occurs in the supports of entries with s contained in β+1. There are
only countably many. Take nonzero limit ordinals closed under this
function. Choose α in S and in this club and C.

In the intermediate extension omitting j(α), the code and the
restriction of t to the allowed entries at α are available together.
For the latter use the ground-model sequence of deciding antichains.
Each output is read by finding a matching record. Existence of a match
is absolute since each matching record is finite, and the value is
unique. Thus Tα(t) is in this intermediate extension. Product factoring
leaves gα Cohen generic over it. For any prescribed lower bound one
can choose a later, still unspecified position and give it a value
larger than Tα(t) there. Density proves gα ≰* Tα(t), as required.
Since C was arbitrary this proves the asserted stationarity.

Finally, any family of ℵ₁ reals is supported on at most ℵ₁ coordinates.
A fresh Cohen real escapes all of them, giving 𝔡 > ℵ₁. The same argument
with codes for meagre sets gives cov(ℳ) > ℵ₁. Enlarge each meagre set
to a countable union of closed nowhere dense sets coded by trees.
The property of being a nowhere dense tree is absolute here, since
each finite stem must admit an extension outside the tree. The fresh
Cohen real avoids every such coded union. In particular this argument
applies in a model where CH and hence diamond fail.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
