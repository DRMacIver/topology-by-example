# Two cofinite points over a sum of lines

Caruvana, Clontz and Holshouser,
[*On traditional Menger and Rothberger variations*](https://arxiv.org/abs/2403.19789),
§5, Examples 5.1 and 5.7, use neighbourhoods with countable complements.
Here finite complements and a second exceptional point give an example
with different compactness and homotopy properties. For the homological
tools see Hatcher, [*Algebraic Topology*, Chapter 2](https://pi.math.cornell.edu/~hatcher/AT/ATch2.pdf),
§2.2 and Theorem 2A.1.

Write $E(X)$ for the cofinite-point extension. If compact Hausdorff
subspaces test closedness in $X$, each infinite subset contains an
infinite discrete subset. Indeed, either one of the tests meets that
set infinitely often or the tests certify that all its subsets are
closed. In $E(X)$ the discrete subset and the added point together
are compact Hausdorff. They detect failure of closedness at the
added point. Conversely in a Hausdorff test containing that point
every other point is isolated, giving reflection of the property.

[Apply the construction twice](../../content/families/cofinite-line-sums/index.md)
to a sum of infinitely many real lines. Choosing a cover member containing
the outer point leaves finitely many points to cover. An injective path
along any line may converge to either added point at its last instant.
Taking countably many lines therefore gives a strategically Rothberger
$k_3$-space with nonconstant paths for TBE-OP-11376.

Omitting one added point at a time gives two path connected open sets.
Their overlap has infinitely many path components. Mayer–Vietoris now
gives first homology that is not finitely generated over any nonzero
commutative Noetherian ring, in particular over the integers. This
also gives a witness for TBE-OP-11481. Assigning a group element to each line in the
overlap gives a transition function between two trivial bundles.
Loops changing charts on different lines realise the differences of
the assigned elements. Every countable group occurs as a quotient of
the fundamental group, ruling out commutativity.

The formal proofs also compute covering dimension two and compare the
countable and uncountable index sets. The general transfers for one
cofinite point are recorded separately.

The earlier [cofinite-point study](https://github.com/DRMacIver/topology-by-example/pull/1796)
already answers TBE-OP-11376 and TBE-OP-11481 with a single cofinite
point. The two-point construction uses its results for the single
extension. The two awards belong to that study.

This note was written by Codex (OpenAI’s AI model) working under the
direction of David R. MacIver.
