# Referee check of E-menger.md

Definitions checked against `content/properties/*.md`: Menger, Rothberger and their game forms quantify over
nonempty open covers of the whole space; σ-relatively compact is "countably many sets each finitely covered by
every open cover of X"; core-compact, Lindelöf, regular, G_δ space, G_δ points, Baire, second category,
strongly Choquet (II wins if ⋂U_n ≠ ∅), biconnected, CDH, arc connected (injective path), simply connected
(nonempty), F-space (disjoint closures), basically disconnected, zero-set F-space, T₁. None carries a
separation axiom. Every proof below was read against these.

Recorded results confirmed to say what the file uses: `menger-implies-lindelof`, `strategically-rothberger-implies-strategically-menger`,
`markov-rothberger-implies-markov-menger`, `markov-menger-implies-sigma-relatively-compact`,
`sigma-relatively-compact-implies-markov-menger`, `menger-not-hurewicz-real-example` (status lean: A ⊆ ℝ, Menger, not
σ-compact, |A| = 𝔡), `strongly-choquet-implies-baire`, `contractible-implies-simply-connected`,
`countable-implies-markov-rothberger`, `sum-t1`, `uniform-cone-{t2,path-connected,arc-connected (X T₂),contractible}`,
`closed-extension-{path-connected,locally-path-connected,contractible,not-cdh,not-t1,not-arc-connected,baire}`
(the `-not-*` ones need X nonempty, which holds), fortissimo family value `strategically-rothberger` (no cardinal
hypothesis), special Luzin set values `rothberger`, `metrizable`, `sigma-compact = false` (all under CH).

## Lemmas

- **Lemma R** (regular, bounded ⇒ compact closure). Correct; the cover {W_x} ∪ {X ∖ cl A} is a nonempty open cover;
  A = ∅ is harmless.
- **Lemma H**. Correct.
- **Lemma E** (closed extension). Correct. In the transport X ⇒ X⁺, a selected lift may be ∅ only if its trace is
  ∅; if X ≠ ∅ some selected member meets X and so contains p; X = ∅ is trivial. Only the directions
  "F strategically Rothberger ⇒ F⁺ strategically Rothberger" and "F⁺ σ-rel. compact ⇒ F σ-rel. compact" are used.
- **Lemma M**. Correct (tube lemma; continuous images; partition of ω into infinite pieces; the same works for
  Rothberger, used for F × ℚ).
- **F not σ-relatively compact**. Correct: F ∖ C is open (contains ∞, co-countable).

## Claims

**[0] lindelof + core-compact + ¬σ-rel-compact impossible: confirmed.** U = X gives V_x ≪ X, i.e. V_x bounded;
Lindelöf picks countably many. No separation used. Corollaries via Menger ⇒ Lindelöf and σ-rel ⇒ Markov Menger
are recorded.

**[1] regular + G_δ space + strategically Menger ⇒ σ-compact: confirmed.** Checked step by step. Compactness of
K_s: for a selected member W with chosen representative x, either x ∉ K_s (then cl W ∩ K_s = ∅) or x ∈ K_s
(then cl W lies in a member of V); either way finitely many members of V cover K_s. Countable C_s: K_s is
closed, hence G_δ, so X ∖ K_s is a countable union of closed (hence Lindelöf) sets; Lindelöf from strategically
Menger ⇒ Menger ⇒ Lindelöf (recorded). The tree argument builds a σ-play missing p; correct (dependent choice,
ZFC). The remark "enough that compact sets are G_δ" is also right, since K_s is compact. Sanity: F is regular
and not σ-compact but strategically Menger, consistent because {∞} is closed and not G_δ. The attribution to
Telgársky/Banakh–Zdomskyy/Aurichi–Dias is a citation, but the file gives a complete proof.

**[2] G_δ points + strategically Rothberger ⇒ countable: confirmed.** Claim step correct (cover {W_x} is nonempty
when X ≠ ∅); the ω^{<ω} tree and the branch f avoiding y are correct. No separation beyond the hypothesis (G_δ
points imply T₁, correctly noted). Sanity: F has ∞ not G_δ, consistent.

**[3] regular + σ-rel-compact ⇒ σ-compact: confirmed** (Lemma R).

**[4] Menger non-σ-compact real set A (ZFC): confirmed.** Recorded Lean theorem gives A metrizable, Menger, not
σ-compact. [1] gives ¬strategically Menger, hence ¬strategically Rothberger; [3] gives ¬σ-rel-compact, hence
¬Markov Menger, ¬Markov Rothberger. ZFC. (No space record exists; it would need adding.)

**[5] Moore's ZFC L-space: rejected (rests on an unverified citation).** Rothberger is argued only from Moore's
"continuous metrizable images of subspaces are countable", cited from Scheepers–Tall Example 2 item 5 and not
proved; the conditional argument (disjoint clopen refinements via zero-dimensional Lindelöf, the map to ω^ω,
diagonal g) is sound. Menger, ¬σ-compact (via "compact subsets are Rothberger, hence scattered, hence
countable", which also uses the standard but unproved facts that a non-scattered compact zero-dimensional
Hausdorff space maps onto 2^ω and that 2^ω is not Rothberger), and through [1]/[3] all the strategic/Markov
negatives except ¬strategically-Rothberger, depend on that citation. The repository records σ-compact for this
space as **unknown** and records no Rothberger value. What does hold in ZFC without the citation: the space is
uncountable (underlying set ω₁, injective map recorded under t2), has G_δ points (perfectly normal T₂, recorded),
so [2] gives ¬strategically Rothberger, hence ¬Markov Rothberger. ¬strategically Menger, ¬σ-rel-compact,
¬Markov Menger, ¬σ-compact, Rothberger, Menger are unproved here.

**[6] special Luzin set: confirmed, needs CH.** Recorded (CH): Rothberger, metrizable, not σ-compact. [1] ⇒
¬strategically Menger ⇒ ¬strategically Rothberger; [3] ⇒ ¬σ-rel-compact ⇒ ¬Markov Menger, ¬Markov Rothberger.
The side remark "no metrizable ZFC example: Laver model, Rothberger sets of reals are countable" is a literature
citation, not proved (not part of any JSON claim).

**[7] C_u(F): confirmed (ZFC).** Menger: q: F × [0,1] → C_u(F) (height 0 ↦ apex) is continuous (an open U ∋ v
contains a strip t < ε, so q⁻¹U ⊇ F × [0,ε)); Lemma M. ¬σ-rel-compact: F × {1} closed copy of F (operator page),
Lemma H; ⇒ ¬Markov Menger. ¬Rothberger: h onto [0,1] (F ≠ ∅), [0,1] not Rothberger by the length argument;
⇒ ¬strategically Rothberger. Arc connected by recorded theorem (F is T₂: separate ∞ from x ∈ D by
F ∖ {x} and {x}); path connected, contractible, T₂ recorded; simply connected from contractible.

**[8] F⁺: confirmed (ZFC).** Strategically Rothberger by Lemma E (hence Rothberger, Menger). ¬σ-rel-compact by
Lemma E, hence ¬Markov Menger, ¬Markov Rothberger. Path connected, locally path connected, contractible
(⇒ simply connected), ¬CDH, ¬T₁, ¬arc connected, Baire: recorded. Second category: nonempty Baire (recorded).
Strongly Choquet: every nonempty open U_n contains p, so ⋂U_n ∋ p whatever II does. Biconnected: connected;
in a partition into two connected pieces with ≥ 2 points the piece avoiding p is a connected subset of the
subspace F (F is a subspace of F⁺) with ≥ 2 points, so contains an isolated point d ∈ D, clopen in the piece:
contradiction. Correct.

**[9] F × ℚ: confirmed (ZFC).** Countable union of closed copies F × {q}: Menger and Rothberger by the union lemma;
¬σ-rel-compact by Lemma H; each F × {q} has empty interior (basic boxes contain two rationals), so the nonempty
space is meagre: ¬second category, ¬Baire; ¬strongly Choquet by the recorded theorem; T₂.

**[10] fortissimo on 2^𝔠: confirmed (ZFC).** Strategically Rothberger (family value, any uncountable X), hence
Rothberger, Menger; ¬σ-rel-compact (file's argument) ⇒ ¬Markov Menger, ¬Markov Rothberger; |X ∪ {p}| = 2^𝔠 ≠ 𝔠.
This member is not in the repository; with recorded spaces it is a case split: `fortissimo-aleph-one` under
¬CH (recorded cardinality-c false under ¬CH), `fortissimo-aleph-two` under CH (recorded cardinality-c false unless
𝔠 = ℵ₂; CH gives 𝔠 = ℵ₁). The aside "Moore's L-space works under ¬CH" depends on [5] and is not established.

**[11] (ω+1) ⊔ Sierpiński: confirmed (ZFC).** ¬T₁ (sum-t1); countable ⇒ Markov Rothberger (recorded) ⇒ strategic,
plain Rothberger (recorded). Cozero U = even integers via f(2n) = 1/(n+1), else 0 (continuous at ω); V odd
likewise; disjoint, closures meet at ω: ¬F-space; cl U = U ∪ {ω} not open: ¬basically disconnected; zero sets
are closed, so zero sets around U, V both contain ω: ¬zero-set F-space. (The file's remark that ω+1's F-space value
is already recorded: no `f-space` record found in `content/spaces/countable-successor-ordinal/`; the direct
argument suffices.)

## Citations flagged

- Moore 2006 via Scheepers–Tall Ex. 2 item 5 (claim [5]): sole support; unverified.
- "Non-scattered compact zero-dimensional T₂ maps onto 2^ω", "2^ω not Rothberger" (claim [5]): standard, unproved here.
- Laver-model remark (prose only): unverified.
- Telgársky, Banakh–Zdomskyy, Galvin, Aurichi–Dias (claims [1], [2]): attributions only; full proofs are in the file.
- Tsaban (claim [4]): through a recorded Lean theorem, so verified.

```json
[
 {"index": 0, "verdict": "confirmed", "note": "Theorem C correct; no separation needed."},
 {"index": 1, "verdict": "confirmed", "note": "Theorem T proof complete and correct in ZFC; attribution only cited."},
 {"index": 2, "verdict": "confirmed", "note": "Galvin-type tree argument correct; G_δ points suffice."},
 {"index": 3, "verdict": "confirmed", "note": "Lemma R correct."},
 {"index": 4, "verdict": "confirmed", "note": "ZFC; recorded Lean theorem + Theorem T + Lemma R. Space record would need adding."},
 {"index": 5, "verdict": "rejected", "note": "Rothberger (and with it Menger, not σ-compact, not strat. Menger, not σ-rel-compact, not Markov Menger) rests only on the unverified Moore/Scheepers–Tall citation; repo records σ-compact unknown. Only countable=false and not strategically Rothberger (Theorem G; hence not Markov Rothberger) are proved in ZFC."},
 {"index": 6, "verdict": "confirmed", "note": "Requires CH (special Luzin set); recorded values + Theorem T + Lemma R."},
 {"index": 7, "verdict": "confirmed", "note": "ZFC; all values checked against recorded uniform-cone theorems and Lemmas M, H."},
 {"index": 8, "verdict": "confirmed", "note": "ZFC; Lemma E, recorded closed-extension theorems; biconnected and strongly Choquet checked directly."},
 {"index": 9, "verdict": "confirmed", "note": "ZFC; meagre via nowhere dense closed copies F×{q}."},
 {"index": 10, "verdict": "confirmed", "note": "ZFC with a new fortissimo member of size 2^c; with repo spaces, a case split (aleph-one under ¬CH, aleph-two under CH). Moore aside unproved."},
 {"index": 11, "verdict": "confirmed", "note": "ZFC; direct cozero-set argument; no recorded f-space value for ω+1 found, not needed."}
]
```


This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
