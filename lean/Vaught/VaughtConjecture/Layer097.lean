/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer009
public import VaughtConjecture.Layer021
public import VaughtConjecture.Layer037
public import VaughtConjecture.Layer038
public import VaughtConjecture.Layer055
public import VaughtConjecture.Layer080
public import VaughtConjecture.Layer081
public import VaughtConjecture.Layer096

/-!
# `VaughtConjecture.Layer097`

DAG-level consolidated bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.RelativeTailFloor
section _Consolidated_001

/-! # The relative tail floor: keep the proper prefix, floor only the tail

The reviewer's notes6 (`simplification_and_completion.md` §5, 2026-09-19).
`tailFloor δ w x = x` if `x ≤ δ`, `max x w` otherwise.  The positive floor of
`Knight/PositiveFloor.lean` is the case `δ = ⊥`.  The note's side condition `δ ≤ w` is never
needed: the floor is monotone, bottom-reflecting and commutes with replacement without it.

* **Replacement cannot cross a visible cutoff** (`le_iff_evr_le`): for `δ` `k`-visible and
  `i ≤ k`, `x ≤ δ ↔ R_{k,i} x ≤ δ`.  Hence the floor commutes with replacement through the
  visibility grade of `δ` and `w` (`tailFloor_evr`) and is a bottom-reflecting normalized
  grade-`K` witness (`witness_tailFloor`); it transports lawfulness on unchanged long rows
  (`tailFloor_respects`).
* **The exact cap identity** (`tailFloor_min`): `min (F_{δ,w} x) γ = F_{δ∧γ, w∧γ} (min x γ)`,
  a lattice identity valid for every cap `γ`; in particular every comparison cap `γ ≤ δ` is
  untouched (`tailFloor_min_of_le`).  That the capped parameters `δ ∧ γ`, `w ∧ γ` themselves
  give a grade-`K` witness is a separate claim needing their own visibility
  (`witness_tailFloor_min`); the identity does not supply it.
* **The localized-height version** (`tailFloor_respects_whole`): on an arbitrary scheme whose
  rows above `K` need not be mute, if the *selected* section reads every owner of grade above
  `K` at most `δ`, then the floored section is lawful on the whole unchanged scheme: owners of
  grade at most `K` use the witness, higher owners see a literally unchanged capped locality
  target.  This is a condition on the section, not on the scheme's rows, and no mute-diagonal
  assumption replaces it.  The note asks for `δ` visible through the target height; formally
  `K`-visibility of both `δ` and `w` suffices, because a higher owner `o` with `p o ≤ δ` reads
  `min (F x) (p o) = min x (p o)` for every `x` by `tailFloor_min_of_le`, with no replacement
  involved.

What it does not do: restore reference equations, activate a guard, or produce a
reference-frame theorem — those are the remaining construction obligations.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

/-! ## Replacement cannot cross a visible cutoff -/

/-- For `δ` `k`-visible, a value and its replacement at grade `k` lie on the same side of `δ`. -/
theorem le_iff_evr_le {δ x : ExtOrd} {k i : ℕ} (hδ : SelfVis k δ) (hi : i ≤ k) :
    x ≤ δ ↔ extVisibilityReplace x k i ≤ δ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top]
  · by_cases hfp : k ≤ finitePart a
    · rw [extVisibilityReplace_of_le_finitePart hfp]
    · have hfp' := not_le.mp hfp
      rw [extVisibilityReplace_of_finitePart_lt hfp']
      rcases ExtOrd.cases δ with rfl | rfl | ⟨g, rfl⟩
      · simp only [le_bot_iff]
        exact ⟨fun h => absurd h (ofOrd_ne_bot _), fun h => absurd h (ofOrd_ne_bot _)⟩
      · simp only [le_top]
      · rw [selfVis_ofOrd_iff] at hδ
        rw [ofOrd_le_ofOrd, ofOrd_le_ofOrd]
        constructor
        · intro h
          have hl : limitPart a ≤ limitPart g := limitPart_mono h
          rcases hl.lt_or_eq with hlt | heq
          · exact (limitPart_add_nat_le_of_lt hlt i).trans (limitPart_le g)
          · rw [heq]
            calc limitPart g + (i : Ordinal.{0}) ≤ limitPart g + (finitePart g : Ordinal.{0}) :=
                  add_le_add_right (Nat.cast_le.mpr (hi.trans hδ)) _
              _ = g := limitPart_add_finitePart g
        · intro h
          have hl : limitPart a ≤ limitPart g := by
            have := limitPart_mono h
            rwa [limitPart_limitPart_add_nat] at this
          rcases hl.lt_or_eq with hlt | heq
          · have h1 := limitPart_add_nat_le_of_lt hlt (finitePart a)
            rw [limitPart_add_finitePart] at h1
            exact h1.trans (limitPart_le g)
          · calc a = limitPart a + (finitePart a : Ordinal.{0}) := (limitPart_add_finitePart a).symm
              _ ≤ limitPart g + (finitePart g : Ordinal.{0}) := by
                  rw [heq]; exact add_le_add_right (Nat.cast_le.mpr (hfp'.le.trans hδ)) _
              _ = g := limitPart_add_finitePart g

/-! ## The floor -/

/-- The relative tail floor: the identity up to `δ`, `max · w` above it. -/
noncomputable def tailFloor (δ w x : ExtOrd) : ExtOrd := if x ≤ δ then x else max x w

theorem tailFloor_of_le {δ w x : ExtOrd} (h : x ≤ δ) : tailFloor δ w x = x := ite_eq_left h

theorem tailFloor_of_gt {δ w x : ExtOrd} (h : δ < x) : tailFloor δ w x = max x w :=
  ite_eq_right (not_le.mpr h)

theorem tailFloor_bot (δ w : ExtOrd) : tailFloor δ w ⊥ = ⊥ := tailFloor_of_le bot_le

theorem positiveFloor_eq_tailFloor (w x : ExtOrd) : positiveFloor w x = tailFloor ⊥ w x := by
  by_cases hx : x = ⊥
  · rw [hx, positiveFloor_bot, tailFloor_bot]
  · rw [positiveFloor_of_ne hx, tailFloor_of_gt (bot_lt_iff_ne_bot.mpr hx)]

theorem self_le_tailFloor (δ w x : ExtOrd) : x ≤ tailFloor δ w x := by
  by_cases h : x ≤ δ
  · rw [tailFloor_of_le h]
  · rw [tailFloor_of_gt (not_le.mp h)]; exact le_max_left _ _

theorem tailFloor_eq_bot_iff {δ w x : ExtOrd} : tailFloor δ w x = ⊥ ↔ x = ⊥ :=
  ⟨fun h => le_bot_iff.mp ((self_le_tailFloor δ w x).trans h.le),
    fun h => by rw [h, tailFloor_bot]⟩

theorem tailFloor_mono (δ w : ExtOrd) : Monotone (tailFloor δ w) := by
  intro x y hxy
  by_cases hx : x ≤ δ
  · rw [tailFloor_of_le hx]
    exact hxy.trans (self_le_tailFloor δ w y)
  · have hy : ¬ y ≤ δ := fun h => hx (hxy.trans h)
    rw [tailFloor_of_gt (not_le.mp hx), tailFloor_of_gt (not_le.mp hy)]
    exact max_le_max hxy le_rfl

/-- **Replacement commutes with the floor** through the visibility grade of `δ` and `w`. -/
theorem tailFloor_evr {δ w : ExtOrd} {K : ℕ} (hδ : SelfVis K δ) (hw : SelfVis K w) {k i : ℕ}
    (hk : k ≤ K) (hi : i ≤ k) (x : ExtOrd) :
    tailFloor δ w (extVisibilityReplace x k i) = extVisibilityReplace (tailFloor δ w x) k i := by
  by_cases hx : x ≤ δ
  · rw [tailFloor_of_le hx, tailFloor_of_le ((le_iff_evr_le (hδ.mono hk) hi).mp hx)]
  · have hx' := not_le.mp hx
    have hx'' : ¬ extVisibilityReplace x k i ≤ δ := fun h =>
      hx ((le_iff_evr_le (hδ.mono hk) hi).mpr h)
    rw [tailFloor_of_gt hx', tailFloor_of_gt (not_le.mp hx''), (evr_monotone k i hi).map_max,
      evr_eq_self_of_selfVis (hw.mono hk) i]

/-- **The floor is a normalized grade-`K` witness.** -/
theorem witness_tailFloor {δ w : ExtOrd} {K : ℕ} (hδ : SelfVis K δ) (hw : SelfVis K w) :
    Witness (gTop K) (tailFloor δ w) where
  anti := (witness_id K).anti
  vis := (witness_id K).vis
  bot := tailFloor_bot δ w
  mono := tailFloor_mono δ w
  clause5 α k hle i hi := by
    by_cases hk : k ≤ K
    · exact tailFloor_evr hδ hw hk hi α
    · have h0 : tailFloor δ w α = ⊥ := by
        rw [gTop, ite_eq_right hk] at hle
        exact le_bot_iff.mp hle
      have hα : α = ⊥ := tailFloor_eq_bot_iff.mp h0
      rw [hα, extVisibilityReplace_bot, tailFloor_bot, extVisibilityReplace_bot]

theorem boundedMap_tailFloor {δ w : ExtOrd} {K : ℕ} (hδ : SelfVis K δ) (hw : SelfVis K w) :
    BoundedMap K (tailFloor δ w) :=
  boundedMap_of_witness (witness_tailFloor hδ hw)

/-! ## The exact cap identity -/

/-- `min (F_{δ,w} x) γ = F_{δ ∧ γ, w ∧ γ} (min x γ)`. -/
theorem tailFloor_min (δ w x γ : ExtOrd) :
    min (tailFloor δ w x) γ = tailFloor (min δ γ) (min w γ) (min x γ) := by
  by_cases hx : x ≤ δ
  · rw [tailFloor_of_le hx, tailFloor_of_le (min_le_min_right γ hx)]
  · have hx' := not_le.mp hx
    rw [tailFloor_of_gt hx']
    by_cases hγ : γ ≤ δ
    · have h1 : min x γ = γ := min_eq_right (hγ.trans hx'.le)
      have h2 : min δ γ = γ := min_eq_right hγ
      rw [h1, h2, tailFloor_of_le le_rfl]
      exact min_eq_right (hγ.trans (hx'.le.trans (le_max_left _ _)))
    · have hγ' := not_le.mp hγ
      have h2 : min δ γ = δ := min_eq_left hγ'.le
      have hlt : δ < min x γ := lt_min hx' hγ'
      rw [h2, tailFloor_of_gt hlt]
      have hm : Monotone fun y : ExtOrd => min y γ := fun _ _ h => min_le_min_right γ h
      exact hm.map_max

/-- A comparison cap at most `δ` is untouched by the floor. -/
theorem tailFloor_min_of_le {δ w x γ : ExtOrd} (h : γ ≤ δ) :
    min (tailFloor δ w x) γ = min x γ := by
  rw [tailFloor_min, min_eq_right h]
  exact tailFloor_of_le (min_le_right x γ)

/-- The capped floor is itself a grade-`K` witness **when the capped parameters are visible**;
this is the separate visibility requirement, not a consequence of `tailFloor_min`. -/
theorem witness_tailFloor_min {δ w γ : ExtOrd} {K : ℕ} (hδ : SelfVis K (min δ γ))
    (hw : SelfVis K (min w γ)) : Witness (gTop K) (tailFloor (min δ γ) (min w γ)) :=
  witness_tailFloor hδ hw

/-! ## Transport on unchanged rows -/

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}

/-- The floor transports lawfulness through grade `K` on unchanged rows (long rows included). -/
theorem tailFloor_respects {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) {K : ℕ} (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    {δ w : ExtOrd} (hδ : SelfVis K δ) (hw : SelfVis K w) :
    RespectsSemanticsBelow sem BJ (fun d => tailFloor δ w (r d)) :=
  map_respects_of_bottom_reflecting hr hK (boundedMap_tailFloor hδ hw)
    (fun _ h => tailFloor_eq_bot_iff.mp h)

/-- **The localized-height version**: on a scheme whose rows above `K` need not be mute, a
lawful section reading every owner of grade above `K` at most `δ` stays lawful after the
floor; the higher owners see a literally unchanged locality target. -/
theorem tailFloor_respects_whole {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) {K : ℕ}
    {δ w : ExtOrd} (hδ : SelfVis K δ) (hw : SelfVis K w)
    (hhigh : ∀ o, K < D.grade o → p o ≤ δ) :
    RespectsSemantics sem (fun d => tailFloor δ w (p d)) where
  orderly d := by
    change tailFloor δ w (p d) =
      extVisibilityReplace (tailFloor δ w (p d)) (D.grade d) (D.grade d)
    by_cases hg : D.grade d ≤ K
    · rw [← tailFloor_evr hδ hw hg le_rfl, ← hp.orderly d]
    · rw [tailFloor_of_le (hhigh d (not_le.mp hg))]
      exact hp.orderly d
  locality o := by
    by_cases hg : D.grade o ≤ K
    · exact (tailFloor_respects (hp.toBelow (D.cell o)) (fun d => d.2.2.trans hg) hδ hw).locality
        ⟨o, GradedLe.refl _⟩
    · have hpo : p o ≤ δ := hhigh o (not_le.mp hg)
      have e : (fun d : D.below (D.cell o) => min (tailFloor δ w (p d.1)) (tailFloor δ w (p o))) =
          fun d => min (p d.1) (p o) := by
        funext d
        rw [tailFloor_of_le hpo]
        exact tailFloor_min_of_le hpo
      rw [e]
      exact hp.locality o
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hc, hle⟩ := hp.availability Sig Xi₀ hs hg
    exact ⟨Xi, hc, tailFloor_mono δ w hle⟩

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.TopSupport
section _Consolidated_002

/-! # The finite top-support criterion

The reviewer's notes20 §2 / plan34 §2 (2026-09-19): after the proper labels of a lawful
section `P` are fixed, the remaining ambiguity about which `⊤`-labelled cells stay top has a
finite description.

For `H` a set of top cells of `P` and a proper `β` above every proper label of `P` and visible
at the maximum grade, the **uniform lowering** `lower P H β` keeps every non-top label, keeps
`⊤` on `H`, and replaces `⊤` by `β` off `H`.  It is lawful exactly when

* **top availability** (`TopAvailable`): a surviving top has a surviving top owner at every
  larger same-grade index, and
* **source separation** (`SourceSeparated`): beneath every surviving top owner `c` of grade
  `k`, the rounded source `R_k(E_c(d))` of every lowered top `d` lies strictly below the source
  `E_c(a)` of every surviving top `a` (the diagonal `a = c` included).

**Necessity** (`admissible_of_respects`) holds for an arbitrary lawful `Q` fixing the non-top
labels of `P`, with `H` the actual top set of `Q`: at a surviving top owner the normalized
witness sends surviving top sources to `⊤`, lowered sources to their non-top labels, and
rounded lowered sources to rounded non-top labels, so monotonicity forbids
`E_c(a) ≤ R_k(E_c(d))`.  **Sufficiency** (`respects_lower`) is proved per owner: a proper or
bottom owner sees a literally unchanged locality target; a lowered owner sees the old target
capped at `β`; a surviving owner gets a **retuned witness** — the old normalized witness capped
at `β` below the visible cut `t_c = max R_k(E_c(d))` over the lowered tops beneath `c`, and
unchanged above it.  The retuned map is a bounded map at grade `k` with the bottom fibre of the
old witness (`β` is positive), so the source-block interpolation criterion
(`interpolate_iff_source_blocks`) supplies a faithful witness; long rows and several owners at
one index need nothing extra, and an empty cut collapses the retuned map to the old witness.
It is *not* a scalar post-composition of the old witness, since two sources with the same image
`⊤` can be split by the cut.

The criterion uses neither bountifulness, amalgamation, nor any completion constructor.  The
receiving corollaries (conditional on finite-cut receiving) are in `TopSupportReceiving`.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.TopSupport

open Transform Value ExtOrd SharpWitnessComposition

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-! ## The top set, the uniform lowering, and the two conditions -/

/-- The top-labelled cells of a labelling (of any cell type: whole schemes or lower sets). -/
def topSet {X : Type*} (P : X → ExtOrd) : Set X := {d | P d = ⊤}

theorem mem_topSet {X : Type*} {P : X → ExtOrd} {d : X} : d ∈ topSet P ↔ P d = ⊤ := Iff.rfl

open Classical in
/-- The **uniform lowering**: non-top labels are kept, `⊤` is kept on `H` and replaced by `β`
off `H`. -/
noncomputable def lower (P : Cell D → ExtOrd) (H : Set (Cell D)) (β : ExtOrd) (d : Cell D) :
    ExtOrd :=
  if P d = ⊤ then (if d ∈ H then ⊤ else β) else P d

theorem lower_of_ne_top {P : Cell D → ExtOrd} {H : Set (Cell D)} {β : ExtOrd} {d : Cell D}
    (h : P d ≠ ⊤) : lower P H β d = P d := by
  unfold lower; rw [ite_eq_right h]

theorem lower_of_mem {P : Cell D → ExtOrd} {H : Set (Cell D)} {β : ExtOrd} {d : Cell D}
    (h : P d = ⊤) (hd : d ∈ H) : lower P H β d = ⊤ := by
  unfold lower; rw [ite_eq_left h, ite_eq_left hd]

theorem lower_of_not_mem {P : Cell D → ExtOrd} {H : Set (Cell D)} {β : ExtOrd} {d : Cell D}
    (h : P d = ⊤) (hd : d ∉ H) : lower P H β d = β := by
  unfold lower; rw [ite_eq_left h, ite_eq_right hd]

/-- The top set of the lowering is `H`, for `H` a set of top cells and `β` proper. -/
theorem topSet_lower {P : Cell D → ExtOrd} {H : Set (Cell D)} {β : ExtOrd}
    (hH : H ⊆ topSet P) (hβ : β ≠ ⊤) : topSet (lower P H β) = H := by
  ext d
  constructor
  · intro hd
    by_cases hP : P d = ⊤
    · by_contra hdH
      exact hβ ((lower_of_not_mem hP hdH).symm.trans hd)
    · exact absurd ((lower_of_ne_top hP).symm.trans hd) hP
  · intro hd
    exact lower_of_mem (hH hd) hd

/-- **Top availability**: a cell of `H` has a cell of `H` at every larger same-grade index. -/
def TopAvailable (D : CellScheme A) (H : Set (Cell D)) : Prop :=
  ∀ d ∈ H, ∀ Xi₀ : Cell D, D.scope d ⊆ D.scope Xi₀ → D.grade d = D.grade Xi₀ →
    ∃ Xi : Cell D, D.cell Xi = D.cell Xi₀ ∧ Xi ∈ H

/-- **Source separation**: beneath every surviving top owner `c` of grade `k`, the rounded
source of every lowered top lies strictly below the source of every surviving top. -/
def SourceSeparated (sem : Semantics D) (P : Cell D → ExtOrd) (H : Set (Cell D)) : Prop :=
  ∀ c ∈ H, ∀ a : D.below (D.cell c), a.1 ∈ H →
    ∀ d : D.below (D.cell c), P d.1 = ⊤ → d.1 ∉ H →
      extVisibilityReplace (sem.E c d) (D.grade c) (D.grade c) < sem.E c a

/-- An **admissible** top support: a set of top cells satisfying both conditions. -/
structure Admissible (sem : Semantics D) (P : Cell D → ExtOrd) (H : Set (Cell D)) : Prop where
  subset : H ⊆ topSet P
  available : TopAvailable D H
  separated : SourceSeparated sem P H

/-! ## Necessity, for an arbitrary lawful alternative -/

/-- A replacement of a non-top label is not top. -/
theorem evr_ne_top {x : ExtOrd} (h : x ≠ ⊤) (k i : ℕ) : extVisibilityReplace x k i ≠ ⊤ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot]; exact bot_ne_top
  · exact absurd rfl h
  · rw [extVisibilityReplace_ofOrd]; exact ofOrd_ne_top _

theorem selfVis_top_ext (k : ℕ) : SelfVis k ⊤ := extVisibilityReplace_top k k

theorem selfVis_max_of {K : ℕ} {a b : ExtOrd} (ha : SelfVis K a) (hb : SelfVis K b) :
    SelfVis K (max a b) := by
  change extVisibilityReplace (max a b) K K = max a b
  rw [extVisibilityReplace_max a b le_rfl]
  change extVisibilityReplace a K K = a at ha
  change extVisibilityReplace b K K = b at hb
  rw [ha, hb]

/-- A rounding at grade `K` is `K`-visible. -/
theorem selfVis_evr_self (K : ℕ) (t : ExtOrd) : SelfVis K (extVisibilityReplace t K K) := by
  rcases ExtOrd.cases t with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot]; exact selfVis_bot K
  · rw [extVisibilityReplace_top]; exact selfVis_top_ext K
  · rw [extVisibilityReplace_ofOrd, selfVis_ofOrd_iff, finitePart_visibilityReplace]
    split_ifs with h <;> omega

/-- A value is at most its own rounding. -/
theorem le_evr_self (x : ExtOrd) (k : ℕ) : x ≤ extVisibilityReplace x k k := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact bot_le
  · exact le_top
  · by_cases h : k ≤ finitePart a
    · rw [extVisibilityReplace_of_le_finitePart h]
    · rw [extVisibilityReplace_of_finitePart_lt (not_le.mp h), ofOrd_le_ofOrd]
      calc a = limitPart a + (finitePart a : Ordinal) := (limitPart_add_finitePart a).symm
        _ ≤ limitPart a + (k : Ordinal) := by
          gcongr; exact_mod_cast (not_le.mp h).le

variable {sem : Semantics D}

/-- The top set of a lawful labelling is top-available. -/
theorem topAvailable_of_respects {Q : Cell D → ExtOrd} (hQ : RespectsSemantics sem Q) :
    TopAvailable D (topSet Q) := by
  intro d hd Xi₀ hs hg
  obtain ⟨Xi, hc, hle⟩ := hQ.availability d Xi₀ hs hg
  refine ⟨Xi, hc, ?_⟩
  rw [mem_topSet] at hd ⊢
  rw [hd] at hle
  exact top_le_iff.mp hle

/-- **Necessity of source separation**: the top set of any lawful `Q` is source-separated
relative to any `P` (the argument reads only the tops of `Q`). -/
theorem sourceSeparated_of_respects (P : Cell D → ExtOrd) {Q : Cell D → ExtOrd}
    (hQ : RespectsSemantics sem Q) : SourceSeparated sem P (topSet Q) := by
  intro c hc a ha d hdP hdQ
  rw [mem_topSet] at hc ha hdQ
  obtain ⟨τ, hτ, -, hread⟩ := exists_bounded_exact_capped_witness
    (grade := fun d : D.below (D.cell c) => D.grade d.1) (E := sem.E c)
    (p := fun d => Q d.1) (c := ⟨c, GradedLe.refl _⟩) (fun d => d.2.2)
    (by rw [hc]; exact selfVis_top_ext _) (hQ.locality c)
  by_contra hle
  have hle' := not_lt.mp hle
  have h1 : τ (sem.E c a) = ⊤ := by rw [hread a, ha, hc]; rfl
  have h2 : τ (extVisibilityReplace (sem.E c d) (D.grade c) (D.grade c)) =
      extVisibilityReplace (τ (sem.E c d)) (D.grade c) (D.grade c) :=
    hτ.clause5 _ _ (by rw [gTop_of_le le_rfl]; exact le_top) _ le_rfl
  have h3 : τ (sem.E c d) ≠ ⊤ := by rw [hread d, hc, min_top_right]; exact hdQ
  have h4 := hτ.mono hle'
  rw [h1, h2] at h4
  exact evr_ne_top h3 _ _ (top_le_iff.mp h4)

/-- **Nonuniform necessity**: the actual top set of any lawful `Q` fixing the non-top labels of
`P` is an admissible top support of `P`. -/
theorem admissible_of_respects {P Q : Cell D → ExtOrd} (hQ : RespectsSemantics sem Q)
    (hoff : ∀ d, P d ≠ ⊤ → Q d = P d) : Admissible sem P (topSet Q) where
  subset d hd := by
    rw [mem_topSet] at hd ⊢
    by_contra h
    exact h ((hoff d h).symm.trans hd)
  available := topAvailable_of_respects hQ
  separated := sourceSeparated_of_respects P hQ

/-- Necessity for the uniform lowering. -/
theorem admissible_of_respects_lower {P : Cell D → ExtOrd} {H : Set (Cell D)} {β : ExtOrd}
    (hH : H ⊆ topSet P) (hβ : β ≠ ⊤) (h : RespectsSemantics sem (lower P H β)) :
    Admissible sem P H :=
  topSet_lower hH hβ ▸ admissible_of_respects h (fun _ hd => lower_of_ne_top hd)

/-! ## Sufficiency: the retuned witness at a surviving top owner -/

/-- The **retuned map**: the old witness capped at `β` at and below the cut `t`, unchanged
above it. -/
noncomputable def retune (σ : ExtOrd → ExtOrd) (t β x : ExtOrd) : ExtOrd :=
  if x ≤ t then min (σ x) β else σ x

theorem retune_of_le {σ : ExtOrd → ExtOrd} {t β x : ExtOrd} (h : x ≤ t) :
    retune σ t β x = min (σ x) β := ite_eq_left h

theorem retune_of_gt {σ : ExtOrd → ExtOrd} {t β x : ExtOrd} (h : ¬ x ≤ t) :
    retune σ t β x = σ x := ite_eq_right h

/-- The retuned map has the bottom fibre of the old witness. -/
theorem retune_eq_bot_iff {σ : ExtOrd → ExtOrd} {t β x : ExtOrd} (hβ : β ≠ ⊥) :
    retune σ t β x = ⊥ ↔ σ x = ⊥ := by
  by_cases h : x ≤ t
  · rw [retune_of_le h, min_eq_bot, or_iff_left hβ]
  · rw [retune_of_gt h]

/-- **The retuned map is a bounded map** at grade `K`, for a `K`-visible cut and cap. -/
theorem boundedMap_retune {K : ℕ} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop K) σ) {t β : ExtOrd}
    (ht : SelfVis K t) (hβ : SelfVis K β) : BoundedMap K (retune σ t β) where
  bot := by rw [retune_of_le bot_le, hσ.bot, min_eq_left bot_le]
  mono := by
    intro x y hxy
    by_cases hy : y ≤ t
    · rw [retune_of_le (hxy.trans hy), retune_of_le hy]
      exact min_le_min_right β (hσ.mono hxy)
    · rw [retune_of_gt hy]
      by_cases hx : x ≤ t
      · rw [retune_of_le hx]; exact (min_le_left _ _).trans (hσ.mono hxy)
      · rw [retune_of_gt hx]; exact hσ.mono hxy
  comm := by
    intro x k i hk hi
    have hcomm := hσ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi
    by_cases hx : x ≤ t
    · rw [retune_of_le hx, retune_of_le ((le_iff_evr_le (ht.mono hk) hi).mp hx), hcomm,
        evr_min_of_selfVis hβ hk hi]
    · have hx' : ¬ extVisibilityReplace x k i ≤ t := fun h =>
        hx ((le_iff_evr_le (ht.mono hk) hi).mpr h)
      rw [retune_of_gt hx, retune_of_gt hx', hcomm]

/-- The retuned map interpolates to a faithful witness on any finite source set (the bottom
fibre is unchanged, so the source-block criterion is inherited from the old witness). -/
theorem exists_witness_retune {K : ℕ} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop K) σ)
    {t β : ExtOrd} (ht : SelfVis K t) (hβ : SelfVis K β) (hβbot : β ≠ ⊥) (s : Finset ExtOrd) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop K) τ ∧ ∀ x ∈ s, τ x = retune σ t β x := by
  apply ((boundedMap_retune hσ ht hβ).interpolate_iff_source_blocks s).mpr
  intro x _ y _ hb hx
  rw [retune_eq_bot_iff hβbot] at hx ⊢
  exact witness_bot_of_same_block hσ hb hx

/-- The rounded sources of the lowered tops beneath an owner are self-visible at its grade. -/
theorem selfVis_sup_evr {X : Type*} (s : Finset X) (f : X → ExtOrd) (k : ℕ) :
    SelfVis k (s.sup fun x => extVisibilityReplace (f x) k k) := by
  exact Finset.sup_induction (selfVis_bot k) (fun a ha b hb => selfVis_max_of ha hb)
    fun x _ => selfVis_evr_self k (f x)

/-! ## Sufficiency -/

/-- **Sufficiency**: an admissible top support gives a lawful uniform lowering. -/
theorem respects_lower {P : Cell D → ExtOrd} (hP : RespectsSemantics sem P) {K : ℕ}
    (hK : ∀ d, D.grade d ≤ K) {β : ExtOrd} (hβ : SelfVis K β) (hβbot : β ≠ ⊥)
    (hβgt : ∀ d, P d ≠ ⊤ → P d < β) {H : Set (Cell D)} (hH : Admissible sem P H) :
    RespectsSemantics sem (lower P H β) where
  orderly d := by
    by_cases hd : P d = ⊤
    · by_cases hdH : d ∈ H
      · rw [lower_of_mem hd hdH]; exact (selfVis_top_ext _).symm
      · rw [lower_of_not_mem hd hdH]; exact (hβ.mono (hK d)).symm
    · rw [lower_of_ne_top hd]; exact hP.orderly d
  availability Sig Xi₀ hs hg := by
    by_cases hS : P Sig = ⊤
    · by_cases hSH : Sig ∈ H
      · obtain ⟨Xi, hc, hXi⟩ := hH.available Sig hSH Xi₀ hs hg
        refine ⟨Xi, hc, ?_⟩
        rw [lower_of_mem (hH.subset hXi) hXi]; exact le_top
      · obtain ⟨Xi, hc, hle⟩ := hP.availability Sig Xi₀ hs hg
        refine ⟨Xi, hc, ?_⟩
        rw [hS] at hle
        have hXi : P Xi = ⊤ := top_le_iff.mp hle
        rw [lower_of_not_mem hS hSH]
        by_cases hXiH : Xi ∈ H
        · rw [lower_of_mem hXi hXiH]; exact le_top
        · rw [lower_of_not_mem hXi hXiH]
    · obtain ⟨Xi, hc, hle⟩ := hP.availability Sig Xi₀ hs hg
      refine ⟨Xi, hc, ?_⟩
      rw [lower_of_ne_top hS]
      by_cases hXi : P Xi = ⊤
      · by_cases hXiH : Xi ∈ H
        · rw [lower_of_mem hXi hXiH]; exact le_top
        · rw [lower_of_not_mem hXi hXiH]; exact (hβgt Sig hS).le
      · rw [lower_of_ne_top hXi]; exact hle
  locality c := by
    by_cases hc : P c = ⊤
    · by_cases hcH : c ∈ H
      · -- a surviving top owner: the retuned witness
        classical
        let _ := Fintype.ofFinite (D.below (D.cell c))
        obtain ⟨σ, hσ, -, hread⟩ := exists_bounded_exact_capped_witness
          (grade := fun d : D.below (D.cell c) => D.grade d.1) (E := sem.E c)
          (p := fun d => P d.1) (c := ⟨c, GradedLe.refl _⟩) (fun d => d.2.2)
          (by rw [hc]; exact selfVis_top_ext _) (hP.locality c)
        have hread' : ∀ d : D.below (D.cell c), σ (sem.E c d) = P d.1 := fun d => by
          rw [hread d]; change min (P d.1) (P c) = P d.1; rw [hc, min_top_right]
        -- the cut
        let L : Finset (D.below (D.cell c)) := Finset.univ.filter fun d => P d.1 = ⊤ ∧ d.1 ∉ H
        let R : D.below (D.cell c) → ExtOrd := fun d =>
          extVisibilityReplace (sem.E c d) (D.grade c) (D.grade c)
        let t : ExtOrd := L.sup R
        have ht : SelfVis (D.grade c) t := selfVis_sup_evr L (sem.E c) (D.grade c)
        have hcut : ∀ d : D.below (D.cell c), P d.1 = ⊤ → d.1 ∉ H → sem.E c d ≤ t := by
          intro d hd hdH
          exact (le_evr_self _ (D.grade c)).trans
            (Finset.le_sup (f := R) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd, hdH⟩))
        have hsep : ∀ a : D.below (D.cell c), a.1 ∈ H → ¬ sem.E c a ≤ t := by
          intro a haH hle
          by_cases hL : L.Nonempty
          · obtain ⟨d, hdL, hdt⟩ := Finset.exists_mem_eq_sup L hL R
            obtain ⟨-, hd, hdH⟩ := Finset.mem_filter.mp hdL
            have hlt := hH.separated c hcH a haH d hd hdH
            have hle' : sem.E c a ≤ R d := by rw [← hdt]; exact hle
            exact absurd (hle'.trans_lt hlt) (lt_irrefl _)
          · rw [Finset.not_nonempty_iff_eq_empty] at hL
            have ht0 : t = ⊥ := by simp only [t, hL, Finset.sup_empty]
            rw [ht0, le_bot_iff] at hle
            have h1 := hread' a
            rw [hle, hσ.bot, hH.subset haH] at h1
            exact bot_ne_top h1
        obtain ⟨τ, hτ, hτread⟩ := exists_witness_retune hσ ht (hβ.mono (hK c)) hβbot
          (Finset.univ.image (sem.E c))
        apply hτ.transformsTo
        intro d
        have hg : gTop (D.grade (⟨c, GradedLe.refl _⟩ : D.below (D.cell c)).1) (D.grade d.1) = ⊤ :=
          gTop_of_le d.2.2
        rw [hg, min_top_right, hτread _ (Finset.mem_image_of_mem _ (Finset.mem_univ d)),
          lower_of_mem hc hcH, min_top_right]
        by_cases hd : P d.1 = ⊤
        · by_cases hdH : d.1 ∈ H
          · rw [lower_of_mem hd hdH, retune_of_gt (hsep d hdH), hread', hd]
          · rw [lower_of_not_mem hd hdH, retune_of_le (hcut d hd hdH), hread', hd, min_top_left]
        · rw [lower_of_ne_top hd]
          by_cases hdt : sem.E c d ≤ t
          · rw [retune_of_le hdt, hread', min_eq_left (hβgt _ hd).le]
          · rw [retune_of_gt hdt, hread']
      · -- a lowered top owner: the old target capped at `β`
        have key := TransformsTo.capped (K := D.grade c) (fun d => d.2.2) (hβ.mono (hK c))
          (hP.locality c)
        have e : (fun d : D.below (D.cell c) => min (lower P H β d.1) (lower P H β c)) =
            fun d => min (min (P d.1) (P c)) β := by
          funext d
          rw [lower_of_not_mem hc hcH, hc, min_top_right]
          by_cases hd : P d.1 = ⊤
          · rw [hd, min_top_left]
            by_cases hdH : d.1 ∈ H
            · rw [lower_of_mem hd hdH, min_top_left]
            · rw [lower_of_not_mem hd hdH, min_self]
          · rw [lower_of_ne_top hd]
        rw [e]; exact key
    · -- a proper or bottom owner: a literally unchanged target
      have e : (fun d : D.below (D.cell c) => min (lower P H β d.1) (lower P H β c)) =
          fun d => min (P d.1) (P c) := by
        funext d
        rw [lower_of_ne_top hc]
        by_cases hd : P d.1 = ⊤
        · rw [hd, min_top_left]
          by_cases hdH : d.1 ∈ H
          · rw [lower_of_mem hd hdH, min_top_left]
          · rw [lower_of_not_mem hd hdH, min_eq_right (hβgt c hc).le]
        · rw [lower_of_ne_top hd]
      rw [e]; exact hP.locality c

/-- **The finite top-support criterion**: the uniform lowering is lawful iff the support is
admissible.  The answer does not depend on `β` beyond its visibility and lower bound. -/
theorem respects_lower_iff {P : Cell D → ExtOrd} (hP : RespectsSemantics sem P) {K : ℕ}
    (hK : ∀ d, D.grade d ≤ K) {β : ExtOrd} (hβ : SelfVis K β) (hβbot : β ≠ ⊥) (hβtop : β ≠ ⊤)
    (hβgt : ∀ d, P d ≠ ⊤ → P d < β) {H : Set (Cell D)} (hH : H ⊆ topSet P) :
    RespectsSemantics sem (lower P H β) ↔ TopAvailable D H ∧ SourceSeparated sem P H :=
  ⟨fun h => ⟨(admissible_of_respects_lower hH hβtop h).available,
      (admissible_of_respects_lower hH hβtop h).separated⟩,
    fun h => respects_lower hP hK hβ hβbot hβgt ⟨hH, h.1, h.2⟩⟩

/-! ## Exact readback from a unique or minimal admissible support -/

/-- **Unique admissible support ⇒ exact readback**: if the only admissible support containing
the retained tops `TB` is the whole top set, then a lawful `Q` fixing the non-top labels and
keeping `TB` top is `P`. -/
theorem eq_of_unique_admissible {P Q : Cell D → ExtOrd} (hQ : RespectsSemantics sem Q)
    {TB : Set (Cell D)} (huniq : ∀ H, TB ⊆ H → Admissible sem P H → H = topSet P)
    (hoff : ∀ d, P d ≠ ⊤ → Q d = P d) (hTB : ∀ d ∈ TB, Q d = ⊤) : Q = P := by
  have hH : topSet Q = topSet P :=
    huniq _ (fun d hd => hTB d hd) (admissible_of_respects hQ hoff)
  funext d
  by_cases hd : P d = ⊤
  · rw [hd]; exact (mem_topSet.mp (hH ▸ (mem_topSet.mpr hd)))
  · exact hoff d hd

/-- **Minimal admissible support ⇒ exact occurrence of its lowering**: for `H` inclusion-minimal
among admissible supports containing `TB`, a lawful `Q` fixing the non-top labels of
`lower P H β` and keeping `TB` top is `lower P H β`. -/
theorem eq_lower_of_minimal {P Q : Cell D → ExtOrd} (hQ : RespectsSemantics sem Q)
    {TB H : Set (Cell D)} {β : ExtOrd} (hβtop : β ≠ ⊤)
    (hmin : ∀ H', TB ⊆ H' → Admissible sem P H' → H' ⊆ H → H' = H)
    (hoff : ∀ d, lower P H β d ≠ ⊤ → Q d = lower P H β d) (hTB : ∀ d ∈ TB, Q d = ⊤) :
    Q = lower P H β := by
  have hoffP : ∀ d, P d ≠ ⊤ → Q d = P d := fun d hd => by
    rw [hoff d (by rw [lower_of_ne_top hd]; exact hd), lower_of_ne_top hd]
  have hsub : topSet Q ⊆ H := fun d hd => by
    rw [mem_topSet] at hd
    by_contra hdH
    by_cases hP : P d = ⊤
    · have h1 := hoff d (by rw [lower_of_not_mem hP hdH]; exact hβtop)
      rw [lower_of_not_mem hP hdH, hd] at h1
      exact hβtop h1.symm
    · exact hP ((hoffP d hP).symm.trans hd)
  have hH : topSet Q = H := hmin _ (fun d hd => hTB d hd) (admissible_of_respects hQ hoffP) hsub
  funext d
  by_cases hd : lower P H β d = ⊤
  · rw [hd]
    have hdH : d ∈ H := by
      by_contra hdH
      by_cases hP : P d = ⊤
      · exact hβtop ((lower_of_not_mem hP hdH).symm.trans hd)
      · exact hP ((lower_of_ne_top hP).symm.trans hd)
    exact mem_topSet.mp (hH ▸ hdH)
  · exact hoff d hd

end VaughtConjecture.Knight.TopSupport

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CappedDonorSelector
section _Consolidated_003

/-! # The coherent capped-donor selector (notes32 §§1–3, audit5 §§1–2)

The reviewer's notes32 (`/home/freer/work/vc-notes/audit-notes1/`
`notes32_coherent_capped_receiving.md`, audit5): a **whole lawful capped section of the donor**,
determined by one actual private row.

**Reference data** (`Ref`): a request scheme `P` (arity `nP + 1 < N`) with a lawful donor
labelling `p`, every proper donor label of the form `μ i + k` with `k < N` over the finite list
`μ` of distinct non-successor blocks (`p_code`; the block list may be empty); a private scheme
`C` of arity `J ≥ N` — cells above grade `N` are retained — containing an **acquisition face**
`C₀` of arity `N` on which the grade-`N` cap `cap` is full-scope (its index is `(C₀, N)`; its
row, the cap's lower domain, is not enlarged by the larger context), with one representative
`ref i` per block inside `C₀`; the actual private labelling `vact`, lawful,
positive at the cap, reading `μ i + off i` at the representatives and satisfying the
**endpoint margin** `μ i + N < vact cap` for every block (the strengthened bound (1)); and the
common face, a lower set `(A, KA)` of `P` identified with a lower set `(A', KA)` of `C` inside
`C₀` (literally common: the identification transports restricted lawfulness, `face_respects`; see
`Knight/CappedDonorFace.lean` for its derivation from literal face restrictions), on which the
actual tuple has the donor's type (`face_actual`).

Everything the selector reads lives on the **cap's lower domain** `Low = C.below (C₀, N)`,
the cells of `C₀` of grade at most `N`: the cap itself, the representatives and the face.
Sections are therefore labellings of `Low`, lawful for the restricted semantics at the cap; a
section on a larger cutoff restricts to one (`Knight/CappedDonorReceiving.lean`).

**The selector.**  For any labelling `v` of `Low`,

    cut v   = min (v cap) (max_i R_{N,N} (v (ref i)))                      (5)
    sel v d = ⊥ / min (R_{N,k} (v (ref i))) (cut v) / cut v                (6)

according as `p d` is bottom / proper `μ i + k` / top.  Both commute with every `N`-visible cap
(`cut_min`, `sel_min`) and with clipping the cap coordinate (`cut_clip`, `sel_clip`).

**The capped-donor lemma** (`Active.sel_respects`, `Active.sel_face`): for every *active* lawful
`v` (positive cap and references, bottom at the donor-bottom face cells), `sel v` is lawful on
the unchanged `P` and `sel v = v ∧ cut v` on the common face.  The proof is the notes32 one,
from the actual reference row and donor lawfulness, not from an assumed lawful image:

* the actual row `E = C.rows.E cap` and its exact normalized witness read each representative's
  source as `ω·b i + off i` (`srcE_ref`), in the block order of `μ` (`srcBlock_strict`); at a
  proper face cell the source is the replacement of the representative's source
  (`srcE_face_proper`, invisible-image rigidity), at a donor-top face cell it exceeds every
  `N`-endpoint (`srcE_face_top`, from the margin);
* the coded labelling `e = interpolate ∘ p` (`FiniteOrbitEmbedding`) is lawful on `P` and reads
  `ω·(b+1) + k` at proper cells and the common endpoint `L` at donor-top cells;
* for arbitrary lawful `v`, the witness of `v` at `cap` precomposed with source unpadding is a
  bounded map through `N` whose image of `e` is exactly `sel v` (`sel_eq_read`); the source-block
  criterion (`map_respects_iff_rowBlockBottom` with the same-pattern lemma) gives lawfulness.

**The empty block list** is handled explicitly (`sel_of_isEmpty`): with no proper donor label
the selector is identically bottom, which is lawful (`RespectsSemantics.bot`), and no
representative is required.

At the actual context `sel vact = p ∧ cut vact` with `cut vact = max_i (μ i + N)`
(`cut_actual`, `sel_actual`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd SharpWitnessComposition AmalgamationPlan

theorem Witness.comm_gTop {N : ℕ} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop N) τ) (x : ExtOrd)
    {i : ℕ} (hi : i ≤ N) :
    τ (extVisibilityReplace x N i) = extVisibilityReplace (τ x) N i :=
  hτ.clause5 x N (by rw [gTop_of_le le_rfl]; exact le_top) i hi

namespace CappedDonor

/-- **The reference data** of notes32 §1: request scheme, donor, private scheme with cap and
representatives, the actual private labelling with the endpoint margin, and the common face. -/
structure Ref (I : Type*) [Fintype I] (nP N J : ℕ) (P : SemScheme (nP + 1)) (C : SemScheme J)
    where
  /-- The request arity is below the threshold. -/
  arity_lt : nP + 1 < N
  /-- The private context has arity at least the threshold. -/
  N_le : N ≤ J
  /-- The requested blocks. -/
  μ : I → Ordinal.{0}
  μ_limit : ∀ i, limitPart (μ i) = μ i
  μ_inj : Function.Injective μ
  /-- One representative per block. -/
  ref : I → Cell C.scheme
  /-- The representative offsets. -/
  off : I → ℕ
  off_lt : ∀ i, off i < N
  /-- The acquisition face inside the private context. -/
  C₀ : Finset (Fin J)
  /-- The private cap: a cell of grade `N`, full-scope on the acquisition face. -/
  cap : Cell C.scheme
  cap_cell : C.scheme.cell cap = (C₀, N)
  /-- The representatives lie inside the acquisition face. -/
  ref_scope : ∀ i, C.scheme.scope (ref i) ⊆ C₀
  /-- The actual private labelling. -/
  vact : Cell C.scheme → ExtOrd
  vact_respects : RespectsSemantics C.rows vact
  vact_ref : ∀ i, vact (ref i) = ofOrd (μ i + off i)
  /-- The actual cap is positive. -/
  cap_pos : ⊥ < vact cap
  /-- The endpoint margin (1). -/
  margin : ∀ i, ofOrd (μ i + N) < vact cap
  /-- The donor labelling. -/
  p : Cell P.scheme → ExtOrd
  p_respects : RespectsSemantics P.rows p
  /-- Every proper donor label is a requested block plus an offset below the threshold. -/
  p_code : ∀ d, p d ≠ ⊥ → p d ≠ ⊤ → ∃ (i : I) (k : ℕ), k < N ∧ p d = ofOrd (μ i + k)
  /-- The common face (the literal root) as a lower set of each scheme: visible faces `A`, `A'`
  and the root grade `KA` (at most the size of either face; `KA = 0` is the empty root). -/
  A : Finset (Fin (nP + 1))
  A' : Finset (Fin J)
  KA : ℕ
  A_mem : A ∈ P.scheme.plan
  A'_mem : A' ∈ C.scheme.plan
  KA_le_card : KA ≤ A.card
  KA_le_card' : KA ≤ A'.card
  /-- The private copy of the face lies inside the acquisition face. -/
  A'_sub : A' ⊆ C₀
  /-- The identification of the two copies of the face. -/
  face : P.scheme.below (A, KA) ≃ C.scheme.below (A', KA)
  /-- The identification preserves grades (so the portion of the face present at any cutoff is
  the same on both sides). -/
  face_grade : ∀ a, C.scheme.grade (face a).1 = P.scheme.grade a.1
  /-- The actual tuple has the donor's type on the face. -/
  face_actual : ∀ a, vact (face a).1 = p a.1
  /-- The face is literally common **at every grade**: the identification transports restricted
  lawfulness on every graded lower set `(A, k)`, `k ≤ KA`. -/
  face_respects : ∀ (k : ℕ) (hk : k ≤ KA) (r : C.scheme.below (A', k) → ExtOrd),
    RespectsSemanticsBelow C.rows (A', k) r ↔
      RespectsSemanticsBelow P.rows (A, k) (fun a => r
        ⟨(face ⟨a.1, a.2.trans ⟨Finset.Subset.refl _, hk⟩⟩).1,
          ⟨(face ⟨a.1, a.2.trans ⟨Finset.Subset.refl _, hk⟩⟩).2.1,
            (face_grade ⟨a.1, a.2.trans ⟨Finset.Subset.refl _, hk⟩⟩).trans_le a.2.2⟩⟩)

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  (R : Ref I nP N J P C)

/-! ## Basic geometry -/

theorem grade_cap : C.scheme.grade R.cap = N := congrArg Prod.snd R.cap_cell

theorem gradeP_le (d : Cell P.scheme) : P.scheme.grade d ≤ nP + 1 :=
  (P.scheme.grade_le_card_scope d).trans (by simpa using Finset.card_le_univ (P.scheme.scope d))

include R in
theorem gradeP_lt_N (d : Cell P.scheme) : P.scheme.grade d < N :=
  (gradeP_le d).trans_lt R.arity_lt

theorem KA_le : R.KA ≤ nP + 1 :=
  R.KA_le_card.trans (by simpa using Finset.card_le_univ R.A)

theorem KA_lt_N : R.KA < N := R.KA_le.trans_lt R.arity_lt

/-- The graded lower sets of the face are in the graded plans (positive grades only). -/
theorem face_mem {k : ℕ} (hk : 0 < k) (hkA : k ≤ R.KA) :
    (R.A, k) ∈ Plan.gradedPlan P.scheme.plan :=
  Plan.mem_gradedPlan.mpr ⟨R.A_mem, hk, hkA.trans R.KA_le_card⟩

theorem face_mem' {k : ℕ} (hk : 0 < k) (hkA : k ≤ R.KA) :
    (R.A', k) ∈ Plan.gradedPlan C.scheme.plan :=
  Plan.mem_gradedPlan.mpr ⟨R.A'_mem, hk, hkA.trans R.KA_le_card'⟩

theorem face_symm_grade (b : C.scheme.below (R.A', R.KA)) :
    P.scheme.grade (R.face.symm b).1 = C.scheme.grade b.1 := by
  have h := R.face_grade (R.face.symm b)
  rw [Equiv.apply_symm_apply] at h
  exact h.symm

/-- A face cell of grade at most `k ≤ KA` as a cell of the lower set `(A, k)`. -/
def faceLift {k : ℕ} (hk : k ≤ R.KA) (a : P.scheme.below (R.A, k)) : P.scheme.below (R.A, R.KA) :=
  ⟨a.1, a.2.trans ⟨Finset.Subset.refl _, hk⟩⟩

def faceLift' {k : ℕ} (hk : k ≤ R.KA) (b : C.scheme.below (R.A', k)) :
    C.scheme.below (R.A', R.KA) :=
  ⟨b.1, b.2.trans ⟨Finset.Subset.refl _, hk⟩⟩

/-- **The identification at grade `k ≤ KA`**: the restriction of `face` to the lower sets
`(A, k)`, `(A', k)` — a bijection because the identification preserves grades. -/
def faceAt {k : ℕ} (hk : k ≤ R.KA) : P.scheme.below (R.A, k) ≃ C.scheme.below (R.A', k) where
  toFun a := ⟨(R.face (R.faceLift hk a)).1, ⟨(R.face (R.faceLift hk a)).2.1,
    (R.face_grade (R.faceLift hk a)).trans_le a.2.2⟩⟩
  invFun b := ⟨(R.face.symm (R.faceLift' hk b)).1, ⟨(R.face.symm (R.faceLift' hk b)).2.1,
    (R.face_symm_grade (R.faceLift' hk b)).trans_le b.2.2⟩⟩
  left_inv a := by
    apply Subtype.ext
    change (R.face.symm ⟨(R.face (R.faceLift hk a)).1, _⟩).1 = a.1
    have h : (⟨(R.face (R.faceLift hk a)).1, _⟩ : C.scheme.below (R.A', R.KA)) =
        R.face (R.faceLift hk a) := rfl
    rw [h, Equiv.symm_apply_apply]
    rfl
  right_inv b := by
    apply Subtype.ext
    change (R.face ⟨(R.face.symm (R.faceLift' hk b)).1, _⟩).1 = b.1
    have h : (⟨(R.face.symm (R.faceLift' hk b)).1, _⟩ : P.scheme.below (R.A, R.KA)) =
        R.face.symm (R.faceLift' hk b) := rfl
    rw [h, Equiv.apply_symm_apply]
    rfl

theorem faceAt_val {k : ℕ} (hk : k ≤ R.KA) (a : P.scheme.below (R.A, k)) :
    (R.faceAt hk a).1 = (R.face (R.faceLift hk a)).1 := rfl

theorem faceAt_symm_val {k : ℕ} (hk : k ≤ R.KA) (b : C.scheme.below (R.A', k)) :
    ((R.faceAt hk).symm b).1 = (R.face.symm (R.faceLift' hk b)).1 := rfl

/-- The face is literally common at every grade, through `faceAt`. -/
theorem faceAt_respects {k : ℕ} (hk : k ≤ R.KA) (r : C.scheme.below (R.A', k) → ExtOrd) :
    RespectsSemanticsBelow C.rows (R.A', k) r ↔
      RespectsSemanticsBelow P.rows (R.A, k) (fun a => r (R.faceAt hk a)) :=
  R.face_respects k hk r

theorem finitePart_μ_add (i : I) (k : ℕ) : finitePart (R.μ i + k) = k := by
  have := finitePart_limitPart_add_nat (R.μ i) k
  rwa [R.μ_limit i] at this

/-- The representatives have grade below `N`: their actual labels are `N`-invisible. -/
theorem ref_grade_lt (i : I) : C.scheme.grade (R.ref i) < N := by
  have h : SelfVis (C.scheme.grade (R.ref i)) (R.vact (R.ref i)) :=
    (R.vact_respects.orderly (R.ref i)).symm
  rw [R.vact_ref i, selfVis_ofOrd_iff, R.finitePart_μ_add] at h
  exact h.trans_lt (R.off_lt i)

/-- The lower domain of the cap: the cells of the acquisition face of grade at most `N`. -/
abbrev Low : Type := C.scheme.below (C.scheme.cell R.cap)

/-- A cell of the acquisition face of grade at most `N` as a cell of the cap's lower domain. -/
def lowOf (d : Cell C.scheme) (hs : C.scheme.scope d ⊆ R.C₀) (h : C.scheme.grade d ≤ N) :
    R.Low :=
  ⟨d, by rw [R.cap_cell]; exact ⟨hs, h⟩⟩

/-- The cap in its own lower domain. -/
def capL : R.Low := ⟨R.cap, GradedLe.refl _⟩

/-- A representative in the cap's lower domain. -/
def lowRef (i : I) : R.Low := R.lowOf (R.ref i) (R.ref_scope i) (R.ref_grade_lt i).le

/-- A face cell in the cap's lower domain. -/
def lowFace (a : P.scheme.below (R.A, R.KA)) : R.Low :=
  R.lowOf (R.face a).1 ((R.face a).2.1.trans R.A'_sub) ((R.face a).2.2.trans R.KA_lt_N.le)

/-- The actual reference row. -/
noncomputable abbrev srcE : R.Low → ExtOrd := C.rows.E R.cap

theorem srcE_coded (d : R.Low) : IsCodedLabel N (R.srcE d) := by
  have := C.rows_coded R.cap d
  rwa [R.grade_cap] at this

/-- The actual private labelling on the cap's lower domain. -/
abbrev vactL : R.Low → ExtOrd := fun d => R.vact d.1

theorem vactL_respects : RespectsSemanticsBelow C.rows (C.scheme.cell R.cap) R.vactL :=
  R.vact_respects.toBelow _

/-! ## The block and offset of a proper donor label -/

/-- The block of a proper donor label. -/
noncomputable def blk (d : Cell P.scheme) (h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤) : I :=
  (R.p_code d h.1 h.2).choose

/-- The offset of a proper donor label. -/
noncomputable def poff (d : Cell P.scheme) (h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤) : ℕ :=
  (R.p_code d h.1 h.2).choose_spec.choose

theorem poff_lt (d : Cell P.scheme) (h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤) : R.poff d h < N :=
  (R.p_code d h.1 h.2).choose_spec.choose_spec.1

theorem p_eq (d : Cell P.scheme) (h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤) :
    R.p d = ofOrd (R.μ (R.blk d h) + R.poff d h) :=
  (R.p_code d h.1 h.2).choose_spec.choose_spec.2

/-! ## The selector -/

/-- The readout cap `β(v)` (5). -/
noncomputable def cut (v : R.Low → ExtOrd) : ExtOrd :=
  min (v R.capL) (Finset.univ.sup fun i => extVisibilityReplace (v (R.lowRef i)) N N)

open Classical in
/-- The capped donor section `G(v)` (6). -/
noncomputable def sel (v : R.Low → ExtOrd) (d : Cell P.scheme) : ExtOrd :=
  if h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤ then
    min (extVisibilityReplace (v (R.lowRef (R.blk d h))) N (R.poff d h)) (R.cut v)
  else if R.p d = ⊥ then ⊥ else R.cut v

theorem cut_le_cap (v : R.Low → ExtOrd) : R.cut v ≤ v R.capL := min_le_left _ _

theorem sel_of_bot {v : R.Low → ExtOrd} {d : Cell P.scheme} (h : R.p d = ⊥) :
    R.sel v d = ⊥ := by
  unfold sel; rw [dite_eq_right (fun h' => h'.1 h), ite_eq_left h]

theorem sel_of_top {v : R.Low → ExtOrd} {d : Cell P.scheme} (h : R.p d = ⊤) :
    R.sel v d = R.cut v := by
  unfold sel
  rw [dite_eq_right (fun h' => h'.2 h), ite_eq_right (by rw [h]; exact top_ne_bot)]

theorem sel_of_proper {v : R.Low → ExtOrd} {d : Cell P.scheme} (h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤) :
    R.sel v d =
      min (extVisibilityReplace (v (R.lowRef (R.blk d h))) N (R.poff d h)) (R.cut v) := by
  unfold sel; rw [dite_eq_left h]

theorem sel_le_cut (v : R.Low → ExtOrd) (d : Cell P.scheme) : R.sel v d ≤ R.cut v := by
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · rw [R.sel_of_proper h]; exact min_le_right _ _
  by_cases hb : R.p d = ⊥
  · rw [R.sel_of_bot hb]; exact bot_le
  · rw [R.sel_of_top (not_not.mp fun ht => h ⟨hb, ht⟩)]

/-- With no requested block the selector is identically bottom. -/
theorem sel_of_isEmpty [IsEmpty I] (v : R.Low → ExtOrd) (d : Cell P.scheme) : R.sel v d = ⊥ := by
  have hcut : R.cut v = ⊥ := by
    unfold cut
    rw [Finset.univ_eq_empty, Finset.sup_empty, min_bot_right]
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · exact (IsEmpty.false (R.blk d h)).elim
  by_cases hb : R.p d = ⊥
  · exact R.sel_of_bot hb
  · rw [R.sel_of_top (not_not.mp fun ht => h ⟨hb, ht⟩), hcut]

/-- The cut is `N`-visible. -/
theorem selfVis_cut {v : R.Low → ExtOrd} (hv : SelfVis N (v R.capL)) : SelfVis N (R.cut v) := by
  classical
  refine selfVis_min hv ?_
  induction (Finset.univ : Finset I) using Finset.induction_on with
  | empty => exact selfVis_bot N
  | insert i s _ ih =>
    rw [Finset.sup_insert]
    exact TopSupport.selfVis_max_of (TopSupport.selfVis_evr_self N _) ih

/-! ### Cap naturality (8) -/

theorem sup_min_eq {γ : ExtOrd} (f : I → ExtOrd) :
    (Finset.univ.sup fun i => min (f i) γ) = min (Finset.univ.sup f) γ := by
  rw [min_comm, Finset.sup_inf_distrib_left]
  simp only [min_comm γ]

theorem cut_min {γ : ExtOrd} (hγ : SelfVis N γ) (v : R.Low → ExtOrd) :
    R.cut (fun d => min (v d) γ) = min (R.cut v) γ := by
  unfold cut
  simp only [evr_min_of_selfVis hγ le_rfl le_rfl]
  rw [sup_min_eq, min_min_min_comm, min_self]

theorem sel_min {γ : ExtOrd} (hγ : SelfVis N γ) (v : R.Low → ExtOrd) (d : Cell P.scheme) :
    R.sel (fun d => min (v d) γ) d = min (R.sel v d) γ := by
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · rw [R.sel_of_proper h, R.sel_of_proper h, R.cut_min hγ,
      evr_min_of_selfVis hγ le_rfl (R.poff_lt d h).le, min_min_min_comm, min_self]
  by_cases hb : R.p d = ⊥
  · rw [R.sel_of_bot hb, R.sel_of_bot hb, min_bot_left]
  · have ht := not_not.mp fun ht => h ⟨hb, ht⟩
    rw [R.sel_of_top ht, R.sel_of_top ht, R.cut_min hγ]

/-! ### Clipping the cap coordinate -/

theorem cut_clip {v v₁ : R.Low → ExtOrd} {γ : ExtOrd} (hcap : v₁ R.capL = min (v R.capL) γ)
    (href : ∀ i, v₁ (R.lowRef i) = v (R.lowRef i)) : R.cut v₁ = min (R.cut v) γ := by
  unfold cut
  simp only [href, hcap]
  rw [min_right_comm]

theorem sel_clip {v v₁ : R.Low → ExtOrd} {γ : ExtOrd} (hcap : v₁ R.capL = min (v R.capL) γ)
    (href : ∀ i, v₁ (R.lowRef i) = v (R.lowRef i)) (d : Cell P.scheme) :
    R.sel v₁ d = min (R.sel v d) γ := by
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · rw [R.sel_of_proper h, R.sel_of_proper h, R.cut_clip hcap href, href, min_assoc]
  by_cases hb : R.p d = ⊥
  · rw [R.sel_of_bot hb, R.sel_of_bot hb, min_bot_left]
  · have ht := not_not.mp fun ht => h ⟨hb, ht⟩
    rw [R.sel_of_top ht, R.sel_of_top ht, R.cut_clip hcap href]

/-! ## Exact witnesses at the cap -/

/-- One exact bounded witness for any labelling of the cap's lower domain lawful there. -/
theorem exists_witness {v : R.Low → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (C.scheme.cell R.cap) v) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop N) τ ∧ (∀ x, τ x ≤ v R.capL) ∧
      ∀ d : R.Low, τ (R.srcE d) = min (v d) (v R.capL) := by
  have h := exists_bounded_exact_capped_witness (grade := fun d : R.Low => C.scheme.grade d.1)
    (c := R.capL) (p := v) (fun d => d.2.2) (hv.orderly R.capL).symm (hv.locality R.capL)
  have hg : C.scheme.grade R.capL.1 = N := R.grade_cap
  rwa [hg] at h

/-- Two ordinal sources with the same `N`-invisible image under a witness through `N` coincide
(ported from the reviewer's private `sources_equal_at_invisible_output`, `ReferenceOrbitIncoming`,
with attribution). -/
theorem sources_eq_of_invisible_image {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop N) τ)
    {a b t : Ordinal.{0}} (ha : τ (ofOrd a) = ofOrd t) (hb : τ (ofOrd b) = ofOrd t)
    (ht : finitePart t < N) : a = b := by
  have hcomm : ∀ x i, i ≤ N →
      τ (extVisibilityReplace x N i) = extVisibilityReplace (τ x) N i :=
    fun x i hi => hτ.comm_gTop x hi
  have hnv : ¬ SelfVis N (ofOrd t) := by
    rw [selfVis_ofOrd_iff]; exact not_le_of_gt ht
  have hblock : limitPart a = limitPart b := by
    rcases lt_trichotomy (limitPart a) (limitPart b) with h | h | h
    · have hv := selfVis_of_equal_images_separated_blocks hτ.mono
        (fun x => hcomm x N le_rfl) h (ha.trans hb.symm)
      exact False.elim (hnv (ha ▸ hv))
    · exact h
    · have hv := selfVis_of_equal_images_separated_blocks hτ.mono
        (fun x => hcomm x N le_rfl) h (hb.trans ha.symm)
      exact False.elim (hnv (hb ▸ hv))
  have hfa := finitePart_eq_of_nonvisible_image hcomm ha ht
  have hfb := finitePart_eq_of_nonvisible_image hcomm hb ht
  rw [← decomposition a, ← decomposition b, hblock, hfa, hfb]

/-! ## The actual row: source blocks and the face equations (3), (4) -/

theorem ref_lt_cap (i : I) : R.vact (R.ref i) < R.vact R.cap :=
  (R.vact_ref i).symm ▸ ((ofOrd_lt_ofOrd.mpr ((add_lt_add_iff_left _).mpr
    (Nat.cast_lt.mpr (R.off_lt i)))).trans (R.margin i))

/-- The representative's source is coded in some source block with the representative's
offset. -/
theorem exists_srcBlock (i : I) :
    ∃ b : ℕ, R.srcE (R.lowRef i) = ofOrd (Ordinal.omega0 * b + R.off i) := by
  obtain ⟨τ, hτ, -, hread⟩ := R.exists_witness R.vactL_respects
  have hr : τ (R.srcE (R.lowRef i)) = ofOrd (R.μ i + R.off i) := by
    rw [hread]
    change min (R.vact (R.ref i)) (R.vact R.cap) = _
    rw [min_eq_left (R.ref_lt_cap i).le, R.vact_ref i]
  rcases R.srcE_coded (R.lowRef i) with hbot | ⟨b, j, -, hcode⟩
  · rw [hbot, hτ.bot] at hr
    exact False.elim (ofOrd_ne_bot _ hr.symm)
  · refine ⟨b, ?_⟩
    have hf := finitePart_eq_of_nonvisible_image (fun x i hi => hτ.comm_gTop x hi) (hcode ▸ hr)
      (by rw [R.finitePart_μ_add]; exact R.off_lt i)
    rw [finitePart_mul_add, R.finitePart_μ_add] at hf
    rw [hcode, hf]

/-- The source block of each representative. -/
noncomputable def srcBlock (i : I) : ℕ := (R.exists_srcBlock i).choose

theorem srcE_ref (i : I) :
    R.srcE (R.lowRef i) = ofOrd (Ordinal.omega0 * R.srcBlock i + R.off i) :=
  (R.exists_srcBlock i).choose_spec

/-- Any witness of any lawful `v` reads the replacement of a representative's source as the
replacement of `v`'s reading, capped. -/
theorem read_ref_rep {v : R.Low → ExtOrd} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop N) τ)
    (hread : ∀ d : R.Low, τ (R.srcE d) = min (v d) (v R.capL)) (i : I) {k : ℕ} (hk : k ≤ N) :
    τ (ofOrd (Ordinal.omega0 * R.srcBlock i + k)) =
      extVisibilityReplace (min (v (R.lowRef i)) (v R.capL)) N k := by
  rw [← hread (R.lowRef i), ← hτ.comm_gTop _ hk, R.srcE_ref i,
    extVisibilityReplace_rep (limitPart_mul_nat _) (R.off_lt i)]

theorem read_ref_rep_actual {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop N) τ)
    (hread : ∀ d : R.Low, τ (R.srcE d) = min (R.vactL d) (R.vactL R.capL)) (i : I) {k : ℕ}
    (hk : k ≤ N) : τ (ofOrd (Ordinal.omega0 * R.srcBlock i + k)) = ofOrd (R.μ i + k) := by
  rw [R.read_ref_rep hτ hread i hk]
  change extVisibilityReplace (min (R.vact (R.ref i)) (R.vact R.cap)) N k = _
  rw [min_eq_left (R.ref_lt_cap i).le, R.vact_ref i,
    extVisibilityReplace_rep (R.μ_limit i) (R.off_lt i)]

/-- The source blocks follow the block order (notes32 §2). -/
theorem srcBlock_strict {i j : I} (h : R.μ i < R.μ j) : R.srcBlock i < R.srcBlock j := by
  obtain ⟨τ, hτ, -, hread⟩ := R.exists_witness R.vactL_respects
  apply lt_of_not_ge
  intro hle
  have hs : ofOrd (Ordinal.omega0 * R.srcBlock j + (0 : ℕ)) ≤
      ofOrd (Ordinal.omega0 * R.srcBlock i + (0 : ℕ)) :=
    ofOrd_le_ofOrd.mpr (by
      simp only [Nat.cast_zero, add_zero]
      exact mul_le_mul_right (Nat.cast_le.mpr hle) _)
  have hh := hτ.mono hs
  rw [R.read_ref_rep_actual hτ hread j (Nat.zero_le _),
    R.read_ref_rep_actual hτ hread i (Nat.zero_le _), ofOrd_le_ofOrd] at hh
  simp only [Nat.cast_zero, add_zero] at hh
  exact not_le_of_gt h hh

/-- The proper face cell's source is the replacement of its block representative's source (3). -/
theorem srcE_face_proper (a : P.scheme.below (R.A, R.KA)) (h : R.p a.1 ≠ ⊥ ∧ R.p a.1 ≠ ⊤) :
    R.srcE (R.lowFace a) =
      ofOrd (Ordinal.omega0 * R.srcBlock (R.blk a.1 h) + R.poff a.1 h) := by
  obtain ⟨τ, hτ, -, hread⟩ := R.exists_witness R.vactL_respects
  have hlt : ofOrd (R.μ (R.blk a.1 h) + R.poff a.1 h) < R.vact R.cap :=
    (ofOrd_lt_ofOrd.mpr ((add_lt_add_iff_left _).mpr
      (Nat.cast_lt.mpr (R.poff_lt a.1 h)))).trans (R.margin _)
  have hface : τ (R.srcE (R.lowFace a)) = ofOrd (R.μ (R.blk a.1 h) + R.poff a.1 h) := by
    rw [hread]
    change min (R.vact (R.face a).1) (R.vact R.cap) = _
    rw [R.face_actual a, R.p_eq a.1 h, min_eq_left hlt.le]
  have hrep := R.read_ref_rep_actual hτ hread (R.blk a.1 h) (R.poff_lt a.1 h).le
  rcases R.srcE_coded (R.lowFace a) with hbot | ⟨b, j, -, hcode⟩
  · rw [hbot, hτ.bot] at hface
    exact False.elim (ofOrd_ne_bot _ hface.symm)
  · rw [hcode] at hface ⊢
    rw [sources_eq_of_invisible_image hτ hface hrep
      (by rw [R.finitePart_μ_add]; exact R.poff_lt a.1 h)]

/-- A donor-top face cell's source exceeds every representative's `N`-endpoint (4). -/
theorem srcE_face_top (a : P.scheme.below (R.A, R.KA)) (ht : R.p a.1 = ⊤) (i : I) :
    ofOrd (Ordinal.omega0 * R.srcBlock i + N) < R.srcE (R.lowFace a) := by
  obtain ⟨τ, hτ, -, hread⟩ := R.exists_witness R.vactL_respects
  have hface : τ (R.srcE (R.lowFace a)) = R.vact R.cap := by
    rw [hread]
    change min (R.vact (R.face a).1) (R.vact R.cap) = _
    rw [R.face_actual a, ht, min_eq_right le_top]
  apply lt_of_not_ge
  intro hle
  have hh := hτ.mono hle
  rw [hface, R.read_ref_rep_actual hτ hread i le_rfl] at hh
  exact not_le_of_gt (R.margin i) hh

/-! ## The coded labelling `e` -/

/-- The padded source block of each requested block. -/
noncomputable def padBlock (i : I) : Ordinal.{0} :=
  Ordinal.omega0 * ((R.srcBlock i + 1 : ℕ) : Ordinal)

theorem padBlock_limit (i : I) : limitPart (R.padBlock i) = R.padBlock i := limitPart_mul_nat _

/-- The fixed source map: the bottom-reflecting block interpolation onto the padded source
blocks. -/
noncomputable def emb : ExtOrd → ExtOrd := FiniteOrbitEmbedding.interpolate N R.μ R.padBlock

/-- The coded labelling `e` of `P` (notes32 §3). -/
noncomputable def e (d : Cell P.scheme) : ExtOrd := R.emb (R.p d)

theorem emb_witness : Witness (gTop N) R.emb :=
  FiniteOrbitEmbedding.interpolate_witness _ _ _ R.padBlock_limit

theorem emb_bot : R.emb ⊥ = ⊥ := by
  change max ⊥ (Finset.univ.sup fun _ => (⊥ : ExtOrd)) = ⊥
  rw [Finset.sup_bot, max_self]

theorem emb_eq_bot_iff (x : ExtOrd) : R.emb x = ⊥ ↔ x = ⊥ :=
  ⟨FiniteOrbitEmbedding.interpolate_reflects_bottom _ _ _ x, fun h => h ▸ R.emb_bot⟩

theorem ray_top (K : ℕ) (μ ν : Ordinal.{0}) :
    FiniteOrbitEmbedding.ray K μ ν ⊤ = ofOrd (ν + K) := rfl

/-- The common endpoint `L` at donor-top cells. -/
theorem emb_top : R.emb ⊤ =
    max (ofOrd ((0 : Ordinal) + N)) (Finset.univ.sup fun i => ofOrd (R.padBlock i + N)) := by
  unfold emb FiniteOrbitEmbedding.interpolate
  simp only [ray_top]

theorem emb_proper (i : I) {k : ℕ} (hk : k ≤ N) :
    R.emb (ofOrd (R.μ i + k)) = ofOrd (R.padBlock i + k) := by
  apply FiniteOrbitEmbedding.interpolate_at N R.μ R.padBlock R.μ_limit R.padBlock_limit
  · intro i j h
    exact (mul_lt_mul_iff_right₀ Ordinal.omega0_pos).mpr
      (Nat.cast_lt.mpr (by have := R.srcBlock_strict h; omega))
  · intro i j h
    rw [R.μ_inj h]
  · intro i _
    exact le_mul_of_one_le_right zero_le (Nat.one_le_cast.mpr (Nat.succ_pos _))
  · exact hk

theorem e_of_bot {d : Cell P.scheme} (h : R.p d = ⊥) : R.e d = ⊥ := by
  unfold e; rw [h, R.emb_bot]

theorem e_of_proper {d : Cell P.scheme} (h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤) :
    R.e d = ofOrd (R.padBlock (R.blk d h) + R.poff d h) := by
  unfold e; rw [R.p_eq d h, R.emb_proper _ (R.poff_lt d h).le]

theorem e_eq_bot_iff (d : Cell P.scheme) : R.e d = ⊥ ↔ R.p d = ⊥ := R.emb_eq_bot_iff _

/-- `e` is lawful on the unchanged `P`. -/
theorem e_respects :
    RespectsSemanticsBelow P.rows (Finset.univ, nP + 1) (fun d => R.e d.1) :=
  FiniteOrbitEmbedding.incoming_respects R.μ R.padBlock R.padBlock_limit
    (R.p_respects.toBelow _) (fun d => (R.gradeP_lt_N d.1).le)

/-! ## Readback: the witness of `v` unpadded reads `e` as `sel v` -/

/-- The outer map of a witness `τ` at the cap: `τ ∘ unpad`. -/
noncomputable def read (τ : ExtOrd → ExtOrd) (x : ExtOrd) : ExtOrd := τ (SourceBlockPadding.unpad x)

theorem read_witness {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop N) τ) : Witness (gTop N) (read τ) :=
  SourceBlockPadding.witness_precompose_unpad hτ

theorem read_boundedMap {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop N) τ) :
    BoundedMap N (read τ) :=
  boundedMap_of_witness (read_witness hτ)

theorem unpad_padBlock (i : I) (k : ℕ) :
    SourceBlockPadding.unpad (ofOrd (R.padBlock i + k)) =
      ofOrd (Ordinal.omega0 * R.srcBlock i + k) := by
  rw [padBlock, ← SourceBlockPadding.pad_code, SourceBlockPadding.unpad_pad]

theorem unpad_nat (n : ℕ) : SourceBlockPadding.unpad (ofOrd ((0 : Ordinal) + n)) = ⊥ := by
  rw [SourceBlockPadding.unpad_ofOrd, zero_add,
    ite_eq_right (not_le_of_gt (Ordinal.natCast_lt_omega0 n))]

section Read

variable {v : R.Low → ExtOrd} {τ : ExtOrd → ExtOrd}

theorem read_e_bot (hτ : Witness (gTop N) τ) {d : Cell P.scheme} (h : R.p d = ⊥) :
    read τ (R.e d) = ⊥ := by
  rw [R.e_of_bot h, read, SourceBlockPadding.unpad_bot, hτ.bot]

theorem read_e_proper (hτ : Witness (gTop N) τ)
    (hread : ∀ d : R.Low, τ (R.srcE d) = min (v d) (v R.capL)) (hvis : SelfVis N (v R.capL))
    {d : Cell P.scheme} (h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤) : read τ (R.e d) = R.sel v d := by
  rw [R.e_of_proper h, read, R.unpad_padBlock, R.read_ref_rep hτ hread _ (R.poff_lt d h).le,
    evr_min_of_selfVis hvis le_rfl (R.poff_lt d h).le, R.sel_of_proper h]
  have hle : extVisibilityReplace (v (R.lowRef (R.blk d h))) N (R.poff d h) ≤
      extVisibilityReplace (v (R.lowRef (R.blk d h))) N N :=
    extVisibilityReplace_le_of_le_selfVis (R.poff_lt d h).le (TopSupport.selfVis_evr_self N _)
      (TopSupport.le_evr_self _ N)
  unfold cut
  rw [← min_assoc, min_eq_left ((min_le_left _ _).trans (hle.trans (Finset.le_sup
    (f := fun i => extVisibilityReplace (v (R.lowRef i)) N N) (Finset.mem_univ _))))]

theorem read_e_top (hτ : Witness (gTop N) τ)
    (hread : ∀ d : R.Low, τ (R.srcE d) = min (v d) (v R.capL)) (hvis : SelfVis N (v R.capL))
    {d : Cell P.scheme} (ht : R.p d = ⊤) : read τ (R.e d) = R.sel v d := by
  rw [R.sel_of_top ht, e, ht, R.emb_top, read, SourceBlockPadding.unpad_mono.map_max,
    Finset.apply_sup_eq_sup_comp SourceBlockPadding.unpad
      (fun _ _ => SourceBlockPadding.unpad_mono.map_max) SourceBlockPadding.unpad_bot, unpad_nat,
    max_bot_left, Finset.apply_sup_eq_sup_comp τ (fun _ _ => hτ.mono.map_max) hτ.bot]
  unfold cut
  rw [min_comm, ← sup_min_eq]
  congr 1
  funext i
  simp only [Function.comp_apply]
  rw [R.unpad_padBlock, R.read_ref_rep hτ hread i le_rfl, evr_min_of_selfVis hvis le_rfl le_rfl]

/-- **The selector is the readback of `e`** (notes32 §3): for any exact witness of `v` at the
cap, `τ ∘ unpad` carries `e` to `sel v`. -/
theorem sel_eq_read (hτ : Witness (gTop N) τ)
    (hread : ∀ d : R.Low, τ (R.srcE d) = min (v d) (v R.capL)) (hvis : SelfVis N (v R.capL))
    (d : Cell P.scheme) : R.sel v d = read τ (R.e d) := by
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · exact (R.read_e_proper hτ hread hvis h).symm
  by_cases hb : R.p d = ⊥
  · rw [R.sel_of_bot hb, R.read_e_bot hτ hb]
  · exact (R.read_e_top hτ hread hvis (not_not.mp fun ht => h ⟨hb, ht⟩)).symm

end Read

/-! ## Active sections and the capped-donor lemma -/

/-- An **active** lawful private section on the cap's lower domain: positive cap and references,
bottom at every donor-bottom face cell (the support conditions enforced in the active part of
the construction, notes32 §4). -/
structure Active (v : R.Low → ExtOrd) : Prop where
  respects : RespectsSemanticsBelow C.rows (C.scheme.cell R.cap) v
  cap_pos : v R.capL ≠ ⊥
  ref_pos : ∀ i, v (R.lowRef i) ≠ ⊥
  face_bot : ∀ a : P.scheme.below (R.A, R.KA), R.p a.1 = ⊥ → v (R.lowFace a) = ⊥

theorem Active.selfVis_cap {v : R.Low → ExtOrd} (hv : R.Active v) : SelfVis N (v R.capL) := by
  have h : SelfVis (C.scheme.grade R.cap) (v R.capL) := (hv.respects.orderly R.capL).symm
  rwa [R.grade_cap] at h

theorem Active.cut_ne_bot [Nonempty I] {v : R.Low → ExtOrd} (hv : R.Active v) :
    R.cut v ≠ ⊥ := by
  obtain ⟨i⟩ := ‹Nonempty I›
  intro h
  rcases min_eq_bot.mp h with h | h
  · exact hv.cap_pos h
  · exact extVisibilityReplace_ne_bot (hv.ref_pos i) N N
      (le_bot_iff.mp (h ▸ Finset.le_sup (f := fun i => extVisibilityReplace (v (R.lowRef i)) N N)
        (Finset.mem_univ i)))

/-- With at least one requested block, the selector has exactly the donor's bottom pattern. -/
theorem Active.sel_eq_bot_iff [Nonempty I] {v : R.Low → ExtOrd} (hv : R.Active v)
    (d : Cell P.scheme) : R.sel v d = ⊥ ↔ R.p d = ⊥ := by
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · simp only [R.sel_of_proper h, h.1, iff_false, min_eq_bot, not_or]
    exact ⟨extVisibilityReplace_ne_bot (hv.ref_pos _) _ _, Active.cut_ne_bot R hv⟩
  by_cases hb : R.p d = ⊥
  · simp only [R.sel_of_bot hb, hb]
  · simp only [R.sel_of_top (not_not.mp fun ht => h ⟨hb, ht⟩), hb, iff_false]
    exact Active.cut_ne_bot R hv

/-- **The capped-donor lemma, lawfulness**: for every active lawful private section `v`, the
selector `sel v` is lawful on the unchanged request scheme `P`.  With no requested block the
selector is identically bottom. -/
theorem Active.sel_respects {v : R.Low → ExtOrd} (hv : R.Active v) :
    RespectsSemantics P.rows (R.sel v) := by
  rcases isEmpty_or_nonempty I with hI | hI
  · have hsel : R.sel v = fun _ => ⊥ := funext (R.sel_of_isEmpty v)
    rw [hsel]
    exact RespectsSemantics.bot _
  obtain ⟨τ, hτ, -, hread⟩ := R.exists_witness hv.respects
  have hcap := Active.selfVis_cap R hv
  have hsel : (fun d : P.scheme.below (Finset.univ, nP + 1) => R.sel v d.1) =
      fun d => read τ (R.e d.1) := by
    funext d
    exact R.sel_eq_read hτ hread hcap d.1
  have hB : RespectsSemanticsBelow P.rows (Finset.univ, nP + 1)
      (fun d : P.scheme.below (Finset.univ, nP + 1) => read τ (R.e d.1)) := by
    refine (map_respects_iff_rowBlockBottom R.e_respects (fun d => (R.gradeP_lt_N d.1).le)
      (read_boundedMap hτ)).mpr ?_
    refine rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects R.e_respects) ?_
    intro d
    rw [← R.sel_eq_read hτ hread hcap d.1, Active.sel_eq_bot_iff R hv, R.e_eq_bot_iff]
  rw [← hsel] at hB
  exact hB.toRespects (StageType.gradedLe_univ_succ P.scheme)

/-- **The capped-donor lemma, boundary** (7): on the common face the selector is the private
section capped at the cut. -/
theorem Active.sel_face {v : R.Low → ExtOrd} (hv : R.Active v)
    (a : P.scheme.below (R.A, R.KA)) : R.sel v a.1 = min (v (R.lowFace a)) (R.cut v) := by
  obtain ⟨τ, hτ, -, hread⟩ := R.exists_witness hv.respects
  have hcapvis := Active.selfVis_cap R hv
  by_cases h : R.p a.1 ≠ ⊥ ∧ R.p a.1 ≠ ⊤
  · rw [R.sel_of_proper h]
    have h1 := hread (R.lowFace a)
    rw [R.srcE_face_proper a h, R.read_ref_rep hτ hread _ (R.poff_lt a.1 h).le,
      evr_min_of_selfVis hcapvis le_rfl (R.poff_lt a.1 h).le] at h1
    calc min (extVisibilityReplace (v (R.lowRef (R.blk a.1 h))) N (R.poff a.1 h)) (R.cut v)
        = min (min (extVisibilityReplace (v (R.lowRef (R.blk a.1 h))) N (R.poff a.1 h))
            (v R.capL)) (R.cut v) := by
          rw [min_assoc, min_eq_right (R.cut_le_cap v)]
      _ = min (min (v (R.lowFace a)) (v R.capL)) (R.cut v) := by rw [h1]
      _ = min (v (R.lowFace a)) (R.cut v) := by rw [min_assoc, min_eq_right (R.cut_le_cap v)]
  by_cases hb : R.p a.1 = ⊥
  · rw [R.sel_of_bot hb, hv.face_bot a hb, min_bot_left]
  · have ht := not_not.mp fun ht => h ⟨hb, ht⟩
    rw [R.sel_of_top ht]
    symm
    apply min_eq_right
    -- every reference endpoint reads below the face value
    have hi : ∀ i, min (extVisibilityReplace (v (R.lowRef i)) N N) (v R.capL) ≤
        v (R.lowFace a) := by
      intro i
      have h1 := hτ.mono (R.srcE_face_top a ht i).le
      rw [R.read_ref_rep hτ hread i le_rfl, evr_min_of_selfVis hcapvis le_rfl le_rfl,
        hread (R.lowFace a)] at h1
      exact h1.trans (min_le_left _ _)
    unfold cut
    rw [min_comm, ← sup_min_eq]
    exact Finset.sup_le fun i _ => hi i

/-! ## The actual context (9) -/

theorem actual_active : R.Active R.vactL where
  respects := R.vactL_respects
  cap_pos := ne_bot_of_gt R.cap_pos
  ref_pos i := by
    change R.vact (R.ref i) ≠ ⊥
    rw [R.vact_ref i]; exact ofOrd_ne_bot _
  face_bot a h := by
    change R.vact (R.face a).1 = ⊥
    rw [R.face_actual a, h]

theorem cut_actual : R.cut R.vactL = Finset.univ.sup fun i => ofOrd (R.μ i + N) := by
  unfold cut
  have hi : ∀ i, extVisibilityReplace (R.vactL (R.lowRef i)) N N = ofOrd (R.μ i + N) := by
    intro i
    change extVisibilityReplace (R.vact (R.ref i)) N N = _
    rw [R.vact_ref i, extVisibilityReplace_rep (R.μ_limit i) (R.off_lt i)]
  simp only [hi]
  exact min_eq_right (Finset.sup_le fun i _ => (R.margin i).le)

/-- The actual private section selects the donor capped at the actual cut. -/
theorem sel_actual (d : Cell P.scheme) : R.sel R.vactL d = min (R.p d) (R.cut R.vactL) := by
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · rw [R.sel_of_proper h]
    change min (extVisibilityReplace (R.vact (R.ref (R.blk d h))) N (R.poff d h)) _ = _
    rw [R.vact_ref, extVisibilityReplace_rep (R.μ_limit _) (R.off_lt _), ← R.p_eq d h]
  by_cases hb : R.p d = ⊥
  · rw [R.sel_of_bot hb, hb, min_bot_left]
  · rw [R.sel_of_top (not_not.mp fun ht => h ⟨hb, ht⟩), not_not.mp fun ht => h ⟨hb, ht⟩,
      min_top_left]

/-- The actual cut is strictly above every proper donor label. -/
theorem p_lt_cut_actual {d : Cell P.scheme} (h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤) :
    R.p d < R.cut R.vactL := by
  rw [R.cut_actual, R.p_eq d h]
  exact (ofOrd_lt_ofOrd.mpr ((add_lt_add_iff_left _).mpr
    (Nat.cast_lt.mpr (R.poff_lt d h)))).trans_le
    (Finset.le_sup (f := fun i => ofOrd (R.μ i + N)) (Finset.mem_univ _))

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.TopSupportReceiving
section _Consolidated_004

/-! # Receiving corollaries of the top-support criterion, conditional on finite-cut receiving

The reviewer's notes20 §3 / plan34 §3 (2026-09-19).  **Finite-cut receiving** (`FiniteCutReceiving`,
FC) is the hypothesis, stated small and consumer-facing: over every realized root, every legal
one-point candidate over it, and every proper cutoff below the stage, some actual coface on the
candidate's exact scheme agrees with the candidate below the cutoff.  Nothing here produces FC,
and no supply record or reference-context construction is presumed.

Two corollaries, both needing FC and exact parent consistency of the realization (so that the
returned coface retains the root's tops):

* **Unique admissible support ⇒ exact readback** (`exact_of_unique_topSupport`): if the whole
  top set is the only admissible support containing the root's tops, the candidate itself is
  realized.  The Notes19 candidate passes this test (`TopSupportRegression`).
* **Minimal admissible support ⇒ exact occurrence of its lowering**
  (`exact_of_minimal_topSupport`): for an inclusion-minimal admissible support `H` containing the
  root's tops, the uniform lowering `lowerType P H β` is realized exactly.

Neither realizes a desired nonminimal top pattern; that is the remaining difficulty
(plan34 §4), not addressed here.

**Quantifiers.**  FC is a single-stage, one-model statement with an arbitrary proper cutoff.
`OneBlockReadback` (the consumer banked in `OneBlockReadback`) is a two-model statement at block
stages with an exact upper-stage root and the fixed cutoff of the lower block.  FC for every model
at the upper block stage would give OBR, by taking the lower block stage as the cutoff and the
donor's actual coface as the candidate over the identical root; the converse is not established.
The two are documented as different quantifiers, not as logically independent.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd Transform TopSupport

universe w

variable {α : LimitStage} {M : Type w} {m n : ℕ}

/-! ## The hypothesis -/

/-! ## Transport along equal domains -/

theorem SemScheme.castCell_castCell_symm {X Y : SemScheme n} (h : X = Y) (d : Cell Y.scheme) :
    SemScheme.castCell h (SemScheme.castCell h.symm d) = d := by
  subst h; rfl

/-- Respect transports along an equality of domains. -/
theorem respects_castCell {X Y : SemScheme n} (h : X = Y) {l : Cell X.scheme → ExtOrd}
    (hl : RespectsSemantics X.rows l) :
    RespectsSemantics Y.rows (fun d => l (SemScheme.castCell h.symm d)) := by
  subst h; exact hl

/-- Stage types with equal domains and labels are equal. -/
theorem StageType.eq_of_label {q P : S α.1 m} (h : q.scheme = P.scheme)
    (hl : ∀ d, q.label (SemScheme.castCell h.symm d) = P.label d) : q = P := by
  obtain ⟨sq, lq, bq, rq⟩ := q
  obtain ⟨sP, lP, bP, rP⟩ := P
  cases h
  have : lq = lP := funext hl
  subst this
  rfl

/-- Two cofaces of `p` on the same domain agree on the root cells. -/
theorem label_root_eq_of_cofaces {p : S α.1 n} {q P : S α.1 (n + 1)} (hq : IsCoface p q)
    (hP : IsCoface p P) (h : q.scheme = P.scheme) (d : Cell p.scheme.scheme) :
    q.label (SemScheme.castCell h.symm (hP.extendsDomain.cellOf d)) =
      P.label (hP.extendsDomain.cellOf d) := by
  obtain ⟨sq, lq, bq, rq⟩ := q
  obtain ⟨sP, lP, bP, rP⟩ := P
  cases h
  exact (hq.label_cellOf d).trans (hP.label_cellOf d).symm

/-- A realized coface over `snoc t y` is a coface of the root type, by exact parent
consistency. -/
theorem isCoface_of_eval {R : KnightRealization α M} (hcons : R.IsExactParentConsistent)
    {t : Fin n ↪ M} {p : S α.1 n} (ht : R.eval t = some p) {y : M} {hy : y ∉ Set.range t}
    {q : S α.1 (n + 1)} (hq : R.eval (snoc t y hy) = some q) : IsCoface p q := by
  have h := hcons (snoc t y hy) q Fin.castSuccEmb hq
  rw [castSuccEmb_trans_snoc, ht] at h
  exact h.symm

/-! ## Reading the FC output -/

theorem read_of_min_eq_of_lt {x y δ : ExtOrd} (h : min x δ = y) (hy : y < δ) : x = y := by
  by_cases hx : x ≤ δ
  · rwa [min_eq_left hx] at h
  · rw [min_eq_right (not_le.mp hx).le] at h
    exact absurd (h ▸ hy) (lt_irrefl _)

/-- A label below the cutoff is read back literally from agreement below the cutoff. -/
theorem label_eq_of_agree {q P : S α.1 m} (h : q.scheme = P.scheme) {δ : ExtOrd}
    (hagree : ∀ d, min (q.label d) δ = min (P.label (SemScheme.castCell h d)) δ)
    (d : Cell P.scheme.scheme) (hd : P.label d < δ) :
    q.label (SemScheme.castCell h.symm d) = P.label d := by
  obtain ⟨sq, lq, bq, rq⟩ := q
  obtain ⟨sP, lP, bP, rP⟩ := P
  cases h
  have := hagree d
  change min (lq d) δ = min (lP d) δ at this
  rw [min_eq_left hd.le] at this
  exact read_of_min_eq_of_lt this hd

/-- Every cell of a stage type on `n + 1` points has grade at most `n + 1`. -/
theorem grade_le_succ (P : S α.1 (n + 1)) (d : Cell P.scheme.scheme) :
    P.scheme.scheme.grade d ≤ n + 1 :=
  (CellScheme.grade_le_card_scope _ d).trans
    ((Finset.card_le_univ _).trans_eq (Fintype.card_fin _))

/-- The retained root tops of a coface: the root cells whose label is `⊤`. -/
def rootTops {p : S α.1 n} {P : S α.1 (n + 1)} (hP : IsCoface p P) : Set (Cell P.scheme.scheme) :=
  {c | ∃ d, c = hP.extendsDomain.cellOf d ∧ P.label c = ⊤}

/-! ## A proper cutoff above the proper labels always exists -/

theorem ordOf_bot : ordOf (⊥ : ExtOrd) = 0 := by
  unfold ordOf
  rw [dite_eq_right]
  rintro ⟨s, hs⟩
  exact ofOrd_ne_bot s hs.symm

theorem ordOf_top : ordOf (⊤ : ExtOrd) = 0 := by
  unfold ordOf
  rw [dite_eq_right]
  rintro ⟨s, hs⟩
  exact ofOrd_ne_top s hs.symm

/-- A proper cutoff below the stage and strictly above every proper label of a stage type. -/
theorem exists_proper_cutoff (P : S α.1 m) :
    ∃ δ : ExtOrd, ⊥ < δ ∧ δ < ofOrd α.1 ∧ ∀ d, P.label d ≠ ⊤ → P.label d < δ := by
  classical
  have h0 : (0 : Ordinal.{0}) < α.1 := by
    rw [← Ordinal.bot_eq_zero]; exact bot_lt_iff_ne_bot.mpr α.2.ne_bot
  let a : Ordinal.{0} := Finset.univ.sup fun d : Cell P.scheme.scheme => ordOf (P.label d)
  have ha : a < α.1 := by
    rw [Finset.sup_lt_iff h0]
    intro d _
    rcases ExtOrd.cases (P.label d) with h | h | ⟨s, h⟩
    · rw [h, ordOf_bot]; exact h0
    · rcases P.label_bound d with hd | hd
      · rw [h] at hd; exact absurd hd not_top_lt
      · rw [h, ordOf_top]; exact h0
    · rw [h, ordOf_ofOrd]
      rcases P.label_bound d with hd | hd
      · rwa [h, ofOrd_lt_ofOrd] at hd
      · rw [h] at hd; exact absurd hd (ofOrd_ne_top s)
  refine ⟨ofOrd (a + 1), bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _), ?_, ?_⟩
  · rw [ofOrd_lt_ofOrd, ← Order.succ_eq_add_one]; exact α.2.succ_lt ha
  · intro d hd
    rcases ExtOrd.cases (P.label d) with h | h | ⟨s, h⟩
    · rw [h]; exact bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)
    · exact absurd h hd
    · rw [h, ofOrd_lt_ofOrd, ← Order.succ_eq_add_one, Order.lt_succ_iff]
      have := Finset.le_sup (f := fun d => ordOf (P.label d)) (Finset.mem_univ d)
      rwa [h, ordOf_ofOrd] at this

/-! ## The uniform lowering as a stage type -/

/-- The uniform lowering of a stage type, for `b < α` with `ofOrd b` visible at the point count
and above every proper label, and an admissible support. -/
noncomputable def lowerType (P : S α.1 (n + 1)) (H : Set (Cell P.scheme.scheme))
    {b : Ordinal.{0}} (hb : b < α.1) (hβ : SelfVis (n + 1) (ofOrd b))
    (hβgt : ∀ d, P.label d ≠ ⊤ → P.label d < ofOrd b)
    (hH : Admissible P.scheme.rows P.label H) : S α.1 (n + 1) where
  scheme := P.scheme
  label := lower P.label H (ofOrd b)
  label_bound d := by
    by_cases hd : P.label d = ⊤
    · by_cases hdH : d ∈ H
      · right; exact lower_of_mem hd hdH
      · left; rw [lower_of_not_mem hd hdH, ofOrd_lt_ofOrd]; exact hb
    · rw [lower_of_ne_top hd]; exact P.label_bound d
  respects := respects_lower P.respects (grade_le_succ P) hβ (ofOrd_ne_bot b) hβgt hH

/-- The lowering is a coface of the root when the root's tops are retained. -/
theorem isCoface_lowerType {p : S α.1 n} {P : S α.1 (n + 1)} (hP : IsCoface p P)
    {H : Set (Cell P.scheme.scheme)} {b : Ordinal.{0}} (hb : b < α.1)
    (hβ : SelfVis (n + 1) (ofOrd b)) (hβgt : ∀ d, P.label d ≠ ⊤ → P.label d < ofOrd b)
    (hH : Admissible P.scheme.rows P.label H) (hroot : rootTops hP ⊆ H) :
    IsCoface p (lowerType P H hb hβ hβgt hH) := by
  have hvis := hP.extendsDomain.visible
  have hp : P.restrictFace Fin.castSuccEmb hvis = p :=
    Option.some.inj ((typeMap_eq_some _ P hvis).symm.trans hP)
  unfold IsCoface
  rw [typeMap_eq_some Fin.castSuccEmb (lowerType P H hb hβ hβgt hH) hvis, ← hp]
  congr 1
  refine StageType.ext rfl (heq_of_eq (funext fun i => ?_))
  set c := CellScheme.restrictFace.toCell P.scheme.scheme Fin.castSuccEmb hvis i with hc
  change lower P.label H (ofOrd b) c = P.label c
  by_cases hi : P.label c = ⊤
  · rw [hi]
    apply lower_of_mem hi
    apply hroot
    exact ⟨SemScheme.castCell hP.extendsDomain.restrict i, rfl, hi⟩
  · exact lower_of_ne_top hi

/-! ## The two receiving corollaries -/

/-- **Unique admissible support ⇒ exact readback** (conditional on FC): if the whole top set is
the only admissible support containing the root's tops, the candidate is realized exactly. -/
theorem exact_of_unique_topSupport {R : KnightRealization α M} (hR : FiniteCutReceiving R)
    (hcons : R.IsExactParentConsistent) {t : Fin n ↪ M} {p : S α.1 n} (ht : R.eval t = some p)
    {P : S α.1 (n + 1)} (hP : IsCoface p P)
    (huniq : ∀ H, rootTops hP ⊆ H → Admissible P.scheme.rows P.label H → H = topSet P.label) :
    ∃ (y : M) (hy : y ∉ Set.range t), R.eval (snoc t y hy) = some P := by
  obtain ⟨δ, hδbot, hδα, hδP⟩ := exists_proper_cutoff P
  obtain ⟨y, hy, q, hq, h, hagree⟩ := hR t p ht P hP δ hδbot hδα
  refine ⟨y, hy, ?_⟩
  rw [hq]
  congr 1
  have hqcof : IsCoface p q := isCoface_of_eval hcons ht hq
  apply StageType.eq_of_label h
  have key := eq_of_unique_admissible (P := P.label) (respects_castCell h q.respects)
    huniq (fun d hd => ?_) (fun c hc => ?_)
  · exact fun d => congrFun key d
  · exact label_eq_of_agree h hagree d (hδP d hd)
  · obtain ⟨d, rfl, hd⟩ := hc
    change q.label (SemScheme.castCell h.symm (hP.extendsDomain.cellOf d)) = ⊤
    rw [label_root_eq_of_cofaces hqcof hP h d]
    exact hd

/-- **Minimal admissible support ⇒ exact occurrence of its lowering** (conditional on FC): for `H`
inclusion-minimal among the admissible supports containing the root's tops, the uniform lowering
of the candidate to `ofOrd b` is realized exactly. -/
theorem exact_of_minimal_topSupport {R : KnightRealization α M} (hR : FiniteCutReceiving R)
    (hcons : R.IsExactParentConsistent) {t : Fin n ↪ M} {p : S α.1 n} (ht : R.eval t = some p)
    {P : S α.1 (n + 1)} (hP : IsCoface p P) {H : Set (Cell P.scheme.scheme)} {b : Ordinal.{0}}
    (hb : b < α.1) (hβ : SelfVis (n + 1) (ofOrd b))
    (hβgt : ∀ d, P.label d ≠ ⊤ → P.label d < ofOrd b) (hH : Admissible P.scheme.rows P.label H)
    (hroot : rootTops hP ⊆ H)
    (hmin : ∀ H', rootTops hP ⊆ H' → Admissible P.scheme.rows P.label H' → H' ⊆ H → H' = H) :
    ∃ (y : M) (hy : y ∉ Set.range t),
      R.eval (snoc t y hy) = some (lowerType P H hb hβ hβgt hH) := by
  have hP'cof : IsCoface p (lowerType P H hb hβ hβgt hH) :=
    isCoface_lowerType hP hb hβ hβgt hH hroot
  obtain ⟨δ, hδbot, hδα, hδP'⟩ := exists_proper_cutoff (lowerType P H hb hβ hβgt hH)
  obtain ⟨y, hy, q, hq, h, hagree⟩ := hR t p ht _ hP'cof δ hδbot hδα
  refine ⟨y, hy, ?_⟩
  rw [hq]
  congr 1
  have hqcof : IsCoface p q := isCoface_of_eval hcons ht hq
  apply StageType.eq_of_label h
  have key := eq_lower_of_minimal (P := P.label) (β := ofOrd b) (H := H) (TB := rootTops hP)
    (respects_castCell h q.respects) (ofOrd_ne_top b) hmin (fun d hd => ?_) (fun c hc => ?_)
  · exact fun d => congrFun key d
  · exact label_eq_of_agree h hagree d (hδP' d hd)
  · obtain ⟨d, rfl, hd⟩ := hc
    change q.label (SemScheme.castCell h.symm (hP'cof.extendsDomain.cellOf d)) = ⊤
    rw [label_root_eq_of_cofaces hqcof hP'cof h d]
    change lower P.label H (ofOrd b) (hP.extendsDomain.cellOf d) = ⊤
    exact lower_of_mem hd (hroot ⟨d, rfl, hd⟩)

end VaughtConjecture.Knight

end

end _Consolidated_004
