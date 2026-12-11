# Conjectures C1 and C2 of the 32-property finite-space search

Parcel I of the 32-property finite T₀ programme. The conjectures come from
[`full-property-extension.md`](full-property-extension.md). Throughout, a finite T₀ space is
identified with its specialization order, and open sets are upper sets. The fixed-point property
(FPP) for continuous self-maps is then the same as for monotone self-maps (`fixedPointProperty_iff`).
"Dimension at most one" is the Lean `DimAtMostOneSpace`: every point lies above at most two minimal
points (`dimAtMostOneSpace_iff`). It is not height at most one.

## Outcome

| Statement | Status | Lean |
|---|---|---|
| C2: a wedge of FPP spaces has the FPP | **true, at any wedge point** (maximal, minimal or neither), with the converse | complete |
| Observation: S(X) with X empty or disconnected lacks the FPP | **true** | complete |
| C1: dim ≤ 1 ∧ FPP ⇒ simply connected | **true** | complete, with exclusion rule |

All new Lean is in `lean/TopologyByExample/Wip/FiniteT0FullFixedPoint*.lean`. It builds with
`lake build --wfail` and passes `lake lint`, with no `sorry` and no `native_decide`. Every listed
theorem depends only on `propext`, `Classical.choice` and `Quot.sound`.

## C2: one-point unions

**Theorem.** Let `P` be a preorder covered by subsets `A` and `B` that meet in a point `p`, and
suppose every comparison between a point of `A` and a point of `B` passes through `p`. This is the
internal description of the one-point union of `A` and `B` at `p`. Then `P` has the FPP if and
only if `A` and `B` both have it.

*Proof.* The map `r_A` that is the identity on `A` and sends `B` to `p` is monotone, and it is a
retraction onto `A`. Since a retract of an FPP order has the FPP, this gives the forward direction.
Conversely, let `f` be monotone on `P`. Then `r_A ∘ f` restricted to `A` fixes some `a`. Either
`f a = a`, or `f a ∉ A`. In the second case `a = r_A (f a) = p`, so `f p ∉ A`. Applying the same
argument to `B` gives a fixed point or `f p ∉ B`. The point `f p` cannot lie outside both pieces,
so `f` has a fixed point. ∎

The common point is arbitrary, which answers the follow-up question: C2 holds for wedges at
minimal points and at arbitrary points as well. The search's wedge construction identifies two
maximal points, so it is a special case.

Lean: `orderFixedPointProperty_wedge_iff` and `fixedPointProperty_wedge_iff`
(`Wip/FiniteT0FullFixedPoint.lean`), with `OrderFixedPointProperty.of_retract`.

Exhaustive check (`work/finite-poset-study/I-explore.py`). We formed every one-point union, at
every pair of points, of two connected FPP posets with at most 10 points in total. That is
6,599,479 unions: 991,905 at two maximal points, 632,606 at two minimal points and 4,974,968 at
other pairs. None lacks the FPP.

## The suspension observation

**Theorem.** If the non-Hausdorff suspension `S(V)` has the FPP, then `V` is nonempty and
connected. Combined with the known `Suspension.orderFixedPointProperty`, this gives
FPP(V) ⇒ FPP(S V) ⇒ V connected.

*Proof.* If `V` is empty, `S(V)` is two incomparable points, and exchanging them is a fixed-point-free
map. Otherwise let `U` be a nonempty proper clopen subset of `V`, that is, a set that is both an
upper set and a lower set. Pick `u ∈ U` and `v ∉ U`. The map that exchanges the two suspension
points, sends `U` to `v` and sends `V \ U` to `u` is monotone and has no fixed point. ∎

Lean: `Suspension.connectedSpace_of_fixedPointProperty`,
`Suspension.not_fixedPointProperty_of_not_connectedSpace`. Exhaustive check: none of the 22,880
disconnected posets with at most 9 points has an FPP suspension.

## C1: dimension at most one

### Setting

Let `X` be finite of dimension at most one, with set of minimal points `M`. The principal open
sets `U_m = {x : x ≥ m}`, for `m ∈ M`, are contractible and cover `X`, and no point lies in three
of them. The **minimal-point multigraph** `H` has vertex set `M` and one edge for each path
component of `U_m ∩ U_n`, for `m ≠ n`. The groupoid van Kampen theorem for this cover gives
`π₁(X) ≅ π₁(H)`. This is the comparison behind `dimAtMostOneSpace_freeFundamentalGroup` (Brown
and Razak Salleh 1984, cited there). Hence a connected `X` is simply connected exactly when `H` is
a tree. The evaluator confirms this criterion on every connected dimension-≤ 1 poset with at most
7 points.

**Theorem (C1).** If `X` has dimension at most one and the FPP, then `H` is a tree, so `X` is
simply connected.

The FPP implies connectedness. It remains to rule out a double edge and a cycle of length at
least 3 in `H`. In both cases we write down a fixed-point-free monotone self-map.

### Double edges

Let `m ≠ n` be minimal, let `U_m ∩ U_n = C ⊔ D` with no comparisons between `C` and `D`, and pick
`a ∈ C` and `b ∈ D`. Define `f` by:

- `x ↦ b` if `x ∈ C`;
- `x ↦ n` if `m` is the only minimal point below `x`;
- `x ↦ m` if `n` is the only minimal point below `x`;
- `x ↦ a` otherwise.

This is a retraction onto the four-point circle `{m, n, a, b}` followed by the swap `m ↔ n`,
`a ↔ b`. It is monotone, and it has no fixed point. Monotonicity uses dimension at most one: a
point below a point of `C` lies above `m`, above `n`, or above both, and in the last case it lies
in `C`.

Lean: `not_orderFixedPointProperty_of_split_overlap` (`Wip/FiniteT0FullFixedPoint.lean`) and
`mem_of_orderFixedPointProperty` (`Wip/FiniteT0FullFixedPointForest.lean`).

### Cycles: a retraction onto a shortest crown

Let `G` be the simple graph on `M` in which `m ~ n` when some point lies above both (`minGraph`).
Suppose `G` has a cycle, and let `c_0, c_1, …, c_{k-1}` be a shortest one (`k ≥ 3`). Choose `e_j`
above `c_j` and `c_{j+1}`. The `2k` points `c_j` and `e_j` form a crown. Number its positions
modulo `2k`: `c_j` is at `2j` and `e_j` at `2j + 1`.

Let `d₀` and `d₁` be the graph distances to `c_0` and `c_1`. A point `x` above the single minimal
point `m` gets the doubled distances `D_i(x) = 2 d_i(m)`. A point above `m ≠ n` gets
`D_i(x) = 2 min(d_i(m), d_i(n)) + 1`. These are distances in the barycentric subdivision of `G`.
Put `δ = 1 + min(D₀, D₁)` and define the position

    p(x) = 1 + k                  if δ ≥ k,
           1                      if D₀ = D₁ (this happens only above c_0 and c_1),
           1 + sign(D₀ − D₁)·δ    otherwise.

**Claim.** `x ↦ crown point at p(x)` is a monotone retraction of `X` onto the crown. Composing it
with the rotation by one step gives a monotone map with no fixed point.

*Proof sketch.* The difference `D₀ − D₁` lies in `{−2, 0, 2}` and changes by at most 2 between
comparable points, so the sign never flips directly. Suppose `D₀ = D₁` at a point not above both
`c_0` and `c_1`. Then geodesics from the two ends of the edge `c_0c_1` close up into a cycle through
that edge, of length at most `δ`, so `δ ≥ k`. For a vertex this cycle has odd length `2t + 1`. For
an edge it is the path `c_0, c_1, …, v, u` of length `t + 2` beside a geodesic of length `t`. All
positions with `δ ≥ k` go to the antipode `1 + k ≡ 1 − k`. A shortest cycle is isometric, which
gives `p(c_j) = 2j` and `p(e_j) = 2j + 1`.

The two girth facts are derived from Mathlib's
`IsPath.exists_isCycle_length_le_add_of_ne`: two paths of different lengths between the same
vertices contain a cycle no longer than their combined length. Everything else is integer
arithmetic, checked by `omega`. ∎

Lean:

- `CrownRetraction.not_orderFixedPointProperty_of_crown` (`Wip/FiniteT0FullFixedPointCrown.lean`)
  states the construction with the distance facts as hypotheses.
- `dist_getVert_of_girth` (a shortest cycle is isometric) and
  `not_orderFixedPointProperty_of_not_isAcyclic` (`Wip/FiniteT0FullFixedPointGraph.lean`) discharge
  them.
- `minGraph_isAcyclic_of_orderFixedPointProperty` and `minGraph_isAcyclic_of_fixedPointProperty`
  (`Wip/FiniteT0FullFixedPointForest.lean`) give the final statements.

The construction was also tested in Python before formalization (`I-formula.py`). It was checked on
37,780 pairs of a graph and an oriented shortest cycle, including the Petersen and Heawood graphs
and random graphs with up to 16 vertices, and was always a monotone retraction. An independent
brute-force search (`I-retract.py`) found a retraction onto a shortest crown in all 2,533 random
multigraphs tried.

### From a tree to simple connectivity

The Lean proves the step from the tree condition to simple connectivity algebraically. It uses
the edge-path presentation of the fundamental group: generators are the strictly comparable
pairs, relators are the chains `a < b < c` and the edges of a spanning tree
(`EdgePath.fundamentalGroupMulEquiv`).

1. Suppose every edge labelling `L` in a group satisfying `L(a,b) L(b,c) = L(a,c)` is a
   coboundary, `L(a,b) = φ(a)⁻¹ φ(b)`. Apply this to the labelling by the generators of the
   edge-path group. The tree relators make `φ` constant, so every generator is trivial, so the
   fundamental group is trivial (`simplyConnectedSpace_of_cocyclesAreCoboundaries`).
2. On an acyclic graph, a labelling of the oriented edges with `t(n,m) = t(m,n)⁻¹` is a
   coboundary: take products along the unique paths from a root of each component
   (`SimpleGraph.IsAcyclic.exists_potential`).
3. Suppose the minimal-point graph is acyclic and the sets `U_m ∩ U_n` cannot be split. Then
   every labelling is a coboundary (`cocyclesAreCoboundaries_of_isAcyclic`). On `U_m` the
   labelling is the coboundary of `x ↦ L(m, x)`. The transition `L(m,x) L(n,x)⁻¹` is constant on
   `U_m ∩ U_n`, because it is preserved by comparisons and the overlap cannot be split. These
   constants label a forest, so step 2 makes them a coboundary, and the chart potentials glue.

Step 3 does not use the dimension hypothesis. A finite T₀ space whose minimal-point graph is
acyclic and whose overlaps cannot be split is simply connected once it is nonempty and connected
(`simplyConnectedSpace_of_isAcyclic`). Dimension at most one is used only to obtain these
conditions from the FPP.

Lean statements:

- `simplyConnectedSpace_of_dimAtMostOne_of_fixedPoint [Finite P] [DimAtMostOneSpace P]
  [FixedPointProperty P] : SimplyConnectedSpace P`, for the upper set topology of a finite
  partial order.
- `dimAtMostOneFixedPointSimplyConnected : ExclusionRule True`, with premises
  `(.dimAtMostOne, true)` and `(.fixedPointProperty, true)` and conclusion
  `(.simplyConnected, true)`.

These are in `Wip/FiniteT0FullFixedPointCoboundary.lean`, `Wip/FiniteT0FullFixedPointPotential.lean`
and `Wip/FiniteT0FullFixedPointSimplyConnected.lean`.

### Checks of C1

`I-explore.py` evaluated every connected poset with at most 9 points; at 9 points there are 183,231
posets. It found 48,550 at 9 points (5,574 at 8) of dimension at most one with the FPP. Every one
is simply connected by the evaluator and has a tree as its minimal-point multigraph.

The stored circle model with the FPP (`circle_model`, 14 points) has a point above four minimal
points, so its dimension is not at most one, as C1 requires. In particular, C1 shows that a
finite model of the circle with the FPP must have a point above at least three minimal points.

## Literature

- **Baclawski–Björner (1979)** proves the Hopf–Lefschetz theorem for posets (Theorem 1.1),
  acyclic ⇒ FPP, and Theorem 2.3. Their p. 271 reports that **Rival [Fixed point theorem for finite
  partially ordered sets, 1976] showed that for posets of length one, contractible, ℚ-acyclic,
  |P| has the FPP and P has the FPP are all equivalent**. We did not check this against Rival's
  paper, which is not held. Section 5 treats gluing along fibre maps (Theorem 5.2; Corollary 5.3,
  due to Duffus, Poguntke and Rival) and products. We found no statement about one-point unions.
- **Barmak** (*Algebraic Topology of Finite Topological Spaces and Applications*, §10.1). It proves
  that retracts inherit the FPP (in the proof of Proposition 10.1.1), that the FPP is a homotopy
  invariant of finite T₀ spaces (Corollary 10.1.4), and the Baclawski–Björner Lefschetz theorem
  (Theorem 10.1.6). It records the open problem of which spaces have finite models with the FPP,
  suggesting the circle as the first case. Nothing on wedges or dimension.
- **May** (both drafts held): no treatment of the fixed-point property for finite spaces.
- **Schröder, *Ordered Sets*** and Rival's paper are not held. Both are cited only as "not checked
  against the source".

How our results relate to the literature:

- The wedge theorem is a two-line retraction argument and is likely folklore. We found it in none
  of the held sources and claim nothing about its novelty.
- C1 is a dimension-one analogue of the length-one theorem attributed to Rival. Our proof reduces
  to the subdivided-multigraph case by the retraction `X → S(H)`, which sends a point to its
  minimal point or to its edge component and has an explicit section. Within that case it proves
  the needed direction of the length-one result directly, with an explicit retraction onto a
  shortest crown. We do not know whether this proof or C1 itself appears in the literature, and we
  claim neither as new.

## Rules usable as exclusions

- C1 gives `dimAtMostOne ∧ fixedPointProperty ⇒ simplyConnected`, proved as the
  `ExclusionRule True` `dimAtMostOneFixedPointSimplyConnected`. Its consequences are excluded
  too: nonabelian π₁, infinite π₁ and nontrivial H₁, since a simply connected space has trivial
  H₁. It accounts for 4 of the 11 width-3 gaps.
- C2 and the suspension observation concern constructions, not coordinates, so they give no
  exclusion clause. They certify witness values: the FPP of wedges in the witness generator, and
  the failure of the FPP for suspensions of disconnected spaces.

This note was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
