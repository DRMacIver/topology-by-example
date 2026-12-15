# Cluster E (Menger / Rothberger games): results

Every combination in the cluster is settled in ZFC. One line is impossible (the core-compact third).
All the others have examples. The cluster comes down to four facts:

1. **Strategic games give σ-compactness or countability** (Theorems T and G below). These turn
   "not σ-compact" into "not strategically Menger", and "uncountable with G_δ points" into
   "not strategically Rothberger".
2. **The fortissimo space F is cheap.** F is the one-point Lindelöfication of an uncountable discrete
   set (`fortissimo-uncountable`). It is strategically Rothberger but not σ-relatively compact.
   Three ZFC constructions built on it cover almost every triple:
   - the closed extension F⁺ (non-T₁);
   - the uniform cone C_u(F);
   - the product F × ℚ.
3. **Core-compact + Lindelöf ⇒ σ-relatively compact** (Theorem C). This is the only impossibility.
4. **A ZFC Menger non-σ-compact set of reals exists** (recorded theorem
   `menger-not-hurewicz-real-example`, after Tsaban). With Moore's ZFC L-space, it settles the
   pairs in ZFC.

Throughout: σ-relatively compact ⇔ Markov Menger (both directions are recorded theorems). Every
"not-markov-menger" line is therefore the same as the matching "not-sigma-relatively-compact" line.

## Lemmas and theorems

**Lemma R (regular + σ-relatively compact ⇒ σ-compact).** Call A ⊆ X *bounded* if every open cover of
X has a finite subfamily covering A. In a regular space the closure of a bounded set is compact.

*Proof.* Let V be a cover of cl A by open sets of X. For each x ∈ cl A, choose by regularity an open
W_x ∋ x with cl W_x inside some member of V. Then {W_x : x ∈ cl A} ∪ {X ∖ cl A} is an open cover of X.
Finitely many of its members cover A. The member X ∖ cl A misses A, so A ⊆ W_{x_1} ∪ … ∪ W_{x_k}. Hence
cl A ⊆ cl W_{x_1} ∪ … ∪ cl W_{x_k}, which lies in finitely many members of V. So if X = ⋃ A_n with each
A_n bounded, then X = ⋃ cl A_n is σ-compact. ∎

**Lemma H (σ-relative compactness passes to closed subspaces).** Let C ⊆ X be closed and B ⊆ X bounded.
Then B ∩ C is bounded in C.

*Proof.* Given a cover {V'_i ∩ C} of C with each V'_i open in X, the family {V'_i} ∪ {X ∖ C} is an open
cover of X. Finitely many of its members cover B, so finitely many V'_i ∩ C cover B ∩ C. ∎

**Theorem C. A Lindelöf core-compact space is σ-relatively compact.**

*Proof.* Take U = X in the definition of core-compactness. Each x has an open V_x ∋ x with V_x ≪ X: every
open cover of X has a finite subfamily covering V_x. So V_x is bounded. By Lindelöfness countably many
V_{x_n} cover X. ∎

Since Menger ⇒ Lindelöf (recorded), menger + core-compact + not-σ-rel-compact is impossible. So is
menger + core-compact + not-markov-menger. The minimal impossible combination is
lindelof + core-compact + not-sigma-relatively-compact.

**Theorem T (Telgársky 1984 for metrizable spaces; Banakh–Zdomskyy for regular hereditarily Lindelöf
spaces; the proof follows Aurichi–Dias). Let X be regular, with every closed set a G_δ
(`gdelta-space`; this holds for metrizable and for perfectly normal spaces). If X is strategically
Menger, then X is σ-compact.** In fact it is enough that every compact set is a G_δ.

*Proof.* Let σ be a winning strategy for the second player. For a finite history s of covers, put
K_s = ⋂_U cl(⋃σ(s⌢U)), the intersection taken over all open covers U. Then K_s is closed.

*K_s is compact.* Let V be a cover of K_s by open sets of X. For x ∈ K_s, choose an open U_x ∋ x with
cl U_x inside a member of V. For x ∉ K_s, choose an open U_x ∋ x with cl U_x ∩ K_s = ∅. Both choices use
regularity, and the second also uses that K_s is closed. Let U₀ = {U_x}, and say σ(s⌢U₀) = {U_x : x ∈ F}
with F finite. Then K_s ⊆ cl ⋃σ(s⌢U₀) = ⋃_{x∈F} cl U_x. Only the x ∈ F ∩ K_s contribute points of K_s,
and each such cl U_x lies in a member of V.

*Countably many responses suffice.* Write K_s = ⋂_k G_k with each G_k open. Each X ∖ G_k is closed and
lies in X ∖ K_s = ⋃_U (X ∖ cl⋃σ(s⌢U)). The space X is Menger, hence Lindelöf, so its closed subsets are
Lindelöf. So there is a countable set C_s of covers with X ∖ K_s ⊆ ⋃_{U∈C_s} (X ∖ cl⋃σ(s⌢U)).

*The countable tree.* Let A be the countable set of histories (U_0, …, U_{n−1}) with U_i ∈ C_{(U_0,…,U_{i−1})}.
Suppose some point p lies in no K_s with s ∈ A. Since p ∉ K_∅, some U_0 ∈ C_∅ has p ∉ ⋃σ(U_0). Since
p ∉ K_{(U_0)}, some U_1 ∈ C_{(U_0)} has p ∉ ⋃σ(U_0, U_1). Continuing gives a play following σ that never
covers p, a contradiction. So X = ⋃_{s∈A} K_s is σ-compact. ∎

Note that strategically Rothberger ⇒ strategically Menger is recorded, so Theorem T also forbids
strategically Rothberger non-σ-compact spaces of this kind.

**Theorem G (Galvin 1978, in the direct form). If every point of X is a G_δ (`gdelta-points`) and X is
strategically Rothberger, then X is countable.** No other separation axiom is needed (G_δ points
already force T₁).

*Proof.* Let σ be a winning strategy for the second player in the Rothberger game.

*Claim.* For each history h there is a point x_h such that every open W ∋ x_h contains σ(h⌢U) for some
cover U. Otherwise every x has an open W_x ∋ x containing no response. But the response to U = {W_x : x ∈ X}
is some W_y, which is contained in W_y, a contradiction.

*The countable tree.* For each x fix open sets V_k(x) with ⋂_k V_k(x) = {x}. Build histories h_s for
s ∈ ω^{<ω} as follows. Start with h_∅ = ∅. Given h_s, let x_s = x_{h_s}, pick by the claim a cover
U_{s,k} with σ(h_s⌢U_{s,k}) ⊆ V_k(x_s), and set h_{s⌢k} = h_s⌢U_{s,k}.

*Conclusion.* Suppose y ∉ {x_s : s ∈ ω^{<ω}}. Choose f ∈ ω^ω with y ∉ V_{f(n)}(x_{f↾n}) for every n. Then
the play along f follows σ, but its selections lie in the sets V_{f(n)}(x_{f↾n}), none of which contains
y, a contradiction. So X = {x_s} is countable. ∎

**Lemma E (closed extension; repository convention X⁺ = X ∪ {p}, with p in every nonempty open set and
{p} open).** The following hold:
- The open covers of X⁺ correspond to those of X: take traces in one direction, and add p to each member
  in the other.
- Hence X⁺ has each of the following properties exactly when X does: Menger, Rothberger, strategically
  Menger, strategically Rothberger, Markov Menger, Markov Rothberger. A strategy is transported by fixing
  a choice of lift for each trace.
- X⁺ is σ-relatively compact exactly when X is. If B is bounded in X⁺, then B ∩ X is bounded in X: lift
  covers by adding p. Conversely, a bounded set of X stays bounded in X⁺, and {p} is bounded.

**Lemma M (Menger stability).** X Menger and K compact ⇒ X × K Menger: use the tube lemma, apply Menger
to the covers of X by tubes, and cover each tube by finitely many members. Continuous images of Menger
spaces are Menger. A countable union of Menger subspaces is Menger: split ω into infinitely many
infinite sets and use one for each piece.

## The basic example: the fortissimo space F

F is `fortissimo-uncountable`, or any member of the family: an uncountable set D with every subset of D
open, and a point ∞ whose neighbourhoods are the co-countable sets containing it. It is ZFC. Recorded:
Rothberger, strategically Rothberger, Menger, strategically Menger, Lindelöf, T₂, zero-dimensional,
anticompact.

**F is not σ-relatively compact.** Every bounded B ⊆ F meets D in a finite set. Otherwise, take a
countably infinite C ⊆ B ∩ D. The open cover {F ∖ C} ∪ {{c} : c ∈ C} has no finite subfamily covering C.
A countable union of bounded sets therefore meets D in a countable set, but D is uncountable. Hence F is
not Markov Menger, and not Markov Rothberger (Markov Rothberger ⇒ Markov Menger is recorded).

## The pairs

### menger + not-strategically-menger: space (ZFC)

Take A ⊆ ℝ from the recorded theorem `menger-not-hurewicz-real-example`. It is Menger, not σ-compact,
and has |A| = 𝔡 (ZFC; Lean-proved existence). Since A is metrizable, Theorem T makes A not strategically
Menger. Lemma R makes it not σ-relatively compact, hence not Markov Menger. It is also not strategically
Rothberger. There is no recorded space for it; we suggest adding "a Menger non-σ-compact set of reals"
from the existing Lean theorem.

Moore's L-space below also works. Under CH, so does `special-luzin-set`: its recorded values are
Rothberger, metrizable and not σ-compact, and Theorem T then gives not strategically Menger.

### rothberger + not-strategically-menger, and rothberger + not-strategically-rothberger: space (ZFC)

The example is **Moore's ZFC L-space** (`moore-zfc-l-space`, ZFC). It has |X| = ℵ₁. It is zero-dimensional,
T₂, hereditarily Lindelöf and perfectly normal (all recorded), so it is regular and closed sets are G_δ.

- **Rothberger.** Moore's space has the property that every continuous metrizable image of a subspace is
  countable (Moore 2006, as listed in Scheepers–Tall, *Lindelöf indestructibility, topological games and
  selection principles*, Example 2, item 5; **cited, not rechecked here**). Given that property, the
  argument goes as follows:
  - Make each cover countable and disjoint, using zero-dimensionality and Lindelöfness.
  - Map y to F(y) ∈ ω^ω, where F(y)(n) is the index of the member of the n-th cover containing y. This is
    continuous, so F[X] is countable.
  - Pick g ∈ ω^ω that agrees infinitely often with each of these countably many functions.
  - The members selected by g cover X.
- **Not σ-compact.** A compact K ⊆ X is a closed, so Rothberger, compact zero-dimensional Hausdorff
  space. If K were not scattered, it would map onto 2^ω, which is not Rothberger. So K is scattered.
  Being also hereditarily Lindelöf, K is countable: the Cantor–Bendixson sequence has countable length
  and countable levels. Alternatively, item 5 gives this directly. A countable union of countable sets
  cannot be ℵ₁.
- **Consequences.**
  - Theorem T gives not strategically Menger, hence not strategically Rothberger.
  - Theorem G gives not strategically Rothberger independently: the space is uncountable with G_δ points.
  - Lemma R gives not σ-relatively compact, hence not Markov Menger and not Markov Rothberger.

Confidence is medium, resting only on the cited item 5. Under CH, `special-luzin-set` (already in the
repository, Rothberger recorded) is a fully checked fallback for both pairs, by Theorem T and Lemma R.
Without extra axioms no metrizable example is possible: in Laver's model of the Borel conjecture, every
Rothberger set of reals is countable.

## The triples menger + not-sigma-relatively-compact + third (and menger + not-markov-menger + third)

| third | verdict | witness (all ZFC) |
|---|---|---|
| not-rothberger, not-strategically-rothberger | space | C_u(F) (or F × [0,1]) |
| arc-connected | space | C_u(F) |
| path-connected, simply-connected | space | C_u(F) or F⁺ |
| locally-path-connected, biconnected | space | F⁺ |
| core-compact | **impossible** | Theorem C |
| not-second-category, not-baire, not-strongly-choquet | space | F × ℚ |
| not-cardinality-c (only in the markov line) | space | fortissimo space of cardinality 2^𝔠 (ZFC); in the repository, `fortissimo-aleph-one` works under ¬CH and `fortissimo-aleph-two` under CH, so one of the two always does |
| not-countable-dense-homogeneous (only in the markov line) | space | F⁺ |

**C_u(F)**, the uniform-height cone over F (operator `uniform-cone`):
- **Menger.** It is a continuous image of F × [0,1]: send height 0 to the apex. Lemma M applies.
- **Not σ-relatively compact.** The copy F × {1} is a closed subspace homeomorphic to F. Lemma H applies.
- **Not Rothberger.** The height function maps it continuously onto [0,1], and [0,1] is not Rothberger:
  pick intervals of length < 2^{−n−2}. So it is not strategically Rothberger either.
- **Arc connected.** Between two points, go down the vertical segment to the apex and up the other. This is
  injective, and the segments are continuous at the apex because the apex neighbourhoods contain uniform
  strips.
- **Path connected and simply connected.** It is contractible via H((x,t),s) = (x,(1−s)t).
- **Also** T₂.

**F⁺**, the closed extension of F (operator `closed-extension`, not T₁):
- **Strategically Rothberger, so Menger and Rothberger**, by Lemma E.
- **Not σ-relatively compact, not Markov Menger, not Markov Rothberger**, by Lemma E.
- **Path connected, locally path connected, contractible (so simply connected), not CDH, not T₁**:
  recorded theorems `closed-extension-path-connected`, `-locally-path-connected`, `-contractible`,
  `-not-cdh` and `-not-t1`. For not CDH: {p} is open and dense, so {p} and {p, x} are countable dense sets
  of different sizes.
- **Biconnected.** It is connected, since every nonempty open set contains p. In a partition into two
  connected sets, the part avoiding p is a connected subset of F. F is totally disconnected, because each
  point of D is isolated, so that part has at most one point.
- **Not arc connected**: recorded theorem `closed-extension-not-arc-connected`. Hence C_u(F) is needed for
  the arc-connected third.
- **Also** Baire, second category and strongly Choquet: the point p lies in every nonempty open set.

**F × ℚ** (product with `rationals`):
- **Menger.** It is a countable union of the closed copies F × {q}, each Menger. Lemma M applies.
- **Not σ-relatively compact.** Each F × {q} is a closed copy of F. Lemma H applies.
- **Not second category, not Baire.** Each F × {q} is closed and nowhere dense, because ℚ has no isolated
  points. So the nonempty space is meagre in itself.
- **Not strongly Choquet**, by the recorded theorem `strongly-choquet-implies-baire`.
- **Also** Rothberger (a countable union of Rothberger subspaces), T₂ and zero-dimensional.

## rothberger + not-cardinality-c + (not-markov-menger | not-markov-rothberger | not-sigma-relatively-compact): space (ZFC)

The example is the fortissimo space on a set of cardinality 2^𝔠, or 𝔠⁺; it is a new member of the
`fortissimo-spaces` family. It is ZFC, and the following hold:
- It is strategically Rothberger, hence Rothberger.
- It is not σ-relatively compact, so not Markov Menger and not Markov Rothberger (argument above).
- Its cardinality is not 𝔠.

The existing `fortissimo-aleph-one` works under ¬CH, and `fortissimo-aleph-two` under CH. Moore's L-space
(ℵ₁ points) works under ¬CH.

## not-t1 + (not-f-space | not-basically-disconnected | not-zero-set-f-space) + (rothberger | markov-rothberger | strategically-rothberger): space (ZFC)

The example is X = `countable-successor-ordinal` (ω+1) ⊔ `sierpinski-space` (operator `sum`):
- **Not T₁**, by `sum-t1`.
- **Markov Rothberger, hence strategically Rothberger and Rothberger**: X is countable, and
  `countable-implies-markov-rothberger` applies.
- **Not an F-space.** Let U be the even isolated points of ω+1 and V the odd ones. Both are cozero sets of
  ω+1, and extending by 0 on the clopen summand keeps them cozero in X. They are disjoint, and both
  closures contain ω.
- **Not basically disconnected.** The closure U ∪ {ω} of U is not open.
- **Not an F-space in the zero-set sense.** Zero sets are closed, so zero sets containing U and V would
  both contain ω.

The recorded value for ω+1 (not F, among the near-miss spaces) already gives the F-space part, through
`sum-f-space`.

Note the contrast: no closed extension works here. On X⁺, every continuous real function is constant,
because p is dense and ℝ is T₁. So X⁺ is trivially an F-space.

```json
[
 {"literals": {"lindelof": true, "core-compact": true, "sigma-relatively-compact": false}, "verdict": "impossible", "statement": "A Lindelöf core-compact space is σ-relatively compact (each point has V ≪ X; take a countable subcover); so menger + core-compact + not σ-rel-compact / not Markov Menger is impossible.", "confidence": "high"},
 {"literals": {"regular": true, "gdelta-space": true, "strategically-menger": true, "sigma-compact": false}, "verdict": "impossible", "statement": "A regular strategically Menger space in which closed sets are G_δ is σ-compact (Telgársky / Banakh–Zdomskyy / Aurichi–Dias argument).", "confidence": "high"},
 {"literals": {"gdelta-points": true, "strategically-rothberger": true, "countable": false}, "verdict": "impossible", "statement": "A strategically Rothberger space with G_δ points is countable (Galvin).", "confidence": "high"},
 {"literals": {"regular": true, "sigma-relatively-compact": true, "sigma-compact": false}, "verdict": "impossible", "statement": "In a regular space bounded sets have compact closure, so σ-relatively compact regular spaces are σ-compact.", "confidence": "high"},
 {"literals": {"menger": true, "strategically-menger": false, "strategically-rothberger": false, "sigma-relatively-compact": false, "markov-menger": false, "markov-rothberger": false, "sigma-compact": false, "metrizable": true}, "verdict": "space", "statement": "ZFC Menger non-σ-compact set of reals of size 𝔡 (recorded theorem menger-not-hurewicz-real-example) with Theorem T.", "confidence": "high"},
 {"literals": {"rothberger": true, "menger": true, "strategically-menger": false, "strategically-rothberger": false, "sigma-relatively-compact": false, "markov-menger": false, "markov-rothberger": false, "sigma-compact": false, "countable": false}, "verdict": "space", "statement": "Moore's ZFC L-space (moore-zfc-l-space), Rothberger via Moore's 'continuous metrizable images of subspaces are countable' (cited from Scheepers–Tall Ex. 2).", "confidence": "medium"},
 {"literals": {"rothberger": true, "strategically-menger": false, "strategically-rothberger": false, "sigma-relatively-compact": false, "markov-menger": false, "markov-rothberger": false}, "verdict": "space", "statement": "special-luzin-set (requires CH): recorded Rothberger, metrizable, not σ-compact; Theorem T gives not strategically Menger.", "confidence": "high"},
 {"literals": {"menger": true, "sigma-relatively-compact": false, "markov-menger": false, "rothberger": false, "strategically-rothberger": false, "arc-connected": true, "path-connected": true, "simply-connected": true, "contractible": true, "t2": true}, "verdict": "space", "statement": "Uniform-height cone C_u(F) over the fortissimo space (ZFC).", "confidence": "high"},
 {"literals": {"menger": true, "rothberger": true, "strategically-rothberger": true, "sigma-relatively-compact": false, "markov-menger": false, "markov-rothberger": false, "path-connected": true, "locally-path-connected": true, "biconnected": true, "simply-connected": true, "contractible": true, "countable-dense-homogeneous": false, "arc-connected": false, "t1": false, "baire": true, "second-category": true, "strongly-choquet": true}, "verdict": "space", "statement": "Closed extension F⁺ of the fortissimo space (ZFC).", "confidence": "high"},
 {"literals": {"menger": true, "rothberger": true, "sigma-relatively-compact": false, "markov-menger": false, "second-category": false, "baire": false, "strongly-choquet": false, "t2": true}, "verdict": "space", "statement": "Product of the fortissimo space with the rationals (ZFC).", "confidence": "high"},
 {"literals": {"rothberger": true, "strategically-rothberger": true, "menger": true, "sigma-relatively-compact": false, "markov-menger": false, "markov-rothberger": false, "cardinality-c": false}, "verdict": "space", "statement": "Fortissimo space on a set of cardinality 2^𝔠 (ZFC); fortissimo-aleph-one under ¬CH, fortissimo-aleph-two under CH.", "confidence": "high"},
 {"literals": {"t1": false, "f-space": false, "basically-disconnected": false, "zero-set-f-space": false, "markov-rothberger": true, "strategically-rothberger": true, "rothberger": true, "countable": true}, "verdict": "space", "statement": "Sum of ω+1 (countable-successor-ordinal) and the Sierpiński space (ZFC).", "confidence": "high"}
]
```

Sources consulted: Scheepers–Tall, arXiv:0902.1944 (Example 2; Galvin's and Telgársky's theorems); Aurichi–Dias,
*Topological games and Alster spaces*, arXiv:1306.5463 (proof scheme of Theorem T, Banakh–Zdomskyy remark).


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
