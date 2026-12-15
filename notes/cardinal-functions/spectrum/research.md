# The Classic Six spectrum at singular density

## The last GCH order

For 01122102 the space has to be first countable and Hausdorff, with
c = L = 𝔠 < d = w = |X|. It suffices to construct a space of size 𝔠⁺
with c,L ≤ 𝔠. A discrete summand of size 𝔠 gives equality.
The bound |X| ≤ d^χ forces d = 𝔠⁺, and w ≤ |X|χ gives the weight.

Use a regular κ = 𝔠 with 2^{<κ} = κ and 2^κ = κ⁺. The branch construction
chooses κ⁺ binary branches of length κ. The levels have natural number
colours. From every family of more than κ distinct tuples of branches of
fixed finite length we want two that first differ at arbitrarily high
colours simultaneously, ignoring equal positions. Here the pair can
depend on the requested lower bound. A recursion avoiding closed nowhere
dense sets of tuples gives this property. The tests of two branch labels
merge at intensity n if their first split has colour at least n. Special
labels at limits of countable cofinality ensure that no large family of
ordinary labels can avoid the special neighbourhoods.

The general construction uses a preorder with strengthening upwards.
Each label has a sequence of increasing tests, eventually incompatible
for different labels. Layers are finite lists of past intensities.
A point in each layer carries a label. Ordinary labels also supply histories
of conditions, surjectively onto the finite lists, padded as necessary.
Special histories are empty. A neighbourhood prescribes the history, the
current label test and a minimum intensity. Extensions strengthen conditions,
preserve previous intensities and may increase the last one. Thus tests give
a decreasing open local base. Disagreeing past intensities separate points,
and in unequal lengths one can exceed the intensity recorded at the next
position. Within a layer use eventual incompatibility.

For cellularity thin to one layer and intensity. Compatibility in finite
powers gives two conditions with a common extension, realised one layer
later by the history map. For the Lindelöf degree cover the special points
first. Each layer then has at most κ uncovered ordinary points by capture.
There are only countably many layers. The arithmetic assumptions are
available under GCH, completing that classification.

## Reaching singular density

In a forcing extension the small parameter can instead be ℵ₁ and the
family can have size μ = ℵω above 𝔠. Small prefix levels are essential.
One needs the splitting property after adding reals, so the earlier
generic construction allows a Cohen condition as an extra label.
The pair of tuples must be compatible on those labels as well. If a
name for an unmatched family were too large, take all ground tuples
and conditions forcing membership. A matching pair with compatible
conditions would coexist in an extension through their common refinement.
Thus the projection in the ground has size at most ℵ₁, and the injection
bounding it still bounds the family in the extension.

The construction also works for the countable power, with weight and
density μ and size μ^ℵ₀. A finite sum now permits separate choices of c,
L and w. The one-layer version with isolated ordinary points controls c.
To increase weight, cross with a convergent sequence and remove the
vertical sequence from basic neighbourhoods at selected limit points.
A pair comprising a refined basic set and an ordinary basic set witnessing
the puncture determines the point whenever the sequence is deleted.
Counting these pairs bounds the size of the selected set by the refined
weight. Conversely one puncture per selected point and basis element
suffices. For L > μ take a dense subspace of size L containing an original
dense set of size μ, and make the complement of that dense set closed
discrete by refining neighbourhoods. For L ≤ μ use the scheme on L labels.
The sums are checked in LargePowerSingularSum.

## Accounting

The 2759 previous simultaneous orders, the last GCH order, five orders
with χ > |X| > 𝔠, three with χ = ℵω, and 54 more at singular density give
2822. The kernel checks distinctness and the countable power test. Every
one is realised under the common hypothesis of SpectrumCoverage and the
count agrees with the list passing the test. The separate certificate
exactSpectrum includes the bound κ^ℵ₀ ≤ κ⁺ above the continuum, so those
are all the orders under the certified hypotheses.

Of the remaining 32, the 28 with one level between density and size use
μ⁺ < μ^ℵ₀. The other four use μ⁺⁺ < μ^ℵ₀. The construction of a single
model of the hypotheses for all 2854 has an explicit initial model input.
See relative.md. The reductions concern hypotheses about sets and arithmetic.
They do not formalise the entire topological classification inside a model.

## Questions

* [TBE-OP-11160](../../open-problems-survey/catalogue.json) records the
  ZFC question for 01122102. The branch family of all branches fails the
  split condition since one colour occurs on κ levels, which already
  support a large family of branches. The walk colouring for 01122202
  allows high cross colours on every pair of sets of size 𝔠⁺, obstructing
  the separation of special points. The ordinary Lindelöf bound alone
  holds in the construction of 01222102. See the related hereditary
  consistency result of [Juhász, Soukup and Szentmiklóssy](https://www.renyi.hu/~soukup/setop/clin/clin.pdf).
* TBE-OP-11161 asks for a formalisation of the common initial model input.
  [Jech, Theorem 36.5(i)](https://fa.ewi.tudelft.nl/~hart/onderwijs/set_theory/Jech/36-forcing_and_large_cardinals.pdf#page=5)
  gives GCH below μ = ℵω and 2^μ = ℵ_(ω+3) from a supercompact. Code a
  subset of μ by its restrictions to the ℵₙ. Each restriction has at most
  μ possible codes, giving the required countable power. This is a known
  mathematical route. The missing formal argument is common to the 32
  orders because they use exactly the same family and power gap.

Written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
