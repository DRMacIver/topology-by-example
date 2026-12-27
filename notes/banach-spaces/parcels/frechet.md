# From Banach spaces to Fréchet spaces

The [separable proof](../../../content/spaces/real-power/results/frechet-spaces.md)
is formalised in `Banach.FrechetSpace`. It takes the Banach-space theorem
as input. The argument for arbitrary density is described below.

1. Write P for the countable product of lines. The projection P × P → P
   can be approximated by homeomorphisms with any prescribed open
   neighbourhood of the diagonal as error. First build an isotopy from
   interleaving the two sequences to preserving the first entry and
   interleaving the remaining first sequence with the negative of the
   second. After the first entry, turn each pair (v,u) into (u,−v)
   simultaneously by turning on the coefficients of three successive
   shears that factor a quarter turn. Recursion gives consecutive
   paths preserving successively longer prefixes.
2. A prefix of length n is good if all continuations of that prefix are
   close to one another. Use the interior of this condition in the space
   of prefixes. Every sequence eventually has such a prefix. Choose
   continuous nonnegative functions vanishing exactly off these open
   sets. Add their values at the prefixes up to n and multiply by 2ⁿ
   to get a weight wₙ. This depends only on the prefix, at least doubles
   at each step and eventually exceeds one. On the closed region where
   wₙ first reaches one, use path n with parameter max(0,2−wₙ).
   These regions are locally finite, and adjacent formulas agree where
   both apply. The inverse is given by the same rule on the output,
   since the prefixes are unchanged.
3. A continuous linear map T with dense image between two separable
   infinite-dimensional Banach spaces is approximable by homeomorphisms.
   Given a positive Lipschitz error function r on the target with
   Lipschitz constant less than one, thicken the graph to the open tube
   ‖Tx−y‖ < r(y). Over y the fibre in x is open convex and admits a
   continuous choice of centre by approximate lifting. Its gauge gives
   a continuously varying homeomorphism with the whole source. Over x
   the fibre is star-shaped at Tx with continuous radial function, by
   the strict Lipschitz bound. Each projection is therefore the projection
   of a product with P, and can be approximated as in the first step.
   Compose an inverse approximation on the left with an approximation
   on the right. The three errors can be made smaller than any prescribed
   tolerance at Tx.
4. For a Fréchet space take increasing continuous seminorms defining its
   topology. Its Banach completions form an inverse sequence of linear
   contractions with dense image. If some completion has infinite
   dimension, discard the earlier ones. Identify each stage with the
   first by homeomorphisms chosen recursively. At each step the next
   homeomorphism should agree with the previous one applied after the
   bonding map to within 2⁻ⁿ in the first stage and also after transport
   back to the previous stage. This is exactly the variable control in
   step 3. The forward maps converge uniformly. In the reverse direction,
   the maps back to any fixed earlier stage converge uniformly by
   contraction. The limits are inverse by density and completeness.
5. If every completion is finite-dimensional, there is a countable
   family of linear measurements inducing the topology. Retain an
   independent spanning subfamily. Its image is dense in the product
   by surjectivity on every finite set of coordinates and closed by
   completeness. Infinite dimension forces infinitely many coordinates.

## Varying densities

The Banach completions can have different densities. With dense range
from Y to Z, the tube still admits an identification with Z × Y over Z.
The projection to Y can be approximated by homeomorphisms since d(Z) ≤ d(Y).
This gives a homeomorphism from Y to Z × Y whose Z-coordinate
approximates the bonding map. See `General.DenseMap`.

At stage n identify the completion with the product of the first n + 1
completions. Control errors after truncation and after applying the previous
inverse. The two limits in step 4 now converge coordinate by coordinate.
This is `Frechet.homeomorph_product_of_splittings` in `General.ProductLimit`.
After the initial finite-dimensional stages are discarded the result is
a product of infinite-dimensional Banach spaces.

In `General.ProductModel` the product is identified with the Banach ℓᵖ
sum for every finite exponent in the Banach range. The sum absorbs each
factor with control on the projection, hence absorbs the whole product.
In the other direction embed the sum in the product by recording all
coordinates and the norm. Convergence in the coordinates together with
convergence of norms controls the tails for finite p. The product absorbs
the extra real coordinate. Adjoining reciprocals of distances to the
closed pieces of the complement makes an embedded completely metrizable
copy closed. The product absorbs these extra countably many coordinates
as well. The shrinking theorem applied in `General.Absorption` gives
the homeomorphism. The [Banach classification](torunczyk.md) now applies.

This brief was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
