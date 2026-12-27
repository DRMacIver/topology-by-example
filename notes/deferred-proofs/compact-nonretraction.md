# A compact Mal'tsev space outside the compact group retracts

Arhangel'skii's Problem 4.4 in *Recent Progress in General Topology II*
asks whether each nonempty compact Hausdorff Mal'tsev space is a
retract of a compact Hausdorff group. This is TBE-OP-1168. A negative
answer by R. Cauty, *Espaces de Maltsev compacts qui ne sont pas des
rétractes de groupes compacts*, Bull. Polish Acad. Sci. Math. 46 (1998),
67–70, is reported in [Peter Flor's review](https://zbmath.org/0893.22002).
The review was checked. The original article was unavailable.
The proof here uses a different construction.

## The space

Take a countable product P of the group of unit quaternions. Let
m₀ = 7 and mᵢ₊₁ = mᵢ⁶. Act on P on the left by sequences of complex
scalars uᵢ with uᵢ raised to the power mᵢ equal to one and uᵢ₊₁
raised to the power mᵢ⁵ equal to uᵢ. These equations give a closed
subgroup. Its orbit space X is compact Hausdorff.

The construction in [Procyclic](../../lean/TopologyByExample/Theorems/MaltsevCompact/Procyclic.lean)
uses pairs of points in coordinate i + 1 to supply the output in
coordinate i. Each pairing transforms by the product of the two
earlier characters. Reversing the middle character and pairing
twice gives a map B of three variables transforming by u v⁻¹ w.
Put R(x,y) = B(x,y,y)⁻¹ x and S(y,z) = B(y,y,z)⁻¹ z. These are
invariant and R(y,y) = S(y,y). Consequently

    B(x,y,z) R(x,y) R(y,y)⁻¹ S(y,z)

descends to X and gives x when z = y and z when x = y. These are
the two Mal'tsev identities.

## Obstruction to a retraction

Choose a nontrivial seventh root of unity u. A retraction from a
compact group would give a compact connected matrix group H with
a central element c satisfying c⁷ = 1, a zero winding condition,
and a continuous F from H to the unit quaternions satisfying
F(cg) = u F(g). The reduction uses a finite covering group and
a matrix quotient. See [ScalarMatrix](../../lean/TopologyByExample/Theorems/MaltsevCompact/ScalarMatrix.lean).

Two arguments meet in [Nonretraction](../../lean/TopologyByExample/Theorems/MaltsevCompact/Nonretraction.lean).

* Zero winding gives a logarithm with integral simple-root coordinates.
  Reduction of the Cartan system gives a power of c, with exponent
  prime to seven, in the subgroup generated using the special unitary
  constructions. Scalar lifts on the chains supply the needed cases.
  Bézout's identity puts c itself in the subgroup.
* The equivariant K-theory argument detects a class on a tower of
  unitary frames. Equivariance of F would give a two-row relation
  between classes on that tower which is ruled out by the Moore
  space calculation and the relative injectivity theorem. See
  [Obstruction](../../lean/TopologyByExample/Theorems/MaltsevCompact/K/Obstruction.lean).

Thus X admits no such retraction. The closing argument needs only
continuity of the two maps and their left-inverse identity.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
