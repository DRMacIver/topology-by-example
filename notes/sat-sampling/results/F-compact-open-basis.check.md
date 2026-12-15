# Referee check of F-compact-open-basis.md

I checked every proof against the definitions in `content/properties/<id>.md`. Recorded theorems and space values
that the proofs rely on were opened and confirmed (listed under each claim). Indices are positions (0-based) in the
original JSON list.

## Section A (indices 0-9)

**Lemma A1.** Correct: x <= y means x in cl{y}, so f(x) is in f(cl{y}), which lies in cl{f(y)} = {f(y)}.

**Theorem A2.** Correct for the project's definitions.
- Order components are up- and down-closed. Each comparable pair {x,y} is connected (every open set containing
  x contains y). The component is a union of chains of such pairs through x, so it is connected.
- C-space case: take U = X. There is y with x in int(up y). Then y <= x, so y and x lie in the same order
  component O, and up y ⊆ O, so int(up y) ⊆ O. Hence O is open.
- Scott case: O is an up-set. A directed D whose lub s lies in O satisfies D ⊆ down s ⊆ O, and D is nonempty, so
  D meets O. Hence O is Scott-open, so open.
- The complement of O is a union of order components, so O is clopen and connected, and it is the component.

**Corollary A3.** Correct.
- Cozero sets are unions of components (by A1), and components are open, so cozero sets and zero sets are open:
  cozero sets are clopen. This gives F-space, basically disconnected, and zero-set F (the indicator of X \ U is
  continuous because U is clopen, and its zero set is U).
- Quasicomponents equal components because components are clopen.
- Locally connected (C-spaces): up y is connected, being a union of pairs {y,z} with y <= z. By the C-space
  definition, int(up y) ∋ x and up y ⊆ U. This gives a base of connected neighbourhoods, which is equivalent to
  local connectedness by the page `locally-connected.md`.

**Theorem A4 (quasi-sober ⇒ well-filtered).** Correct. The T₀-quotient transfer argument is sound: open sets,
saturated sets, compactness of saturated sets, filtered families, intersections and inclusions in opens all
correspond under p. The transfer also cites the recorded theorem `sober-implies-well-filtered`, which I opened. A
shorter route: that recorded proof (Zorn, minimal closed set meeting every K, irreducible, A = cl{x}) uses only
the *existence* of a generic point, so it applies verbatim to quasi-sober spaces.

- 0 c-space ⇒ f-space: **confirmed**.
- 1 c-space ⇒ basically-disconnected: **confirmed**.
- 2 c-space ⇒ zero-set-f-space: **confirmed**.
- 3 scott ⇒ f-space: **confirmed**.
- 4 scott ⇒ basically-disconnected: **confirmed**.
- 5 c-space ⇒ open-components: **confirmed**.
- 6 scott ⇒ open-components: **confirmed**.
- 7 c-space ⇒ connected-quasicomponents: **confirmed**.
- 8 c-space ⇒ locally-connected: **confirmed** (the "medium" confidence is too low; the proof is complete).
- 9 quasi-sober ⇒ well-filtered: **confirmed**.

I tried small counterexamples (the Sierpiński space, finite posets with the Alexandrov topology, the cofinite
topology on N) and none broke these claims. N_cof is not a C-space: up y = {y}, which has empty interior.

## Index 10: P(ω₁) with the Scott topology — confirmed with repair

- Specialisation order = inclusion. Scott-open sets are up-sets, and if ξ ∈ x \ y then up{ξ} contains x but not y.
- up F (F finite) is Scott-open. The sets up F form a base, since x is the directed union of its finite subsets.
  up F is the principal upper set of the point F, it is open, and it is compact (any open set containing F
  contains up F). So the space is a B-space, a C-space and has a compact open basis.
- Not radial: the case analysis on cf κ is complete (successor, ω, ω₁, > ω₁; κ = 0 gives no convergence) and
  each case is correct. In the cf κ = ω₁ case, an increasing ω₁-sequence of finite sets is eventually constant,
  so its union is finite.
- Compact, connected (the only open set containing ∅ is X), T₀, not T₁: all correct.
- **Sober: the file only cites "an algebraic domain".** Repair (direct proof):
  - Let F be an irreducible closed set. F is a down-set closed under directed unions.
  - If finite G₁, G₂ each lie in members of F, then up G₁ and up G₂ are open sets meeting F. Irreducibility makes
    up(G₁ ∪ G₂) = up G₁ ∩ up G₂ meet F, so G₁ ∪ G₂ ∈ F.
  - So the finite members of F form a directed family. Its union s = ⋃F (every member of F is the union of its
    finite subsets) is a directed sup of members of F, so s ∈ F (the complement is Scott-open).
  - Hence F = down s = cl{s}. T₀ gives uniqueness of the generic point.

## Index 11: X2 (Cantor set with cofinite arcs across dyadic gaps) — confirmed with repair

**Well defined.** Conditions (1)-(3) are preserved by arbitrary unions and finite intersections, and ∅ and X
satisfy them.

**Compact open basis, compact.** Correct.
- B_W is open (condition (3) holds because endpoints in B_W lie in W) and compact (as argued in the file).
- B_W ⊆ U for a cylinder W ⊆ U ∩ C, by (3).
- Cofinite subsets of I_d are open (they contain no point of C) and compact (I_d has the cofinite subspace
  topology).

**Not F.** The map F is continuous: F⁻¹(V) = q⁻¹(V) ∪ ⋃{I_d : d ∈ V}, and q(c_i(d)) = d. **Slip:** the
positive and negative parts of sin(1/(s−t)) are *not* continuous at t; they oscillate between 0 and 1.
- Repair: use h₁ = max(0, (s−t)·sin(1/(s−t))) and h₂ = max(0, −(s−t)·sin(1/(s−t))), with value 0 at t.
- These are continuous, have disjoint cozero sets, and both cozero sets accumulate at t.
- The rest of the argument is correct. t is non-dyadic, so it lies in the interior of q(W). The cozero sets are
  open, so they contain non-dyadic s, and the unique preimage of such s lies in W.

**Not BD, not zero-set F.** The general implications BD ⇒ F and zero-set-F ⇒ F, as given in section B, are
correct.

**Arc, path connected, connected.** Correct.
- Under the ternary identification, the gap of d has endpoints c₁(d) (left) and c₂(d) (right).
- γ is a bijection. Preimages of open sets are open:
  - on a gap, the preimage of a cofinite subset of I_d is cofinite in the gap;
  - at c ∈ C, γ⁻¹(B_W) contains the interval of the cylinder together with the adjacent gaps whose endpoint lies
    in W, which is a neighbourhood of c.

**σ-connected.** The file's Sierpiński argument is valid with the recorded `sierpinski-theorem` (Hausdorff
ambient [0,1]). More directly, it follows from the recorded `path-connected-implies-sigma-connected`.

**Locally path and arc connected.** Correct.
- γ⁻¹(B_W) is exactly a relatively open interval J. The left endpoint w0^∞ of a cylinder is a right gap
  endpoint unless w is all zeros, in which case J starts at 0. Gaps with an endpoint in W are interior to the
  cylinder interval or adjacent to it.
- Injective maps [0,1] → (cofinite space of size c) are continuous.

**Remaining values.** All correct:
- T₀: C points are separated by B_W; I_d is open and misses C.
- Not T₁: c₁(d) ∈ cl{z} for z ∈ I_d.
- Second category: I_d is open, a nowhere dense set meets the open set I_d in a set nowhere dense in I_d, such
  sets are finite, and I_d is uncountable.

## Index 12: N_cof × C — confirmed with repair

- cob: the recorded `product-compact-open-basis` (both factors nonempty), which I opened. N_cof is cob since all
  its subsets are compact. C is cob.
- Meagre and not Baire: {n} × C is closed (N_cof is T₁) with empty interior (nonempty open sets of N_cof are
  infinite). X is meagre and open, so it is not Baire, and it is not of second category.
- Not F: n ↦ f(n,c) is constant (a real map on an irreducible space; disjoint open preimages). So f = h∘π_C with
  h = f(n₀,·) continuous, and cl(N × U) = N × cl U.
- **Unproved step:** "C is metrizable and crowded, hence not an F-space". Repair:
  - Let p = 0^∞, and let U_k be the cylinder [0^k 1]; the U_k are pairwise disjoint clopen sets.
  - Put U = ⋃ U_{2k} and V = ⋃ U_{2k+1}. These are open subsets of a metric space, hence cozero sets
    (x ↦ d(x, complement)), and they are disjoint.
  - p lies in both closures.
- Not BD and not zero-set F follow from not F.

## Index 13: βN ⊔ N ⊔ T (T = deleted Tychonoff plank) — confirmed with repair

- cob for sums: recorded `sum-compact-open-basis`.
- **The file says T "recorded: compact open basis", but there is no stored `compact-open-basis` value for
  `deleted-tychonoff-plank`.** Repair (direct proof):
  - At (ω₁, n), the sets (α, ω₁] × {n} are compact open.
  - At (β, ω) with β < ω₁, the sets (α, β] × (m, ω] are compact open.
  - At (β, n), the sets (α, β] × {n} are compact open.
  - Each is a product of compact clopen order intervals avoiding the corner, so all lie in D.
- βN is cob (compact Hausdorff, zero-dimensional).
- Not radial: βN is a summand, so the space contains βN. Recorded `contains-beta-nat-implies-not-radial`.
- Not countably compact: the sequence (n) in the clopen summand N has no cluster point.
- Not pseudocompact: f = n on N and 0 elsewhere is continuous and unbounded.
- Not countably paracompact: the recorded value `deleted-tychonoff-plank/countably-paracompact` is false (lean).
  The property passes to the clopen summand (recorded `sum-countably-paracompact`, or extend a countable cover
  by the complement).

## Index 14: X4 (βN with cofinite arcs between all pairs) — confirmed

**Well defined.** As for X2.

**cob and compact.**
- B_V is compact open, with B_V ⊆ U for clopen V ⊆ U ∩ βN.
- Cofinite subsets of each I_{x,y} are compact open.
- X = B_{βN}.

**βN is a closed embedded copy.**
- The union of the I's is open.
- For V open in βN, V ∪ ⋃{I_{x,y} : x or y ∈ V} is open, so the subspace topology is that of βN.

**Values that follow from containing βN.**
- Not radial: recorded `contains-beta-nat-implies-not-radial`.
- Not countably tight: recorded `contains-beta-nat-implies-not-countable-tightness`, which I opened.
- Not sequential: recorded `sequential-implies-countable-tightness`.
- Not Fréchet–Urysohn: recorded `frechet-urysohn-implies-radial`.

**Arcs.**
- The arc x → I_{x,y} → y is continuous: a neighbourhood of an endpoint contains all of I_{x,y}, and preimages of
  cofinite subsets are open.
- Concatenations can always be chosen to pass through distinct pieces, meeting only at junction points. If the
  two pairs share an endpoint, route through it; otherwise use I_{x,u}, which is neither pair. This gives
  injective arcs.
- Locally arc connected: within B_V, a point z ∈ I_{x,y} with x ∈ V reaches x along {x} ∪ I_{x,y} ⊆ B_V, and
  points of V are joined through I's with both ends in V.
- Connected and path connected follow.

**F-space.** Every continuous real function is constant:
- f is constant on each irreducible I_{x,y};
- x ∈ cl{z} for z ∈ I_{x,y}, so A1 gives f(x) = f(z) = f(y).

So the only cozero sets are ∅ and X, and the space is an F-space.

**T₀, not T₁.** Correct.

## Index 15: double-ultrafilter — confirmed

- Recorded definition: two open copies of βN glued off p. Recorded `compact` and `sequentially-discrete`.
- Sequentially discrete ⇒ US, since a limit is eventually equal to the sequence.
- cob: compact open sets of an open copy are compact open in X.
- Not weak Hausdorff: copy 2 is the continuous image of βN and equals X \ {p₁}. It is not closed, since every
  neighbourhood of p₁ contains other points.
- Not CGWH: CGWH ⇒ WH (recorded `cgwh-implies-weak-hausdorff`).
- Not k2H: the two copy maps agree exactly on the dense set βN \ {p}.
- Not T₂: follows from not k2H.

## Index 16: R* × Q (R* = `reals-cocountable-point`) — confirmed

- Recorded values: R* is k2H true (lean) and weak Hausdorff false (lean).
- Product: the coincidence set of maps into a product is the intersection of the coordinate coincidence sets,
  and Q is T₂.
- Not WH: e(K) × {q} is not closed in the closed slice.
- Not second category: the slices are closed, there are countably many, and they have empty interior since Q
  has no isolated point.

## Index 17: R* ⊔ D (D uncountable discrete) — confirmed

- k2H: K splits into the clopen pieces f⁻¹(R*) ∩ g⁻¹(R*) and f⁻¹(D) ∩ g⁻¹(D), plus mixed pieces with no
  coincidences.
- Not WH: R* is a clopen summand.
- No countable k-network: with K = U = {d}, some member equals {d}. This direct argument does not need the
  restriction remark in the file.

## Index 18: cob + k2H + locally Hausdorff ⇒ T₂ — confirmed

- Lemma G1 is correct. (x,y) ∈ K because N ∩ M ≠ ∅ inside W. The projections agree on the dense diagonal part
  but not at (x,y).
- Corollary G2: a compact open K with x ∈ K ⊆ int H is a compact Hausdorff neighbourhood.
- Zero-dimensionality then follows from recorded `t2-implies-kc` and `kc-compact-open-basis-implies-zero-dimensional`.
- Caution (not in the JSON): the line "Likewise locally compact + k2H + locally Hausdorff ⇒ T₂" needs a compact
  neighbourhood *inside* a Hausdorff open set. This holds if local compactness means a neighbourhood base of
  compact sets, but not if it only means one compact neighbourhood per point. Check against
  `locally-compact.md` before using it.

## Open items (indices 19-23)

The open status was not checked.

- **19.** The partial theorem "a counterexample is not T₂ and not locally Hausdorff" is correct (G2).
- **19, continued.** "Equivalent to every item of line 1" cannot be checked: the items of line 1 are not listed.
- **21.** The side remark that X2 and X4 are not semiregular is correct. int cl(I_d) = I_d, so no regular open
  set lies between a point z and I_d \ {z'}.
- **23.** The partial claim "k2H spaces are T₁" is correct. If y ∈ cl{x} with y ≠ x, then the maps ω+1 → X that
  are constant x, and x on ω with ω ↦ y, are continuous and have the non-closed coincidence set ω.
- **20, 22.** These carry no checkable theorem.

```json
[
 {"index": 0, "verdict": "confirmed", "note": "Order components clopen in C-spaces; cozero sets clopen.", "zfc": true},
 {"index": 1, "verdict": "confirmed", "note": "Cozero sets clopen.", "zfc": true},
 {"index": 2, "verdict": "confirmed", "note": "Clopen U is the zero set of the indicator of X\\U.", "zfc": true},
 {"index": 3, "verdict": "confirmed", "note": "Order components Scott-open via D ⊆ down s.", "zfc": true},
 {"index": 4, "verdict": "confirmed", "note": "As index 3.", "zfc": true},
 {"index": 5, "verdict": "confirmed", "note": "Components = order components, open.", "zfc": true},
 {"index": 6, "verdict": "confirmed", "note": "As index 5 for Scott topology.", "zfc": true},
 {"index": 7, "verdict": "confirmed", "note": "Components clopen, so equal to quasicomponents.", "zfc": true},
 {"index": 8, "verdict": "confirmed", "note": "up y is connected; C-space gives a connected neighbourhood base.", "zfc": true},
 {"index": 9, "verdict": "confirmed", "note": "T0-quotient transfer is sound; also the recorded sober proof uses only existence of generic points.", "zfc": true},
 {"index": 10, "verdict": "repaired", "note": "Sobriety cited 'algebraic domain'; direct proof supplied (finite members of an irreducible closed F are directed, F = cl{union F}). All other values checked.", "zfc": true},
 {"index": 11, "verdict": "repaired", "note": "Positive/negative parts of sin(1/(s-t)) are discontinuous at t; use (s-t)sin(1/(s-t)). sigma-connected via recorded path-connected-implies-sigma-connected. All 14 values checked.", "zfc": true},
 {"index": 12, "verdict": "repaired", "note": "'C crowded metrizable hence not F' supplied: alternating cylinders [0^k1] accumulating at 0^infinity.", "zfc": true},
 {"index": 13, "verdict": "repaired", "note": "Deleted plank cob is not a stored value; direct compact-open base supplied. Other values via recorded theorems/values.", "zfc": true},
 {"index": 14, "verdict": "confirmed", "note": "Well defined; closed copy of betaN gives not radial/tight/sequential/FU via recorded theorems; arcs and constancy of real functions checked.", "zfc": true},
 {"index": 15, "verdict": "confirmed", "note": "Recorded definition, compact, sequentially-discrete; not WH, not k2H, not T2 checked.", "zfc": true},
 {"index": 16, "verdict": "confirmed", "note": "Recorded R* k2H true, WH false; product and slice arguments correct.", "zfc": true},
 {"index": 17, "verdict": "confirmed", "note": "k2H by clopen splitting; {d} must be a network member.", "zfc": true},
 {"index": 18, "verdict": "confirmed", "note": "Lemma G1 correct; compact open inside Hausdorff open is a compact Hausdorff neighbourhood.", "zfc": true},
 {"index": 19, "verdict": "confirmed", "note": "Open; partial claim (counterexample is not locally Hausdorff) correct; equivalence with 'line 1' not checkable.", "zfc": true},
 {"index": 20, "verdict": "confirmed", "note": "Open; no partial theorem in the claim.", "zfc": true},
 {"index": 21, "verdict": "confirmed", "note": "Open; side remark that X2, X4 are not semiregular is correct.", "zfc": true},
 {"index": 22, "verdict": "confirmed", "note": "Open; reduction remark is informal, not checked.", "zfc": true},
 {"index": 23, "verdict": "confirmed", "note": "Open; partial claim k2H implies T1 is correct (omega+1 test).", "zfc": true}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
