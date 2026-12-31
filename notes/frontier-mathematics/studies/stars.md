# Finite stars and stationary guessing

[Longer arguments](README.md) · [Earlier notes on F087](../arguments/star.md#f087)

**Conditional on stationary guessing and cardinal arithmetic.** Guessing the earlier neighbourhood tests controls the tail of the construction.

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Star-compact](../../../content/properties/star-compact.md) · [Tychonoff](../../../content/properties/tychonoff-space.md)

**Excluded**  [Countable chain condition](../../../content/properties/countable-chain-condition.md)

## Review of the argument

Requires a regular cardinal with the stated arithmetic and a stationary-set diamond principle. The lower projections give a finite star for small families. At a correctly guessed stage the tail coordinates agree eventually with each fixed finite neighbourhood test. This is a conditional argument. I did not check a consistency proof for its hypotheses.

## Working argument

I get a conditional positive answer using a guessing principle. I have not eliminated the extra assumption.

Assume a regular cardinal κ with κ greater than 2^ω₁, κ^{<κ} = κ, and diamond on the set S of ordinals below κ of cofinality ω₁. Here diamond means there are sets D_δ ⊆ δ for δ ∈ S such that for every D ⊆ κ the equality D_δ = D ∩ δ holds stationarily often.

Let K be the one-point compactification of discrete ω₁. Use the ambient compact space K × 2^I, with I the pairs (β,γ) satisfying β ≤ γ < κ. Call γ the level of that coordinate. Basic boxes use a standard clopen base of K of size ω₁ and finitely many bits. Let I_δ consist of the coordinates of levels strictly below δ.

Construct one point x_α at each successor α < κ and each α ∈ S. At all levels γ ≥ α prescribe

    x_α(β,γ) = 1 iff β < α.

At successors assign the K component and bits of lower levels so that every pattern on K × 2^{I_η}, η < κ, occurs. There are at most κ requests by cardinal arithmetic, so recursively reserve a distinct successor α > η for each request. Thus the resulting space X is dense in the ambient space. The isolated points of K give uncountably many disjoint nonempty open sets of X. It is Tychonoff by construction.

Every countable set A is closed. For x_α outside A choose γ at least as large as all indices involved. The bit (α,γ) separates x_α from every later point. If there are earlier points in A, choose β < α bounding their indices, possible since α is a successor or has uncountable cofinality. Then (β,γ) separates x_α from those earlier points.

Here is an observation that explains the guessing step. For any basic box cover of X and any fewer than κ of its members, finitely many cover members meet all the selected ones, in the sense that each selected member meets at least one of the finite family. Indeed the selected boxes depend only on K and levels below some η < κ. The projections of the entire cover onto these factors cover the compact product by surjectivity. Take a finite subcover of projections. Every selected box then intersects one of the finite family in the ambient product, hence in X by density. In particular any subset of X of cardinality less than κ is covered by the star of a finite family, by selecting one box per point.

At δ ∈ S decode the diamond guess as a family C_δ of basic boxes of levels below δ and a relation R_δ(F,α) between finite subfamilies F of C_δ and prior point indices α < δ. Use fixed coding of tagged boxes and tagged pairs (F,α) by ordinals below κ. For club many δ, codes below δ correspond exactly to objects built from levels and indices below δ. Indeed enumerate the base of K by ω₁, and close δ under the coding and decoding functions for finite tuples, taking δ > ω₁. This suffices to guess both a global family and a relation restricted to δ simultaneously.

In K × 2^{I_δ} take the closed sets

    closure {projection of x_α | ξ < α < δ and R_δ(F,α)}

for every ξ < δ and finite F ⊆ C_δ. If their intersection is nonempty choose a point of it to define the lower coordinates and K component of x_δ. Otherwise assign these arbitrarily. This completes the recursion.

Suppose a basic box cover C has no finite family whose star covers X. Define R(F,α) to mean x_α is outside the star of the union of F. For each finite F there are unboundedly many such α. Otherwise the remaining points are fewer than κ and can be covered by another finite family's star by the observation above. On a club of ordinals δ, witnesses below δ for every finite F using levels below δ are cofinal in δ, by closing under the function choosing the next witness after a given index. Also fix a subfamily of C of size ≤ ω₁ with dense union. This exists because no disjoint family of ambient boxes has cardinality greater than ω₁. Indeed every box contains an isolated K coordinate value, and at each fixed value the cube has countable cellularity by the finite Δ-system lemma. Take a maximal disjoint refinement by boxes and choose one containing cover member per box. All levels of this subfamily are bounded below κ.

Choose a correct δ on the indicated clubs beyond that bound. At this stage the displayed closed sets have the finite intersection property, using a witness for the union of finitely many F beyond all finitely many cutoffs. Hence compactness makes the intersection nonempty. For each finite F ⊆ C_δ, every ambient neighborhood of x_δ contains a prior witness for F. Indeed the lower coordinates and K are handled by the closure condition. Each prescribed higher bit (β,γ) agrees with x_δ on all sufficiently late prior indices, since either β ≥ δ or eventually β < α < δ.

Now a cover box U containing x_δ meets some V of the dense subfamily in X. But U contains a prior witness for F = {V}, a contradiction. Thus every basic cover works. Refining an arbitrary open cover to basic boxes and replacing the finite chosen boxes by containing original members proves star-compactness as asked.

The unresolved step for an unconditional construction is to remove the guessing hypothesis. The tail bits allow us to choose one cluster point at each stage while excluding every countable set of earlier points. Taking all candidate cluster points at the same stage would lose this separation for points within the stage. The argument above does not establish existence in ZFC alone.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
