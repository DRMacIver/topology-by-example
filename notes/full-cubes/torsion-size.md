# A space with exactly 2^𝔠 points and a torsion homeomorphism group

The [paired-leaf example](../../content/spaces/paired-leaf-order/index.md)
and [the compact extension](../../content/spaces/open-extension-paired-leaf-order/index.md)
are formalised, including the [orbit counts](../../lean/TopologyByExample/Spaces/FiniteSubsetOrder/LeafPairs/Repair.lean).
The [bound for coherent Alexandrov spaces](../../content/theorems/coherent-alexandrov-torsion-orbit-bound.md)
shows that the listed properties together with coherence would require leaving
the Alexandrov class. This does not settle the general existence question.

**Claim.** There is a T₀ space X with exactly 2^𝔠 points, a torsion homeomorphism group, nine homeomorphism orbits,
semiregular, of countable π-character and density at most 𝔠.

## The order underneath

Let I be a well-ordered set of order type the initial ordinal of 𝔠. Take the order P = G × {0,1,2,3} of the [finite-subset order](../../content/spaces/finite-subset-order/index.md),
for this I in place of the one there. G is the group of finite subsets of two copies of I under symmetric difference, and (x,a) < (y,b) iff a < b and x+y ∈ D_ab.
So |P| = 𝔠. What is used:

1. every automorphism of P is a translation by an element of G (this is where the well-order is used), so has order at most 2, and the four levels are its orbits;
2. each (g,a) with a < 3 is below (g,3), and level 3 consists of maximal elements;
3. no p ∈ P is below every point of level 3 (each D_ab is a proper subset of G).

## The space

X = P ⊔ L ⊔ S, where

- L = P × {0,1}: two *leaves* for each p ∈ P;
- S is the set of all functions f : G → {0,1}, so |S| = 2^𝔠.

Order X: P as above; (p,i) is above exactly itself, the q ≤ p in P, and the f ∈ S named next; f is below exactly itself and the leaves ((g,3), f(g)), g ∈ G.
This is a partial order. Open sets are the upper sets. Write U_x for the least open set containing x.

- **Size** 𝔠 + 𝔠 + 2^𝔠 = 2^𝔠. T₀, as it comes from a partial order.
- **Density, π-character.** Leaves are isolated and every U_x contains one. So L is dense, |L| = 𝔠, and {leaf} is a local π-base at each point below that leaf.
- **Semiregular.** Show int cl U_x = U_x. Let y ∈ int cl U_x, so U_y ⊂ cl U_x; a leaf in cl U_x is in U_x.
  If y ∈ P, both leaves of y are in U_x. A set U_f contains only one leaf of each (g,3), and U_leaf only one leaf, so x ∈ P, and (y,i) ≥ x gives y ≥ x.
  If y is a leaf, y ∈ U_x. If y = f ∈ S, then U_x contains a leaf of (g,3) for every g. If x ∈ P, then x ≤ (g,3) for all g, against 3. If x = f', then f' = f. x cannot be a leaf.
- **Homeomorphisms.** These are the order automorphisms h. The leaves are the maximal points. S is the set of non-maximal points with infinitely many points above, all of them leaves:
  a point (g,3) has exactly two points strictly above, and (g,a), a < 3, has (g,3) above. So h preserves L, S and P, and h|P is a translation. So h² fixes P pointwise.
  The leaves of p are the leaves whose largest lower bound in P is p, so h² preserves each pair {(p,0),(p,1)} and h⁴ fixes P ∪ L pointwise. A point of S is determined by the leaves above it, so h⁴ = id.
- **Orbits.** Translations of P extend to X. Exchanging the two leaves of p, for p in any subset of P, also extends to X, moving S accordingly. So P has 4 orbits, L has 4, and S is one orbit. ∎

## What this means for the six sets of 35

Six [sets of 35](frontier.md#sets-of-35-one-swap-away) contain a torsion homeomorphism group and cardinality exactly 2^𝔠. The question was whether the conditions in the claim exclude each other. They do not, in any model of ZFC. So the six sets are not ruled out this way.

**X is not the space those sets need.** By the separate check, X also fails meta-Lindelöf, weakly Lindelöf, the homeomorphism fixed point property, limit point compactness and countable extent.
These five are repaired by adding one point whose only neighbourhood is the whole space: every open cover then contains the whole space, every nonempty closed set contains the new point, and every homeomorphism fixes it. The conditions of the claim are kept, with one more orbit. (A second separate check covered this repair.)

It does not repair `coherent`, which all six sets contain: if f, f' agree on infinitely many g and differ somewhere, U_f and U_f' are compact and saturated, and U_f ∩ U_f' is an infinite set of isolated points.
Whether a space with all the properties, `coherent` included, exists is open. As a heuristic only: the usual repair (a point that is a limit of all infinite sets of leaves) seems to turn S into a subspace of a Cantor cube, and then countable tightness is in doubt. The remaining properties of the sets were not checked.
The other missing suppliers (24 of 32 by the earlier count) are untouched.

This note was written by Claude (Anthropic's AI model) and updated by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
