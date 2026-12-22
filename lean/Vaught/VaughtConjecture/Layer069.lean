/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer011
public import VaughtConjecture.Layer024
public import VaughtConjecture.Layer026
public import VaughtConjecture.Layer029
public import VaughtConjecture.Layer032
public import VaughtConjecture.Layer050
public import VaughtConjecture.Layer058
public import VaughtConjecture.Layer060
public import VaughtConjecture.Layer062

/-!
# `VaughtConjecture.Layer069`

DAG-level consolidated bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.ContextSourceRowRespect
section _Consolidated_001

/-! # The candidate controller row respects the inherited rows

The first unsupported obligation of `Knight/ContextSourceRow.lean` — that the candidate
controller row `sourceRow` be a transformation target of every inherited row of the context —
is discharged here, **without transitivity of `⇒`**, by the keyed capped recoding of
`Knight/CappedLocalityRecoding.lean` and the Cap Lemma: the recoding is
`codeLabel x = min (encT x) capCode` (`codeLabel_eq_cap`), every context label is keyed
(`keyed_label`), so the coded ambient locality `coded_locality_S` transports each inherited
row's locality to the recoded labels and the Cap Lemma caps it at the cap code
(`inherited_locality`).  With orderliness and inherited availability
(`codeLabel_le`: the recoding is monotone on keyed labels) this is respect of the base rows
through grade `N` (`inherited_respectsBase`, `RespectsBase`).  The threshold `N` is arbitrary.

**Provenance.**  Ported verbatim, with attribution, from the reviewer's checked standalone
diagnostic `context-source-row-review.lean` (2026-09-14) on PR #460 at `feb6b4b`; standard
axioms only.  No new carrier, no mixed rows and no bountifulness is asserted.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.ContextSourceRow

open AmalgamationPlan Transform Value ExtOrd

universe w
variable {α : LimitStage} {M : Type w} {R : KnightRealization α M} {n : ℕ}
  {t : Fin n ↪ M} {r : BlockRequest} (C : ReferenceContext R t [r])

theorem codeLabel_eq_cap (x : ExtOrd) :
    codeLabel C x =
      min (encT C.N (vals C) x)
        (ofOrd (capCode C.N (vals C))) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact (min_eq_left bot_le).symm
  · exact (min_eq_right le_top).symm
  · exact (min_eq_left (ofOrd_le_ofOrd.mpr
      (code_le_capCode C.N (vals C) v))).symm

theorem keyed_label (d : Cell C.p₀.scheme.scheme) :
    Keyed C.N (vals C) (C.p₀.label d) := by
  rcases ExtOrd.cases (C.p₀.label d) with hb | ht | ⟨v, hv⟩
  · rw [hb]; exact keyed_bot _ _
  · rw [ht]; exact keyed_top _ _
  · rw [hv]
    exact keyed_of_mem _ _ (mem_vals_of_label C hv)

theorem inherited_locality
    (c : {d : Cell C.p₀.scheme.scheme // C.p₀.scheme.scheme.grade d ≤ C.N}) :
    TransformsTo
      (fun d : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1) =>
        C.p₀.scheme.scheme.grade d.1)
      (C.p₀.scheme.rows.E c.1)
      (fun d => min
        (sourceRow C (Sum.inl ⟨d.1, d.2.2.trans c.2⟩))
        (sourceRow C (Sum.inl c))) := by
  classical
  let _ : Fintype (C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1)) :=
    Fintype.ofFinite _
  have hc := coded_locality_S
    (fun d : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1) =>
      C.p₀.scheme.scheme.grade d.1)
    (C.p₀.scheme.rows.E c.1) (fun d => C.p₀.label d.1)
    ⟨c.1, GradedLe.refl _⟩
    (fun d => d.2.2) (fun d => (C.p₀.respects.orderly d.1).symm)
    (C.p₀.respects.locality c.1) c.2 (vals C)
    (fun d => keyed_min _ _ (keyed_label C d.1) (keyed_label C c.1))
  have ht := hc.cap (fun d => d.2.2.trans c.2)
    (capCode_selfVis C.N (vals C))
  convert ht using 1
  funext d
  dsimp only [sourceRow, actual]
  rw [codeLabel_eq_cap, codeLabel_eq_cap,
    encT_min_keyed _ _ (keyed_label C d.1) (keyed_label C c.1),
    min_min_min_comm, min_self]

theorem codeLabel_le {x y : ExtOrd}
    (hx : Keyed C.N (vals C) x)
    (hy : Keyed C.N (vals C) y) (hxy : x ≤ y) :
    codeLabel C x ≤ codeLabel C y := by
  rw [codeLabel_eq_cap, codeLabel_eq_cap]
  exact min_le_min (encT_le_keyed _ _ hx hy hxy) le_rfl

theorem inherited_respectsBase :
    RespectsBase C.p₀.scheme.rows C.N
      (fun d => sourceRow C (Sum.inl d)) where
  orderly d := by
    change SelfVis (C.p₀.scheme.scheme.grade d.1)
      (codeLabel C (C.p₀.label d.1))
    rcases hl : C.p₀.label d.1 with _ | _ | v
    · exact selfVis_bot _
    · exact (capCode_selfVis _ _).mono d.2
    · exact code_selfVis _ _
        (grade_le_finitePart_of_label C.p₀ d.1 hl) d.2
  locality c := inherited_locality C c
  availability d e hs hg := by
    obtain ⟨f, hf, hle⟩ := C.p₀.respects.availability d.1 e.1 hs hg
    have hfn : C.p₀.scheme.scheme.grade f ≤ C.N := by
      unfold CellScheme.grade
      rw [hf]
      exact e.2
    exact ⟨⟨f, hfn⟩, hf, codeLabel_le C (keyed_label C d.1) (keyed_label C f) hle⟩

end VaughtConjecture.Knight.ContextSourceRow

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CrossGradeRecoding
section _Consolidated_002

/-! # The cross-grade recoding transformation

The reviewer's assignment (2026-09-15): the faithful transformation between two new rows that
recode the same labels at two grades — retaining actual occurrences, controller caps and
literal top; a triangle identity for codes is not by itself that transformation.

**The statement.**  On any family of cells of grade `≤ l'` labelled in `S ∪ {⊥, ⊤}`, the
counted encoding at `l'` transforms (Def. 2.3.9, faithful, unguarded clause 5) to the counted
encoding at any `l ≥ l'`, capped at any `ρ` self-visible at `l'` (`crossGrade_transformsTo`);
in the literal-top form used by the actual rows, where `⊤` is coded as the cap code, the
capped encodings transform likewise (`crossGrade_transformsTo_capped`).  **The witness** is
explicit: the shifter decodes at `l'` and re-encodes at `l` (`encT l S ∘ shift l' S ⊤`, capped
at the cap code in the literal-top form), the suppressor is `ρ` through grade `l'` and `⊥`
above.  No transitivity of `⇒` is used: every clause is verified on the composite directly —
the decoder's outputs are keyed at every higher level (`keyed_shift`), so the encoding is
monotone on them; clause 5 at thresholds `≤ l'` is the decoder's and the encoder's commutation
with replacement, and above `l'` the suppressor is `⊥` and the decoder propagates `⊥`; the
composite recovers the higher encoding on the value set (`encT_shift_encT`).

**On the actual context** (`ContextSourceRow.crossGrade_actual`): the candidate rows over the
receiver's reference context at two grades `l' ≤ l` — the actual labels and the requested
value recoded at each grade (`codeLabelAt`, which at grade `N` is the candidate controller row,
`codeLabelAt_N`) — satisfy the locality a lower new cell owes a higher one, with the higher row's
own value at the lower cell as the cap.  This discharges obligation (2) of the mixed-cell
isolation in `Knight/ContextSourceRow.lean`'s successor record for rows that recode the actual
labels; the own values of new cells (1) and bountifulness at the mixed pairs (3) are untouched.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

section CrossGrade

variable (l l' : ℕ) (S : Finset Ordinal.{0})

/-- **The decoder's outputs are keyed at every higher level**: a decoded value is `⊥`, `⊤`
(the cap), a block key plus an offset `≤ l'`, or a large key — all keyed at `l ≥ l'`. -/
theorem keyed_shift (hll' : l' ≤ l) (x : ExtOrd) : Keyed l S (shift l' S ⊤ x) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [shift_bot]
    exact keyed_bot l S
  · rw [shift_top]
    exact keyed_top l S
  · rw [shift_ofOrd]
    split_ifs with h
    · exact keyed_top l S
    · rcases hk : keyAt l' S (blockIdx α) with _ | κ
      · exact keyed_bot l S
      · obtain ⟨v, hv, hvκ⟩ := Finset.mem_image.mp (keyAt_mem l' S hk)
        change Keyed l S (ofOrd (decodeIn l' κ (finitePart α)))
        unfold decodeIn
        split_ifs with h0
        · have hfp : finitePart v ≤ l' := by
            by_contra hfp
            rw [← hvκ] at h0
            unfold keyOrd at h0
            rw [ite_eq_right hfp] at h0
            exact hfp (h0 ▸ Nat.zero_le _)
          have hκlp : κ = limitPart v := by
            rw [← hvκ]
            unfold keyOrd
            rw [ite_eq_left hfp]
          subst hκlp
          refine Or.inr (Or.inr ⟨_, rfl, ?_⟩)
          have hkey : keyOrd l (limitPart v + ((min (finitePart α) l' : ℕ) : Ordinal)) =
              limitPart v := by
            unfold keyOrd
            rw [finitePart_limitPart_add_nat, ite_eq_left ((min_le_right _ _).trans hll'),
              limitPart_limitPart_add_nat]
          rw [hkey]
          refine Finset.mem_image.mpr ⟨v, hv, ?_⟩
          unfold keyOrd
          rw [ite_eq_left (hfp.trans hll')]
        · have hκv : κ = v := by
            rw [← hvκ]
            unfold keyOrd
            split_ifs with hfp
            · exfalso
              apply h0
              rw [← hvκ]
              unfold keyOrd
              rw [ite_eq_left hfp]
              exact finitePart_limitPart v
            · rfl
          subst hκv
          exact Or.inr (Or.inr ⟨_, rfl, keyOrd_mem_keys l S hv⟩)

/-- Decoding at `l'` and re-encoding at `l` recovers the encoding at `l` on `S`-valued labels. -/
theorem encT_shift_encT {x : ExtOrd} (hx : x = ⊥ ∨ x = ⊤ ∨ ∃ v ∈ S, x = ofOrd v) :
    encT l S (shift l' S ⊤ (encT l' S x)) = encT l S x := by
  rcases hx with rfl | rfl | ⟨v, hv, rfl⟩
  · rfl
  · rfl
  · rw [encT_ofOrd l' S, encOrdK_eq_code, shift_code l' S ⊤ hv]

/-- **The cross-grade recoding transformation**: on cells of grade `≤ l'` labelled in
`S ∪ {⊥, ⊤}`, the encoding at `l'` transforms to the encoding at `l ≥ l'` capped at any `ρ`
self-visible at `l'`.  Witness: decode at `l'`, re-encode at `l`; suppressor `ρ` through `l'`. -/
theorem crossGrade_transformsTo {D : Type*} (grade : D → ℕ) (hll' : l' ≤ l)
    (hgr : ∀ d, grade d ≤ l') (p : D → ExtOrd)
    (hp : ∀ d, p d = ⊥ ∨ p d = ⊤ ∨ ∃ v ∈ S, p d = ofOrd v) {ρ : ExtOrd} (hρ : SelfVis l' ρ) :
    TransformsTo grade (fun d => encT l' S (p d)) (fun d => min (encT l S (p d)) ρ) := by
  refine ⟨fun k => if k ≤ l' then ρ else ⊥, fun x => encT l S (shift l' S ⊤ x),
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro a b hab
    dsimp only
    split_ifs with h1 h2 <;> first | exact le_rfl | exact bot_le | omega
  · intro k
    dsimp only
    split_ifs with h
    · exact (hρ.mono h).symm
    · exact (extVisibilityReplace_bot _ _).symm
  · change encT l S (shift l' S ⊤ ⊥) = ⊥
    rw [shift_bot]
    rfl
  · intro x y hxy
    exact encT_le_keyed l S (keyed_shift l l' S hll' x) (keyed_shift l l' S hll' y)
      (shift_mono l' S ⊤ (extVisibilityReplace_top _ _) (fun _ _ => le_top) hxy)
  · intro x k hle i hi
    dsimp only at hle ⊢
    by_cases hk : k ≤ l'
    · rw [shift_evr_of_le l' S ⊤ (extVisibilityReplace_top _ _) hk x hi,
        encT_evr_of_le l S (hk.trans hll') _ hi]
    · rw [ite_eq_right hk] at hle
      have hbot : encT l S (shift l' S ⊤ x) = ⊥ := le_bot_iff.mp hle
      have hbot' := (encT_eq_bot_iff l S _).mp hbot
      rw [shift_evr_of_bot l' S ⊤ x k i hbot', hbot, encT_bot, extVisibilityReplace_bot]
  · intro d
    dsimp only
    rw [ite_eq_left (hgr d), encT_shift_encT l l' S (hp d)]

/-- **The literal-top form**: with `⊤` coded as the cap code at each grade, the capped encoding
at `l'` transforms to the capped encoding at `l ≥ l'`, capped at `ρ`.  Witness: decode at
`l'`, re-encode at `l`, cap at the cap code of `l`. -/
theorem crossGrade_transformsTo_capped {D : Type*} (grade : D → ℕ) (hll' : l' ≤ l)
    (hgr : ∀ d, grade d ≤ l') (p : D → ExtOrd)
    (hp : ∀ d, p d = ⊥ ∨ p d = ⊤ ∨ ∃ v ∈ S, p d = ofOrd v) {ρ : ExtOrd} (hρ : SelfVis l' ρ) :
    TransformsTo grade (fun d => min (encT l' S (p d)) (ofOrd (capCode l' S)))
      (fun d => min (min (encT l S (p d)) (ofOrd (capCode l S))) ρ) := by
  have hcapvis : ∀ k, k ≤ l' → SelfVis k (ofOrd (capCode l S)) :=
    fun k hk => (capCode_selfVis l S).mono (hk.trans hll')
  have hmono : Monotone (fun x => encT l S (shift l' S ⊤ x)) := fun x y hxy =>
    encT_le_keyed l S (keyed_shift l l' S hll' x) (keyed_shift l l' S hll' y)
      (shift_mono l' S ⊤ (extVisibilityReplace_top _ _) (fun _ _ => le_top) hxy)
  refine ⟨fun k => if k ≤ l' then ρ else ⊥,
    fun x => min (encT l S (shift l' S ⊤ x)) (ofOrd (capCode l S)), ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro a b hab
    dsimp only
    split_ifs with h1 h2 <;> first | exact le_rfl | exact bot_le | omega
  · intro k
    dsimp only
    split_ifs with h
    · exact (hρ.mono h).symm
    · exact (extVisibilityReplace_bot _ _).symm
  · change min (encT l S (shift l' S ⊤ ⊥)) _ = ⊥
    rw [shift_bot, encT_bot]
    exact min_eq_left bot_le
  · exact hmono.min monotone_const
  · intro x k hle i hi
    dsimp only at hle ⊢
    by_cases hk : k ≤ l'
    · rw [shift_evr_of_le l' S ⊤ (extVisibilityReplace_top _ _) hk x hi,
        encT_evr_of_le l S (hk.trans hll') _ hi,
        (extVisibilityReplace_mono k i hi).map_min,
        evr_eq_self_of_selfVis (hcapvis k hk) i]
    · rw [ite_eq_right hk] at hle
      have hbot : min (encT l S (shift l' S ⊤ x)) (ofOrd (capCode l S)) = ⊥ := le_bot_iff.mp hle
      rcases min_eq_bot.mp hbot with hb | hb
      · have hbot' := (encT_eq_bot_iff l S _).mp hb
        rw [shift_evr_of_bot l' S ⊤ x k i hbot', hbot, encT_bot, extVisibilityReplace_bot]
        exact min_eq_left bot_le
      · exact absurd hb (ofOrd_ne_bot _)
  · intro d
    dsimp only
    rw [ite_eq_left (hgr d)]
    rcases hp d with h | h | ⟨v, hv, h⟩ <;> rw [h]
    · simp only [encT_bot, shift_bot, min_eq_left bot_le]
    · simp only [encT_top, min_eq_right le_top, shift_capCode]
    · rw [encT_ofOrd l' S, encOrdK_eq_code,
        min_eq_left (ofOrd_le_ofOrd.mpr (code_le_capCode l' S v)), shift_code l' S ⊤ hv]

end CrossGrade

/-! ## On the actual context -/

namespace ContextSourceRow

universe w

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {r : BlockRequest} (C : ReferenceContext R t [r])

/-- The recoding of a label at grade `l` over the context's values, `⊤` as the cap code. -/
noncomputable def codeLabelAt (l : ℕ) (x : ExtOrd) : ExtOrd :=
  min (encT l (vals C) x) (ofOrd (capCode l (vals C)))

/-- At the threshold `N` this is the candidate controller row's recoding. -/
theorem codeLabelAt_N (x : ExtOrd) : codeLabelAt C C.N x = codeLabel C x :=
  (codeLabel_eq_cap C x).symm

/-- The actual labels lie in the context's values, `⊥` or `⊤`. -/
theorem actual_mem (c : cellType C) :
    actual C c = ⊥ ∨ actual C c = ⊤ ∨ ∃ v ∈ vals C, actual C c = ofOrd v := by
  rcases c with d | u
  · change C.p₀.label d.1 = ⊥ ∨ C.p₀.label d.1 = ⊤ ∨ ∃ v ∈ vals C, C.p₀.label d.1 = ofOrd v
    rcases ExtOrd.cases (C.p₀.label d.1) with h | h | ⟨v, h⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr ⟨v, mem_vals_of_label C h, h⟩)
  · exact Or.inr (Or.inr ⟨r.value, value_mem_vals C, rfl⟩)

/-- **Cross-grade locality between two candidate rows over the actual context**: on the cells
of grade `≤ l'`, the recoding at `l'` of the actual labels transforms to the recoding at
`l ≥ l'`, capped at any `ρ` self-visible at `l'` — in particular at the higher row's own value
at the lower cell. -/
theorem crossGrade_actual {l l' : ℕ} (hll' : l' ≤ l) {ρ : ExtOrd} (hρ : SelfVis l' ρ) :
    TransformsTo (fun c : {c : cellType C // grade C c ≤ l'} => grade C c.1)
      (fun c => codeLabelAt C l' (actual C c.1))
      (fun c => min (codeLabelAt C l (actual C c.1)) ρ) :=
  crossGrade_transformsTo_capped l l' (vals C) _ hll'
    (fun c : {c : cellType C // grade C c ≤ l'} => c.2)
    (fun c : {c : cellType C // grade C c ≤ l'} => actual C c.1)
    (fun c : {c : cellType C // grade C c ≤ l'} => actual_mem C c.1) hρ

end ContextSourceRow

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GuardActivation
section _Consolidated_003

/-! # Guard activation from the actual reference context (strict-lower-stage calibration)

The reviewer's assignment (2026-09-18, item 2): for a limit stage `β < α`, construct actual
references and a marker `β + j` inside the receiving model, choose the threshold after their
offsets are known, obtain the dominating cap, and show that **every** relevant actual coface
activates the capped-offset guard of `Knight/OffsetGuard.lean` — derived from the context, not
assumed at each step.

* The reference context of `Knight/ReferenceContext.lean` already does the construction
  (uniformity for the references and the block-`β` marker, threshold after the offsets,
  padding, high-grade dominance for the cap).  What it does not record is that the
  representatives' **grades** are below the threshold — needed for guard reflection.  That
  bound is true of the construction (the representatives are cells of a context of arity below
  `N`, transported along cofaces), so `exists_referenceContext_graded` reruns the assembly with
  the grade tracked, without changing the structure on `main`.
* `exists_controller`: in every coface `q` of the context (any extension domain), completeness
  supplies a full-scope cell of grade `N` and availability from the old cap a controller `Θ` at
  that index with `q cap ≤ q Θ`.
* `guard_active`: at such a `Θ`, the ordinary capped labelling `min (q ·) (q Θ)` satisfies
  `Guard j marker cap`, `j` the marker's offset: the old labels are literal in the coface, and
  `marker ≤ cap ≤ Θ` collapses the capped marker to `β + j`.  Here the stable labelling *is* the
  ordinary one: no stable value is needed in this regime.
* `guarded_correct_capped`: the two-labelling readback of `OffsetGuard` without the `⊤`
  hypothesis — for any transportable predicate `Φ`, safety of the controller's row plus the
  guard on the stable capped labelling gives `Φ` of the ordinary capped labelling.
* `read_proper_capped` / `read_top_capped`: from finite-value correctness resp. the cutoff
  lower bound of the capped labelling, a requested proper value strictly below the cap is read
  **exactly**, and a requested cell whose representative is the block-`β` marker reads at least
  `β`, i.e. `⊤` after reduction at `β` (the block-floor condition, never raw marker domination).

The safe rows themselves (a probe whose controller rows satisfy `Safe`) are supplied by the
separate probe-producing session; nothing here constructs them.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan Transform

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}

/-! ## The grade of the representatives is below the threshold -/

namespace Ctx

/-- Every cell of a context type has grade at most the context's arity. -/
theorem grade_le_arity (C : Ctx R t) (c : Cell C.p₀.scheme.scheme) :
    C.p₀.scheme.scheme.grade c ≤ C.m :=
  (C.p₀.scheme.scheme.grade_le_card_scope c).trans
    ((Finset.card_le_card (Finset.subset_univ _)).trans (Finset.card_fin _).le)

/-- The graded form of `HasCellsWith`: the representatives have grade at most `K`. -/
def HasCellsGraded (C : Ctx R t) (rs : List BlockRequest) (off : ∀ r, r ∈ rs → ℕ)
    (K : ℕ) : Prop :=
  ∀ r (hr : r ∈ rs), ∃ c : Cell C.p₀.scheme.scheme,
    C.p₀.label c = ofOrd (r.block + off r hr) ∧ C.p₀.scheme.scheme.grade c ≤ K

theorem HasCellsWith.graded {C : Ctx R t} {rs : List BlockRequest} {off : ∀ r, r ∈ rs → ℕ}
    (h : C.HasCellsWith rs off) : C.HasCellsGraded rs off C.m := by
  intro r hr
  obtain ⟨c, hc⟩ := h r hr
  exact ⟨c, hc, C.grade_le_arity c⟩

/-- Graded cells transport along a coface step (labels and grades of old cells are literal). -/
theorem HasCellsGraded.step {C : Ctx R t} {rs : List BlockRequest} {off : ∀ r, r ∈ rs → ℕ}
    {K : ℕ} (h : C.HasCellsGraded rs off K) {y : M} {hy : y ∉ Set.range C.ctx}
    {q : S α.1 (C.m + 1)} (hq : IsCoface C.p₀ q) (heval : R.eval (snoc C.ctx y hy) = some q) :
    (C.step y hy q heval).HasCellsGraded rs off K := by
  intro r hr
  obtain ⟨c, hc, hg⟩ := h r hr
  refine ⟨hq.extendsDomain.cellOf c, ?_, ?_⟩
  · exact (hq.label_cellOf c).trans hc
  · exact (hq.extendsDomain.grade_cellOf c).trans_le hg

/-- Padding with the grade bound kept. -/
theorem exists_pad_graded (hM : R.IsModel) (C : Ctx R t) (rs : List BlockRequest)
    (off : ∀ r, r ∈ rs → ℕ) {K : ℕ} (h : C.HasCellsGraded rs off K) (k : ℕ) :
    ∃ C' : Ctx R t, C'.m = C.m + k ∧ C'.HasCellsGraded rs off K := by
  induction k with
  | zero => exact ⟨C, rfl, h⟩
  | succ k ih =>
    obtain ⟨C₁, hm, h₁⟩ := ih
    obtain ⟨y, hy, q, -, hcof, heval⟩ :=
      hM.highGradeDominance C₁.ctx C₁.p₀ C₁.eval_ctx 0 stage_pos
    refine ⟨C₁.step y hy q heval, ?_, h₁.step hcof heval⟩
    change C₁.m + 1 = C.m + (k + 1)
    omega

end Ctx

/-- **The reference context with graded representatives**: the construction of
`exists_referenceContext`, rerun with the grade of every representative tracked; each
representative has grade at most the threshold. -/
theorem exists_referenceContext_graded (hM : R.IsModel) (p : S α.1 n) (hp : R.eval t = some p)
    (reqs : List BlockRequest)
    (hreqs : ∀ r ∈ reqs, Value.IsNonSuccessor r.block ∧ r.block < α.1) :
    ∃ C : ReferenceContext R t reqs,
      ∀ r ∈ reqs, C.p₀.scheme.scheme.grade (C.repBase r.block) ≤ C.N := by
  classical
  obtain ⟨C₁, h₁⟩ := exists_ctx_hasCells hM (Ctx.root p hp) reqs hreqs
  choose cell₁ off hcell₁ using h₁
  have h₁' : C₁.HasCellsWith reqs off := fun r hr => ⟨cell₁ r hr, hcell₁ r hr⟩
  have h₁g : C₁.HasCellsGraded reqs off C₁.m := h₁'.graded
  let offs : List ℕ := reqs.attach.map fun x => off x.1 x.2
  let N : ℕ := C₁.m + 1 + natMax offs + natMax (reqs.map fun r => r.offset)
  have hN_off : ∀ r (hr : r ∈ reqs), off r hr < N := by
    intro r hr
    have : off r hr ≤ natMax offs :=
      le_natMax (List.mem_map.mpr ⟨⟨r, hr⟩, List.mem_attach _ _, rfl⟩)
    omega
  have hN_req : ∀ r ∈ reqs, r.offset < N := by
    intro r hr
    have : r.offset ≤ natMax (reqs.map fun r => r.offset) :=
      le_natMax (List.mem_map_of_mem hr)
    omega
  have hm₁N : C₁.m < N := by omega
  obtain ⟨C₂, hm₂, h₂⟩ := Ctx.exists_pad_graded hM C₁ reqs off h₁g (N - 1 - C₁.m)
  have hm₂' : C₂.m + 1 = N := by omega
  let vals : List Ordinal.{0} :=
    (reqs.map fun r => r.value) ++
      (reqs.attach.map fun x => x.1.block + ((off x.1 x.2 : ℕ) : Ordinal.{0}))
  have hvals : ∀ a ∈ vals, a < α.1 := by
    intro a ha
    rcases List.mem_append.mp ha with ha | ha
    · obtain ⟨r, hr, rfl⟩ := List.mem_map.mp ha
      exact add_nat_lt_stage (hreqs r hr).2 r.offset
    · obtain ⟨x, -, rfl⟩ := List.mem_map.mp ha
      exact add_nat_lt_stage (hreqs x.1 x.2).2 _
  have hγ : listMax vals < α.1 := listMax_lt stage_pos hvals
  obtain ⟨y, hy, q, ⟨cap, hcapg, hcapl⟩, hcof, heval⟩ :=
    hM.highGradeDominance C₂.ctx C₂.p₀ C₂.eval_ctx (listMax vals) hγ
  let C₃ := C₂.step y hy q heval
  have h₃ : ∀ r (hr : r ∈ reqs), ∃ c : Cell q.scheme.scheme,
      q.label c = ofOrd (r.block + off r hr) ∧ q.scheme.scheme.grade c ≤ C₁.m :=
    h₂.step hcof heval
  choose cell₃ hcell₃ hgrade₃ using h₃
  let repBase : Ordinal.{0} → Cell q.scheme.scheme := totalize reqs cell₃ cap
  let repOff : Ordinal.{0} → ℕ := totalize reqs off 0
  have hrep_label : ∀ μ (h : ∃ r ∈ reqs, r.block = μ),
      q.label (repBase μ) = ofOrd (μ + repOff μ) := by
    intro μ h
    change q.label (totalize reqs cell₃ cap μ) =
      ofOrd (μ + ((totalize reqs off 0 μ : ℕ) : Ordinal.{0}))
    rw [totalize_of_ex reqs cell₃ cap h, totalize_of_ex reqs off 0 h]
    have e := hcell₃ (pick reqs μ h) (pick_mem reqs μ h)
    rw [pick_block reqs μ h] at e
    exact e
  have hrep_grade : ∀ μ (h : ∃ r ∈ reqs, r.block = μ),
      q.scheme.scheme.grade (repBase μ) ≤ N := by
    intro μ h
    change q.scheme.scheme.grade (totalize reqs cell₃ cap μ) ≤ N
    rw [totalize_of_ex reqs cell₃ cap h]
    exact (hgrade₃ _ _).trans hm₁N.le
  have hoff_lt : ∀ μ (h : ∃ r ∈ reqs, r.block = μ), repOff μ < N := by
    intro μ h
    change totalize reqs off 0 μ < N
    rw [totalize_of_ex reqs off 0 h]
    exact hN_off _ _
  have hrep_le : ∀ μ (h : ∃ r ∈ reqs, r.block = μ), q.label (repBase μ) ≤ q.label cap := by
    intro μ h
    rw [hrep_label μ h]
    have hmem : μ + ((repOff μ : ℕ) : Ordinal.{0}) ∈ vals := by
      refine List.mem_append_right _ (List.mem_map.mpr
        ⟨⟨pick reqs μ h, pick_mem reqs μ h⟩, List.mem_attach _ _, ?_⟩)
      change (pick reqs μ h).block + ((off (pick reqs μ h) (pick_mem reqs μ h) : ℕ) : Ordinal.{0})
        = μ + ((totalize reqs off 0 μ : ℕ) : Ordinal.{0})
      rw [totalize_of_ex reqs off 0 h, pick_block reqs μ h]
    exact le_of_lt (lt_of_le_of_lt (ofOrd_le_ofOrd.mpr (le_listMax (l := vals) hmem)) hcapl)
  refine ⟨⟨C₃.m, C₃.ctx, C₃.proj, C₃.proj_ctx, C₃.p₀, C₃.eval_ctx, N, cap, ?_, ?_,
    repBase, repOff, ?_, ?_, ?_, hN_req⟩, ?_⟩
  · change q.scheme.scheme.grade cap = N
    rw [hcapg]; exact hm₂'
  · intro r hr
    change ofOrd r.value < q.label cap
    exact lt_of_le_of_lt (ofOrd_le_ofOrd.mpr (le_listMax (l := vals)
      (List.mem_append_left _ (List.mem_map_of_mem hr)))) hcapl
  · intro r hr; exact hrep_label r.block ⟨r, hr, rfl⟩
  · intro r hr; exact hoff_lt r.block ⟨r, hr, rfl⟩
  · intro r hr; exact hrep_le r.block ⟨r, hr, rfl⟩
  · intro r hr; exact hrep_grade r.block ⟨r, hr, rfl⟩

/-! ## The controller and the guard in every coface of the context -/

namespace ReferenceContext

variable {reqs : List BlockRequest} (C : ReferenceContext R t reqs)

/-- The threshold is positive (it is the grade of the cap). -/
theorem N_pos : 0 < C.N := by
  have := C.p₀.scheme.scheme.grade_pos C.capBase
  rwa [C.cap_grade] at this

/-- The threshold is at most the context's arity (the cap is a cell of the context). -/
theorem N_le_m : C.N ≤ C.m := by
  have h := C.p₀.scheme.scheme.grade_le_card_scope C.capBase
  rw [C.cap_grade] at h
  exact h.trans ((Finset.card_le_card (Finset.subset_univ _)).trans (Finset.card_fin _).le)

/-- **The controller**: in every coface of the context, completeness supplies a full-scope cell
of grade `N`, and availability from the old cap supplies a controller at that index dominating
the cap. -/
theorem exists_controller (q : S α.1 (C.m + 1)) (hcof : IsCoface C.p₀ q) :
    ∃ Θ : Cell q.scheme.scheme, q.scheme.scheme.cell Θ = (Finset.univ, C.N) ∧
      q.label (hcof.extendsDomain.cellOf C.capBase) ≤ q.label Θ := by
  have hmem : ((Finset.univ : Finset (Fin (C.m + 1))), C.N) ∈
      Plan.gradedPlan q.scheme.scheme.plan := by
    refine Plan.mem_gradedPlan.mpr ⟨q.scheme.scheme.isPlan.domain_mem, C.N_pos, ?_⟩
    rw [Finset.card_fin]
    exact C.N_le_m.trans (Nat.le_succ _)
  obtain ⟨Xi₀, hXi₀⟩ := q.scheme.complete _ hmem
  have hg : q.scheme.scheme.grade (hcof.extendsDomain.cellOf C.capBase) =
      q.scheme.scheme.grade Xi₀ := by
    rw [hcof.extendsDomain.grade_cellOf, C.cap_grade]
    exact (congrArg Prod.snd hXi₀).symm
  have hs : q.scheme.scheme.scope (hcof.extendsDomain.cellOf C.capBase) ⊆
      q.scheme.scheme.scope Xi₀ := by
    rw [show q.scheme.scheme.scope Xi₀ = Finset.univ from congrArg Prod.fst hXi₀]
    exact Finset.subset_univ _
  obtain ⟨Θ, hΘ, hle⟩ := q.respects.availability _ Xi₀ hs hg
  exact ⟨Θ, hΘ.trans hXi₀, hle⟩

variable {β : LimitStage}

/-- The marker's label is `β + j`, `j = C.repOff β`. -/
theorem marker_label (hβ : blockRequest β ∈ reqs) :
    C.p₀.label (C.repBase β.1) = ofOrd (β.1 + C.repOff β.1) :=
  C.rep_label _ hβ

theorem marker_offset_lt (hβ : blockRequest β ∈ reqs) : C.repOff β.1 < C.N := C.rep_off_lt _ hβ

theorem marker_le_cap (hβ : blockRequest β ∈ reqs) :
    C.p₀.label (C.repBase β.1) ≤ C.p₀.label C.capBase := C.rep_le_cap _ hβ

theorem stage_lt_cap (hβ : blockRequest β ∈ reqs) : ofOrd β.1 < C.p₀.label C.capBase := by
  have := C.cap_dom _ hβ
  rwa [blockRequest_value] at this

/-- A cell of the coface of grade at most `N` lies below a controller at `(univ, N)`. -/
theorem below_controller {q : S α.1 (C.m + 1)} {Θ : Cell q.scheme.scheme}
    (hΘ : q.scheme.scheme.cell Θ = (Finset.univ, C.N)) {d : Cell q.scheme.scheme}
    (hd : q.scheme.scheme.grade d ≤ C.N) :
    GradedLe (q.scheme.scheme.cell d) (q.scheme.scheme.cell Θ) := by
  rw [hΘ]
  exact ⟨Finset.subset_univ _, hd⟩

/-- The old cap, below a controller at `(univ, N)`. -/
noncomputable def capBelow {q : S α.1 (C.m + 1)} (hcof : IsCoface C.p₀ q) {Θ : Cell q.scheme.scheme}
    (hΘ : q.scheme.scheme.cell Θ = (Finset.univ, C.N)) :
    q.scheme.scheme.below (q.scheme.scheme.cell Θ) :=
  ⟨hcof.extendsDomain.cellOf C.capBase, C.below_controller hΘ
    (by rw [hcof.extendsDomain.grade_cellOf, C.cap_grade])⟩

/-- The block-`β` marker, below a controller at `(univ, N)` (its grade is at most `N`). -/
noncomputable def markerBelow {q : S α.1 (C.m + 1)} (hcof : IsCoface C.p₀ q)
    {Θ : Cell q.scheme.scheme}
    (hΘ : q.scheme.scheme.cell Θ = (Finset.univ, C.N))
    (hgr : C.p₀.scheme.scheme.grade (C.repBase β.1) ≤ C.N) :
    q.scheme.scheme.below (q.scheme.scheme.cell Θ) :=
  ⟨hcof.extendsDomain.cellOf (C.repBase β.1), C.below_controller hΘ
    (by rw [hcof.extendsDomain.grade_cellOf]; exact hgr)⟩

theorem grade_capBelow {q : S α.1 (C.m + 1)} (hcof : IsCoface C.p₀ q)
    {Θ : Cell q.scheme.scheme} (hΘ : q.scheme.scheme.cell Θ = (Finset.univ, C.N)) :
    q.scheme.scheme.grade (C.capBelow hcof hΘ).1 = C.N := by
  change q.scheme.scheme.grade (hcof.extendsDomain.cellOf C.capBase) = C.N
  rw [hcof.extendsDomain.grade_cellOf, C.cap_grade]

theorem grade_markerBelow {q : S α.1 (C.m + 1)} (hcof : IsCoface C.p₀ q)
    {Θ : Cell q.scheme.scheme} (hΘ : q.scheme.scheme.cell Θ = (Finset.univ, C.N))
    (hgr : C.p₀.scheme.scheme.grade (C.repBase β.1) ≤ C.N) :
    q.scheme.scheme.grade (C.markerBelow hcof hΘ hgr).1 ≤ C.N := by
  change q.scheme.scheme.grade (hcof.extendsDomain.cellOf (C.repBase β.1)) ≤ C.N
  rw [hcof.extendsDomain.grade_cellOf]
  exact hgr

theorem label_capBelow {q : S α.1 (C.m + 1)} (hcof : IsCoface C.p₀ q)
    {Θ : Cell q.scheme.scheme} (hΘ : q.scheme.scheme.cell Θ = (Finset.univ, C.N)) :
    q.label (C.capBelow hcof hΘ).1 = C.p₀.label C.capBase :=
  hcof.label_cellOf _

theorem label_markerBelow (hβ : blockRequest β ∈ reqs) {q : S α.1 (C.m + 1)}
    (hcof : IsCoface C.p₀ q)
    {Θ : Cell q.scheme.scheme} (hΘ : q.scheme.scheme.cell Θ = (Finset.univ, C.N))
    (hgr : C.p₀.scheme.scheme.grade (C.repBase β.1) ≤ C.N) :
    q.label (C.markerBelow hcof hΘ hgr).1 = ofOrd (β.1 + C.repOff β.1) :=
  (hcof.label_cellOf _).trans (C.marker_label hβ)

/-- **Guard activation**: at a controller dominating the old cap, the ordinary capped labelling
of every coface of the context satisfies the guard with the marker's own offset. -/
theorem guard_active (hβ : blockRequest β ∈ reqs) {q : S α.1 (C.m + 1)}
    (hcof : IsCoface C.p₀ q) {Θ : Cell q.scheme.scheme}
    (hΘ : q.scheme.scheme.cell Θ = (Finset.univ, C.N))
    (hgr : C.p₀.scheme.scheme.grade (C.repBase β.1) ≤ C.N)
    (hcapΘ : q.label (hcof.extendsDomain.cellOf C.capBase) ≤ q.label Θ) :
    Guard (C.repOff β.1) (C.markerBelow hcof hΘ hgr) (C.capBelow hcof hΘ)
      (fun d => min (q.label d.1) (q.label Θ)) := by
  have hlim : limitPart β.1 = β.1 := limitPart_eq_self_of_isNonSuccessor (Or.inr β.2)
  have ha := C.label_markerBelow hβ hcof hΘ hgr
  have hC := C.label_capBelow hcof hΘ
  have haC : q.label (C.markerBelow hcof hΘ hgr).1 ≤ q.label (C.capBelow hcof hΘ).1 := by
    rw [ha, hC, ← C.marker_label hβ]
    exact C.marker_le_cap hβ
  have hCΘ : q.label (C.capBelow hcof hΘ).1 ≤ q.label Θ := hcapΘ
  refine ⟨β.1 + C.repOff β.1, ?_, finitePart_limitPart_add_nat' hlim _⟩
  change min (min (q.label (C.markerBelow hcof hΘ hgr).1) (q.label Θ))
    (min (q.label (C.capBelow hcof hΘ).1) (q.label Θ)) = _
  rw [min_eq_left (haC.trans hCΘ), min_eq_left hCΘ, min_eq_left haC, ha]

end ReferenceContext

/-! ## Two-labelling readback, capped at the controller -/

section Readback

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}

/-- **Two-labelling readback at a controller, capped**: for a predicate `Φ` preserved by
faithful transformation, a controller `Θ` whose row is safe, and the guard active on the stable
capped labelling at `Θ`, the ordinary capped labelling satisfies `Φ`.  (`guarded_readback_at`
is the case `q Θ = ⊤` for the two finite correctness predicates.) -/
theorem guarded_correct_capped {Θ : Cell D} {Φ : (D.below (D.cell Θ) → ExtOrd) → Prop}
    (hΦ : ∀ f f', TransformsTo (fun d : D.below (D.cell Θ) => D.grade d.1) f f' → Φ f → Φ f')
    {q s : Cell D → ExtOrd} (hq : RespectsSemantics sem q) (hs : RespectsSemantics sem s)
    {N j : ℕ} (hj : j < N) {a C : D.below (D.cell Θ)} (hC : D.grade C.1 = N)
    (ha : D.grade a.1 ≤ N) (hsafe : Safe Φ j a C (sem.E Θ))
    (hguard : Guard j a C (fun d => min (s d.1) (s Θ))) :
    Φ (fun d => min (q d.1) (q Θ)) :=
  hΦ _ _ (hq.locality Θ) (hsafe (hguard.reflect (hs.locality Θ) hC ha hj))

end Readback

/-! ## Reading the capped correctness predicates -/

/-- From `min x c = v` with `v < c`, `x = v`. -/
theorem eq_of_min_eq_of_lt {x c v : ExtOrd} (h : min x c = v) (hv : v < c) : x = v := by
  rcases le_total x c with hx | hx
  · rwa [min_eq_left hx] at h
  · rw [min_eq_right hx] at h
    rw [h] at hv
    exact absurd hv (lt_irrefl _)

variable {D' : Type*} {grade : D' → ℕ}

/-- **Exact proper readback under a cap**: from finite-value correctness of a labelling capped
at `c`, a request whose representative reads `μ + j'` (`j' < N`, `μ` a limit) and whose value
`μ + i` lies strictly below the cap, which is at most `c`, is read exactly. -/
theorem read_proper_capped {R : FiniteReferenceData D' grade} {f : D' → ExtOrd} {c : ExtOrd}
    (hc : R.Correct (fun d => min (f d) c)) (ht : f R.trigger ≠ ⊥) (hct : c ≠ ⊥)
    (hcap : f R.cap ≤ c) {r : FiniteRequest D'} (hr : r ∈ R.requests)
    (hlim : limitPart r.block = r.block) {j' : ℕ} (hj' : j' < R.N)
    (href : f (R.rep r.block) = ofOrd (r.block + j')) (hrep : f (R.rep r.block) ≤ f R.cap)
    (hlt : ofOrd (r.block + r.offset) < f R.cap) :
    f r.cell = ofOrd (r.block + r.offset) := by
  have h := hc (by
    intro h0
    change min (f R.trigger) c = ⊥ at h0
    rcases le_total (f R.trigger) c with h1 | h1
    · rw [min_eq_left h1] at h0; exact ht h0
    · rw [min_eq_right h1] at h0; exact hct h0) r hr
  change min (min (f r.cell) c) (min (f R.cap) c) =
    min (extVisibilityReplace (min (f (R.rep r.block)) c) R.N r.offset) (min (f R.cap) c) at h
  rw [min_eq_left hcap, min_eq_left (hrep.trans hcap), href,
    extVisibilityReplace_of_finitePart_lt (by rw [finitePart_limitPart_add_nat' hlim]; exact hj'),
    limitPart_add_nat_of_limitPart_eq hlim, min_eq_left hlt.le, min_assoc, min_eq_right hcap] at h
  exact eq_of_min_eq_of_lt h hlt

/-- **Threshold readback under a cap** (the block-floor condition): from the cutoff lower bound
of a labelling capped at `c`, a request with offset `0` whose representative reads `β + j`
(`j < N`, `β` a limit) below the cap, which is at most `c`, and with `β` below the cap, reads at
least `β`, i.e. `⊤` after reduction at `β`. -/
theorem read_top_capped {R : FiniteReferenceData D' grade} {f : D' → ExtOrd} {c : ExtOrd}
    (hc : R.CutoffBound (fun d => min (f d) c)) (ht : f R.trigger ≠ ⊥) (hct : c ≠ ⊥)
    (hcap : f R.cap ≤ c) {r : FiniteRequest D'} (hr : r ∈ R.requests) (h0 : r.offset = 0)
    (hlim : limitPart r.block = r.block) {j : ℕ} (hj : j < R.N)
    (href : f (R.rep r.block) = ofOrd (r.block + j)) (hrep : f (R.rep r.block) ≤ f R.cap)
    (hlt : ofOrd r.block < f R.cap) :
    ofOrd r.block ≤ f r.cell ∧ truncExt r.block (f r.cell) = ⊤ := by
  have h := hc (by
    intro h0
    change min (f R.trigger) c = ⊥ at h0
    rcases le_total (f R.trigger) c with h1 | h1
    · rw [min_eq_left h1] at h0; exact ht h0
    · rw [min_eq_right h1] at h0; exact hct h0) r hr
  change min (extVisibilityReplace (min (f (R.rep r.block)) c) R.N r.offset) (min (f R.cap) c) ≤
    min (min (f r.cell) c) (min (f R.cap) c) at h
  rw [min_eq_left hcap, min_eq_left (hrep.trans hcap), href, h0,
    extVisibilityReplace_of_finitePart_lt (by rw [finitePart_limitPart_add_nat' hlim]; exact hj),
    limitPart_add_nat_of_limitPart_eq hlim, Nat.cast_zero, add_zero, min_eq_left hlt.le, min_assoc,
    min_eq_right hcap] at h
  have hle : ofOrd r.block ≤ f r.cell := h.trans (min_le_left _ _)
  exact ⟨hle, truncExt_eq_top_of_ge hle⟩

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.SameStageCalibration
section _Consolidated_004

/-! # Same-stage calibration from an attained stable marker and top-grade growth

The reviewer's assignment (2026-09-18, item 3): at the model's own stage, guard activation
cannot come from an ordinary label strictly below the cap (the marker is labelled `⊤`).  It
comes from the **stable labelling**: an attained marker `a` with ordinary label `⊤` and stable
value `α + j`, `0 < j`, together with top-grade growth, which supplies a cover with a
top-labelled full-scope cell of grade `N > j` — the cap — chosen **after** `j` and every other
offset are known.  In every coface the model realizes over that cover:

* the stable labelling is lawful on the same rows (`stableLiftRespects`), so the guard on the
  stable capped labelling reflects to the controller's row;
* the stable value of the marker is retained (`stableValue_mapCell`, along the cover and along
  the coface), and the stable values of the top-labelled grade-`N` cap and controller are at
  least `α + N > α + j` (`stable_ge_of_top`: at least `α` and `N`-visible), so the capped
  stable marker is `α + j` (`stable_guard_active`);
* the ordinary labelling reads back: the controller is labelled `⊤` (`exists_top_controller`),
  so `guarded_readback_at` transports the row's correctness to the ordinary labels, proper
  requests read exactly (`read_proper`) and, with the block-floor bound, top requests read
  literally `⊤` (`read_top_of_cutoffBound`).

**Explicit hypotheses, not asserted branches.**  The attained marker and top-grade growth are
hypotheses here: they are what the positive tight grade-defect branch supplies, and this module
does not claim them for the band-defect, zero-threshold, or bounded-top-grade branches, nor
does it use a threshold-vacuous infinity anchor.  The safe rows are supplied by the probe.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan Transform

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M}

/-! ## A top cap of high grade from top-grade growth -/

/-- **The cover with a top cap**: top-grade growth over a realized tuple supplies a realized
cover with a full-scope cell labelled `⊤` of grade above any prescribed bound; the root is a
face of the cover. -/
theorem exists_top_cap (hM : R.IsModel) (hg : R.HasTopGradeGrowth) {n : ℕ} {t : Fin n ↪ M}
    {p : S α.1 n} (hp : R.eval t = some p) (K : ℕ) :
    ∃ (m : ℕ) (u : Fin m ↪ M) (g : Fin n ↪ Fin m) (q : S α.1 m) (_hu : R.eval u = some q)
      (_hgu : g.trans u = t) (_hpq : typeMap g q = some p) (N : ℕ) (cap : Cell q.scheme.scheme),
      K < N ∧ q.scheme.scheme.cell cap = (Finset.univ, N) ∧ q.label cap = ⊤ := by
  obtain ⟨m, u, g, q, hu, hgu, hK⟩ := (hM.hasTopGradeGrowth_iff.mp hg) K t
  have hpq : typeMap g q = some p := by
    have h := hM.consistent u q g hu
    rw [hgu, hp] at h
    exact h.symm
  have hne : q.topGrades.Nonempty := by
    by_contra hno
    rw [Set.not_nonempty_iff_eq_empty] at hno
    have h0 : q.topGrade = 0 := by
      unfold StageType.topGrade
      rw [hno, csSup_empty]
      rfl
    omega
  have hmem : q.topGrade ∈ q.topGrades := Nat.sSup_mem hne q.topGrades_bddAbove
  obtain ⟨cap, hsc, hgr, hlab⟩ := hmem
  exact ⟨m, u, g, q, hu, hgu, hpq, q.topGrade, cap, hK, Prod.ext hsc hgr, hlab⟩

/-! ## Stable values of top-labelled cells of grade `N` -/

/-- The stage is its own limit part. -/
theorem limitPart_stage : limitPart α.1 = α.1 :=
  limitPart_eq_self_of_isNonSuccessor (Or.inr α.2)

/-- A proper ordinal at least `α` (a limit) and `N`-visible is at least `α + N`. -/
theorem stage_add_le_of_selfVis {γ : Ordinal.{0}} (hγ : α.1 ≤ γ) {N : ℕ}
    (hN : SelfVis N (ofOrd γ)) : α.1 + N ≤ γ := by
  rw [selfVis_ofOrd_iff] at hN
  have h1 : α.1 ≤ limitPart γ := by
    have := limitPart_mono hγ
    rwa [limitPart_stage] at this
  calc α.1 + (N : Ordinal.{0}) ≤ limitPart γ + (N : Ordinal.{0}) := add_le_add_left h1 _
    _ ≤ limitPart γ + finitePart γ := add_le_add_right (Nat.cast_le.mpr hN) _
    _ = γ := limitPart_add_finitePart γ

/-- **Stable values of top-labelled cells**: at a cell of grade `N` labelled `⊤`, the stable
value is `⊤` or a proper ordinal at least `α + N` (at least `α`, and `N`-visible by lawfulness
of the stable labelling). -/
theorem stable_ge_of_top (hM : R.IsModel) {m : ℕ} {u : Fin m ↪ M} {q : S α.1 m}
    (hu : R.eval u = some q) {Θ : Cell q.scheme.scheme} (hΘ : q.label Θ = ⊤) :
    ofOrd (α.1 + q.scheme.scheme.grade Θ) ≤ R.stableValue u q Θ := by
  have hα := le_stableValue_of_top (R := R) hu hΘ
  have hvis : SelfVis (q.scheme.scheme.grade Θ) (R.stableValue u q Θ) :=
    ((stableLiftRespects hM hu).orderly Θ).symm
  rcases ExtOrd.cases (R.stableValue u q Θ) with hb | ht | ⟨γ, hγ⟩
  · rw [hb] at hα; exact absurd hα (not_ofOrd_le_bot _)
  · rw [ht]; exact le_top
  · rw [hγ] at hα hvis ⊢
    exact ofOrd_le_ofOrd.mpr (stage_add_le_of_selfVis (ofOrd_le_ofOrd.mp hα) hvis)

/-- `α + j < α + N` for `j < N`. -/
theorem stage_add_lt {j N : ℕ} (h : j < N) : ofOrd (α.1 + j) < ofOrd (α.1 + N) :=
  ofOrd_lt_ofOrd.mpr (add_lt_add_right (Nat.cast_lt.mpr h) _)

/-! ## The controller and the stable guard in a realized coface -/

variable (hM : R.IsModel) {m : ℕ} {u : Fin m ↪ M} {q₀ : S α.1 m} (hu : R.eval u = some q₀)
  {N : ℕ} {cap : Cell q₀.scheme.scheme} (hcap : q₀.scheme.scheme.cell cap = (Finset.univ, N))
  (hcapl : q₀.label cap = ⊤)
  {y : M} {hy : y ∉ Set.range u} {Q : S α.1 (m + 1)} (hQ : R.eval (snoc u y hy) = some Q)

include hM hu hQ in
/-- A realized one-point extension is a coface (exact consistency). -/
theorem isCoface_realized : IsCoface q₀ Q := isCoface_of_consistent hM.consistent hu hQ

include hcap hcapl in
/-- **The top controller**: in a coface, availability from the top-labelled cap of grade `N`
toward the full-scope grade-`N` index gives a controller labelled `⊤`. -/
theorem exists_top_controller (hcof : IsCoface q₀ Q) :
    ∃ Θ : Cell Q.scheme.scheme, Q.scheme.scheme.cell Θ = (Finset.univ, N) ∧ Q.label Θ = ⊤ := by
  have hN : 0 < N := by
    have := q₀.scheme.scheme.grade_pos cap
    rwa [show q₀.scheme.scheme.grade cap = N from congrArg Prod.snd hcap] at this
  have hNm : N ≤ m := by
    have h := q₀.scheme.scheme.grade_le_card_scope cap
    rw [show q₀.scheme.scheme.grade cap = N from congrArg Prod.snd hcap] at h
    exact h.trans ((Finset.card_le_card (Finset.subset_univ _)).trans (Finset.card_fin _).le)
  have hmem : ((Finset.univ : Finset (Fin (m + 1))), N) ∈
      Plan.gradedPlan Q.scheme.scheme.plan := by
    refine Plan.mem_gradedPlan.mpr ⟨Q.scheme.scheme.isPlan.domain_mem, hN, ?_⟩
    rw [Finset.card_fin]
    exact hNm.trans (Nat.le_succ _)
  obtain ⟨Xi₀, hXi₀⟩ := Q.scheme.complete _ hmem
  have hg : Q.scheme.scheme.grade (mapCell hcof cap) = Q.scheme.scheme.grade Xi₀ := by
    rw [grade_mapCell hcof cap, show q₀.scheme.scheme.grade cap = N from congrArg Prod.snd hcap]
    exact (congrArg Prod.snd hXi₀).symm
  have hs : Q.scheme.scheme.scope (mapCell hcof cap) ⊆ Q.scheme.scheme.scope Xi₀ := by
    rw [show Q.scheme.scheme.scope Xi₀ = Finset.univ from congrArg Prod.fst hXi₀]
    exact Finset.subset_univ _
  obtain ⟨Θ, hΘ, hle⟩ := Q.respects.availability _ Xi₀ hs hg
  refine ⟨Θ, hΘ.trans hXi₀, ?_⟩
  rw [label_mapCell hcof cap, hcapl] at hle
  exact top_le_iff.mp hle

include hcap in
/-- The cap has grade `N`. -/
theorem grade_cap : q₀.scheme.scheme.grade cap = N := congrArg Prod.snd hcap

/-- A cell of grade at most `N` lies below a cell at `(univ, N)`. -/
theorem below_of_grade_le {Θ d : Cell Q.scheme.scheme}
    (hΘ : Q.scheme.scheme.cell Θ = (Finset.univ, N)) (hd : Q.scheme.scheme.grade d ≤ N) :
    GradedLe (Q.scheme.scheme.cell d) (Q.scheme.scheme.cell Θ) := by
  rw [hΘ]
  exact ⟨Finset.subset_univ _, hd⟩

include hM hu hQ in
/-- **Stable naturality along the realized coface**: the stable value of an old cell is
retained. -/
theorem stableValue_coface (hcof : IsCoface q₀ Q) (d : Cell q₀.scheme.scheme) :
    R.stableValue (snoc u y hy) Q (mapCell hcof d) = R.stableValue u q₀ d :=
  stableValue_mapCell hM.consistent hM.covering hu hQ (castSuccEmb_trans_snoc u y hy) hcof d

include hM hu hcap hcapl hQ in
/-- **Stable guard activation**: at any top-labelled controller `Θ` at `(univ, N)` of a realized
coface, the stable capped labelling satisfies the guard with the marker's offset `j < N`, for a
marker `a₀` (of grade at most `N`) whose stable value is `α + j`. -/
theorem stable_guard_active (hcof : IsCoface q₀ Q) {a₀ : Cell q₀.scheme.scheme} {j : ℕ}
    (hj : j < N) (hsa : R.stableValue u q₀ a₀ = ofOrd (α.1 + j))
    (hga : q₀.scheme.scheme.grade a₀ ≤ N) {Θ : Cell Q.scheme.scheme}
    (hΘ : Q.scheme.scheme.cell Θ = (Finset.univ, N)) (hΘl : Q.label Θ = ⊤) :
    Guard (D := Q.scheme.scheme.below (Q.scheme.scheme.cell Θ)) j
      ⟨mapCell hcof a₀, below_of_grade_le hΘ (by rw [grade_mapCell hcof a₀]; exact hga)⟩
      ⟨mapCell hcof cap, below_of_grade_le hΘ (by rw [grade_mapCell hcof cap, grade_cap hcap])⟩
      (fun d => min (R.stableValue (snoc u y hy) Q d.1) (R.stableValue (snoc u y hy) Q Θ)) := by
  have hsa' : R.stableValue (snoc u y hy) Q (mapCell hcof a₀) = ofOrd (α.1 + j) := by
    rw [stableValue_coface hM hu hQ hcof, hsa]
  have hcap' : Q.label (mapCell hcof cap) = ⊤ := by rw [label_mapCell hcof cap, hcapl]
  have hgc : Q.scheme.scheme.grade (mapCell hcof cap) = N := by
    rw [grade_mapCell hcof cap]; exact congrArg Prod.snd hcap
  have hgΘ : Q.scheme.scheme.grade Θ = N := congrArg Prod.snd hΘ
  have h1 : ofOrd (α.1 + j) ≤ R.stableValue (snoc u y hy) Q (mapCell hcof cap) := by
    have := stable_ge_of_top hM hQ hcap'
    rw [hgc] at this
    exact (stage_add_lt hj).le.trans this
  have h2 : ofOrd (α.1 + j) ≤ R.stableValue (snoc u y hy) Q Θ := by
    have := stable_ge_of_top hM hQ hΘl
    rw [hgΘ] at this
    exact (stage_add_lt hj).le.trans this
  refine ⟨α.1 + j, ?_, finitePart_limitPart_add_nat' limitPart_stage _⟩
  change min (min (R.stableValue (snoc u y hy) Q (mapCell hcof a₀))
    (R.stableValue (snoc u y hy) Q Θ)) (min (R.stableValue (snoc u y hy) Q (mapCell hcof cap))
    (R.stableValue (snoc u y hy) Q Θ)) = ofOrd (α.1 + j)
  rw [hsa', min_eq_left h2, min_eq_left (le_min h1 h2)]

/-! ## Readback in the ordinary labelling -/

/-- **Literal top readback**: from the cutoff lower bound at a top-labelled cap, a request with
offset `0` whose representative (the marker) is labelled `⊤` reads `⊤`. -/
theorem read_top_of_cutoffBound {D' : Type*} {grade : D' → ℕ} {Rt : FiniteReferenceData D' grade}
    {f : D' → ExtOrd} (hc : Rt.CutoffBound f) (ht : f Rt.trigger ≠ ⊥) (hcap : f Rt.cap = ⊤)
    {r : FiniteRequest D'} (hr : r ∈ Rt.requests) (h0 : r.offset = 0)
    (hmark : f (Rt.rep r.block) = ⊤) : f r.cell = ⊤ := by
  have h := hc ht r hr
  rw [hcap, hmark, h0, extVisibilityReplace_top, min_self, min_eq_left le_top] at h
  exact top_le_iff.mp h

include hM hu hcap hcapl hQ in
/-- **Same-stage readback from a safe row**: at a top-labelled controller `Θ` of a realized
coface whose row is safe for finite-value correctness and the cutoff lower bound (with the
transported marker and cap), the stable guard reflects and the ordinary labelling satisfies
both predicates uncapped. -/
theorem same_stage_readback (hcof : IsCoface q₀ Q) {a₀ : Cell q₀.scheme.scheme} {j : ℕ}
    (hj : j < N) (hsa : R.stableValue u q₀ a₀ = ofOrd (α.1 + j))
    (hga : q₀.scheme.scheme.grade a₀ ≤ N) {Θ : Cell Q.scheme.scheme}
    (hΘ : Q.scheme.scheme.cell Θ = (Finset.univ, N)) (hΘl : Q.label Θ = ⊤)
    (R' Rt : FiniteReferenceData (Q.scheme.scheme.below (Q.scheme.scheme.cell Θ))
      fun d => Q.scheme.scheme.grade d.1)
    (hsafe : Safe (D := Q.scheme.scheme.below (Q.scheme.scheme.cell Θ))
      (fun f => R'.Correct f ∧ Rt.CutoffBound f) j
      ⟨mapCell hcof a₀, below_of_grade_le hΘ (by rw [grade_mapCell hcof a₀]; exact hga)⟩
      ⟨mapCell hcof cap, below_of_grade_le hΘ (by rw [grade_mapCell hcof cap, grade_cap hcap])⟩
      (Q.scheme.rows.E Θ)) :
    R'.Correct (fun d => Q.label d.1) ∧ Rt.CutoffBound (fun d => Q.label d.1) := by
  have hΦ : ∀ f f' : Q.scheme.scheme.below (Q.scheme.scheme.cell Θ) → ExtOrd,
      TransformsTo (fun d => Q.scheme.scheme.grade d.1) f f' →
      (R'.Correct f ∧ Rt.CutoffBound f) → (R'.Correct f' ∧ Rt.CutoffBound f') :=
    fun _ _ h ⟨h1, h2⟩ => ⟨h1.transport h, h2.transport h⟩
  have h := guarded_correct_capped hΦ Q.respects (stableLiftRespects hM hQ) hj
    (show Q.scheme.scheme.grade (mapCell hcof cap) = N by
      rw [grade_mapCell hcof cap]; exact congrArg Prod.snd hcap)
    (show Q.scheme.scheme.grade (mapCell hcof a₀) ≤ N by rw [grade_mapCell hcof a₀]; exact hga)
    hsafe (stable_guard_active hM hu hcap hcapl hQ hcof hj hsa hga hΘ hΘl)
  have e : (fun d : Q.scheme.scheme.below (Q.scheme.scheme.cell Θ) =>
      min (Q.label d.1) (Q.label Θ)) = fun d => Q.label d.1 := by
    funext d
    rw [hΘl, min_eq_left le_top]
  rwa [e] at h

end VaughtConjecture.Knight

end

end _Consolidated_004
