/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part01
public import VaughtConjecture.Knight.Part02
public import VaughtConjecture.Knight.Part04
public import VaughtConjecture.Knight.Part08
public import VaughtConjecture.Knight.Part09
public import VaughtConjecture.Knight.Part10
public import VaughtConjecture.Knight.Part11

/-!
# `VaughtConjecture.Knight.Part12`

Consolidated from 12 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.WitnessSplice
section _Consolidated_001

/-! # Witness-level transformation tools: probes, source collapse, truncation, cap, splices

* **Controller probes, ordered.**  From locality at `Sig` with witnesses `(g, σ)`:
  `RespectsSemanticsBelow.probe_ge_of_row_eq` (antitone `g`): equal sources at grades `k ≤ k'`
  give `min (q d') (q Sig) ≤ min (q d) (q Sig)`; a cell whose source is the diagonal's is labelled
  at least `q Sig` (`ge_of_row_eq_diag`).  `probe_le_of_lt` (monotone `σ`): a smaller source
  gives a smaller probe when the larger probe lies strictly below the cap.
* **Source collapse** (`TransformsTo.collapse`): a transformation from `f` also transforms any
  `f'` with `min (f' d) ξ = f d`, for a `K`-visible ordinal cutoff `ξ` above every `f d`
  (witnesses `σ ∘ min (·, ξ)` and `g` truncated to `⊥` above `K`).  A directional source
  precomposition, not transitivity.
* **Witnesses.**  A `Witness g σ` bundles the five clauses of Def. 2.3.9.  `Witness.truncate`
  (`g` set to `⊥` above `K`), `Witness.cap` (the Cap Lemma at the witness level),
  `Witness.raise` (`σ` raised to at least a `K`-visible `c` on the nonbottom fibre above a cutoff
  `ξ` with `K < finitePart ξ`), `Witness.lower` (`σ` lowered to at most `c` on the tail of the
  block of `ξ`, when `σ ≤ c` below `ξ`).  The grade bound and the cutoff visibility are explicit
  hypotheses throughout.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

section Probes
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}
  {BJ : Finset ι × ℕ} {q : D.below BJ → ExtOrd}

/-- **Antitone probe**: equal sources at grades `k ≤ k'` give ordered probes. -/
theorem RespectsSemanticsBelow.probe_ge_of_row_eq (hq : RespectsSemanticsBelow sem BJ q)
    (Sig : D.below BJ) (d d' : D.below (D.cell Sig.1)) (hrow : sem.E Sig.1 d = sem.E Sig.1 d')
    (hgr : D.grade d.1 ≤ D.grade d'.1) :
    min (q (CellScheme.below.incl Sig d')) (q Sig) ≤
      min (q (CellScheme.below.incl Sig d)) (q Sig) := by
  obtain ⟨g, σ, hg_anti, -, -, -, -, heq⟩ := hq.locality Sig
  have h1 := heq d
  have h2 := heq d'
  dsimp only at h1 h2
  rw [h1, h2, hrow]
  apply min_le_min_left
  rcases lt_or_eq_of_le hgr with hlt | heq'
  · exact hg_anti _ _ hlt
  · rw [heq']

/-- A cell whose source is the diagonal's, of grade at most the controller's, is labelled at least
the controller. -/
theorem RespectsSemanticsBelow.ge_of_row_eq_diag (hq : RespectsSemanticsBelow sem BJ q)
    (Sig : D.below BJ) (d : D.below (D.cell Sig.1))
    (hrow : sem.E Sig.1 d = sem.E Sig.1 ⟨Sig.1, ⟨Finset.Subset.refl _, le_rfl⟩⟩)
    (hgr : D.grade d.1 ≤ D.grade Sig.1) : q Sig ≤ q (CellScheme.below.incl Sig d) := by
  have h := hq.probe_ge_of_row_eq Sig d ⟨Sig.1, ⟨Finset.Subset.refl _, le_rfl⟩⟩ hrow hgr
  have e : CellScheme.below.incl Sig ⟨Sig.1, ⟨Finset.Subset.refl _, le_rfl⟩⟩ = Sig :=
    Subtype.ext rfl
  rw [e, min_self] at h
  exact h.trans (min_le_left _ _)

/-- **Monotone probe**: a smaller source gives a smaller probe, when the larger probe lies strictly
below the controller's label. -/
theorem RespectsSemanticsBelow.probe_le_of_lt (hq : RespectsSemanticsBelow sem BJ q)
    (Sig : D.below BJ) (d d' : D.below (D.cell Sig.1)) (hrow : sem.E Sig.1 d ≤ sem.E Sig.1 d')
    (hgr : D.grade d'.1 ≤ D.grade Sig.1)
    (hlt : min (q (CellScheme.below.incl Sig d')) (q Sig) < q Sig) :
    min (q (CellScheme.below.incl Sig d)) (q Sig) ≤
      min (q (CellScheme.below.incl Sig d')) (q Sig) := by
  obtain ⟨g, σ, hg_anti, -, -, hσ_mono, -, heq⟩ := hq.locality Sig
  have h1 := heq d
  have h2 := heq d'
  have h3 := heq ⟨Sig.1, ⟨Finset.Subset.refl _, le_rfl⟩⟩
  dsimp only at h1 h2 h3
  have e : CellScheme.below.incl Sig ⟨Sig.1, ⟨Finset.Subset.refl _, le_rfl⟩⟩ = Sig :=
    Subtype.ext rfl
  rw [e, min_self] at h3
  -- the controller's label is at most `g` at its grade, hence at most `g` at the grade of `d'`
  have hg : g (D.grade Sig.1) ≤ g (D.grade d'.1) := by
    rcases lt_or_eq_of_le hgr with hlt' | heq'
    · exact hg_anti _ _ hlt'
    · rw [heq']
  have hcap : q Sig ≤ g (D.grade d'.1) := h3.symm ▸ (min_le_right _ _).trans hg
  rw [h1, h2]
  rw [h2] at hlt
  -- the larger probe is `σ` of its source
  have hσ' : σ (sem.E Sig.1 d') < g (D.grade d'.1) := by
    by_contra hcon
    rw [not_lt] at hcon
    rw [min_eq_right hcon] at hlt
    exact absurd (lt_of_lt_of_le hlt hcap) (lt_irrefl _)
  rw [min_eq_left hσ'.le]
  exact (min_le_left _ _).trans (hσ_mono hrow)

end Probes

section Collapse

/-- The cutoff is fixed by visibility replacement at thresholds `≤ finitePart ξ`. -/
theorem visReplace_cutoff {ξ : Ordinal.{0}} {k i : ℕ} (hk : k ≤ finitePart ξ) :
    visibilityReplace ξ k i = ξ := by
  unfold visibilityReplace
  rw [ite_eq_right (not_lt.mpr hk)]

/-- **Source collapse.** -/
theorem TransformsTo.collapse {D : Type*} {grade : D → ℕ} {f f' t : D → ExtOrd} {K : ℕ}
    (hK : ∀ d, grade d ≤ K) {ξ : Ordinal.{0}} (hξ : K ≤ finitePart ξ)
    (hf' : ∀ d, min (f' d) (ofOrd ξ) = f d) (h : TransformsTo grade f t) :
    TransformsTo grade f' t := by
  obtain ⟨g, σ, hg_anti, hg_vis, hσ_bot, hσ_mono, hσ5, heq⟩ := h
  refine ⟨fun k => if k ≤ K then g k else ⊥, fun a => σ (min a (ofOrd ξ)), ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro n m hnm
    dsimp only
    split_ifs with hm hn hn
    · exact hg_anti n m hnm
    · omega
    · exact bot_le
    · exact le_rfl
  · intro n
    dsimp only
    split_ifs
    · exact hg_vis n
    · exact (extVisibilityReplace_bot n n).symm
  · dsimp only
    rw [min_eq_left bot_le, hσ_bot]
  · intro a b hab
    exact hσ_mono (min_le_min_right _ hab)
  · intro a k hguard i hi
    dsimp only at hguard ⊢
    by_cases hk : k ≤ K
    · rw [ite_eq_left hk] at hguard
      by_cases ha : a ≤ ofOrd ξ
      · rw [min_eq_left ha] at hguard ⊢
        have hle : extVisibilityReplace a k i ≤ ofOrd ξ :=
          extVisReplace_le_of_le ha le_rfl (hk.trans hξ) hi
        rw [min_eq_left hle]
        exact hσ5 a k hguard i hi
      · rw [not_le] at ha
        rw [min_eq_right ha.le] at hguard ⊢
        have hge : ofOrd ξ ≤ extVisibilityReplace a k i := by
          rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
          · exact absurd ha (not_lt.mpr bot_le)
          · rw [extVisibilityReplace_top]; exact le_top
          · rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
            exact (visReplace_gt_of_gt (hk.trans hξ) (ofOrd_lt_ofOrd.mp ha)).le
        rw [min_eq_right hge]
        have h5 := hσ5 (ofOrd ξ) k hguard i hi
        rw [extVisibilityReplace_ofOrd, visReplace_cutoff (hk.trans hξ)] at h5
        exact h5
    · rw [ite_eq_right hk] at hguard
      have hbot : σ (min a (ofOrd ξ)) = ⊥ := le_bot_iff.mp hguard
      rw [hbot, extVisibilityReplace_bot]
      apply le_bot_iff.mp
      by_cases ha : a ≤ ofOrd ξ
      · rw [min_eq_left ha] at hbot
        have h5 := hσ5 a k (by rw [hbot]; exact bot_le) i hi
        rw [hbot, extVisibilityReplace_bot] at h5
        calc σ (min (extVisibilityReplace a k i) (ofOrd ξ))
            ≤ σ (extVisibilityReplace a k i) := hσ_mono (min_le_left _ _)
          _ = ⊥ := h5
      · rw [not_le] at ha
        rw [min_eq_right ha.le] at hbot
        calc σ (min (extVisibilityReplace a k i) (ofOrd ξ)) ≤ σ (ofOrd ξ) :=
            hσ_mono (min_le_right _ _)
          _ = ⊥ := hbot
  · intro d
    dsimp only
    rw [ite_eq_left (hK d), hf', heq d]

end Collapse

/-- A label is at most its visibility replacement at its own threshold. -/
theorem le_extVisibilityReplace_self (x : ExtOrd) (k : ℕ) : x ≤ extVisibilityReplace x k k := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · exact le_rfl
  · exact le_rfl
  · rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
    unfold visibilityReplace
    split_ifs with h
    · unfold ordinalReplace
      calc α = limitPart α + ↑(finitePart α) := (decomposition α).symm
        _ ≤ limitPart α + (k : Ordinal) := add_le_add_right (by exact_mod_cast h.le) _
    · exact le_rfl

/-- Visibility replacement below a strict cutoff stays below it (thresholds
`≤ K < finitePart ξ`). -/
theorem extVisReplace_lt_cutoff {ξ : Ordinal.{0}} {K k i : ℕ} (hξ : K < finitePart ξ) (hk : k ≤ K)
    (hi : i ≤ k) {a : ExtOrd} (ha : a < ofOrd ξ) : extVisibilityReplace a k i < ofOrd ξ := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
  · rw [extVisibilityReplace_bot]; exact bot_lt_ofOrd _
  · exact absurd ha (not_lt.mpr le_top)
  · rw [extVisibilityReplace_ofOrd, ofOrd_lt_ofOrd]
    have hα := ofOrd_lt_ofOrd.mp ha
    unfold visibilityReplace
    split_ifs with hfp
    · unfold ordinalReplace
      rcases lt_or_eq_of_le (limitPart_mono hα.le) with hlt | heq
      · have h1 : limitPart (limitPart α + ↑i) < limitPart ξ := by
          rw [limitPart_limitPart_add_nat]; exact hlt
        exact lt_of_lt_of_le (lt_limitPart_of_limitPart_lt h1) (limitPart_le ξ)
      · rw [heq]
        calc limitPart ξ + (i : Ordinal) < limitPart ξ + (finitePart ξ : Ordinal) :=
              add_lt_add_right (Nat.cast_lt.mpr (lt_of_le_of_lt (hi.trans hk) hξ) :
                ((i : ℕ) : Ordinal) < (finitePart ξ : ℕ)) _
          _ = ξ := decomposition ξ
    · exact hα

/-- Visibility replacement above a cutoff stays above it (thresholds `≤ finitePart ξ`). -/
theorem extVisReplace_ge_cutoff {ξ : Ordinal.{0}} {k i : ℕ} (hk : k ≤ finitePart ξ) {a : ExtOrd}
    (ha : ofOrd ξ ≤ a) : ofOrd ξ ≤ extVisibilityReplace a k i := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
  · exact absurd ha (not_ofOrd_le_bot _)
  · rw [extVisibilityReplace_top]; exact le_top
  · rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
    rcases lt_or_eq_of_le (ofOrd_le_ofOrd.mp ha) with hlt | heq
    · exact (visReplace_gt_of_gt hk hlt).le
    · rw [← heq, visReplace_cutoff hk]

theorem limitPart_visibilityReplace (α : Ordinal.{0}) (k i : ℕ) :
    limitPart (visibilityReplace α k i) = limitPart α := by
  unfold visibilityReplace
  split_ifs
  · exact limitPart_limitPart_add_nat α i
  · rfl

/-! ## Splices of the shifter -/

open Classical in
/-- The shifter raised to at least `c` on the nonbottom fibre above the cutoff `ξ`. -/
noncomputable def raiseShifter (σ : ExtOrd → ExtOrd) (ξ : Ordinal.{0}) (c : ExtOrd) :
    ExtOrd → ExtOrd :=
  fun a => if ofOrd ξ ≤ a ∧ σ a ≠ ⊥ then max (σ a) c else σ a

theorem raiseShifter_of_lt {σ : ExtOrd → ExtOrd} {ξ : Ordinal.{0}} {c a : ExtOrd}
    (h : a < ofOrd ξ) : raiseShifter σ ξ c a = σ a := by
  classical
  unfold raiseShifter
  rw [ite_eq_right]
  rintro ⟨h1, -⟩
  exact absurd h (not_lt.mpr h1)

theorem raiseShifter_of_bot {σ : ExtOrd → ExtOrd} {ξ : Ordinal.{0}} {c a : ExtOrd}
    (h : σ a = ⊥) : raiseShifter σ ξ c a = ⊥ := by
  classical
  unfold raiseShifter
  rw [ite_eq_right, h]
  rintro ⟨-, h2⟩
  exact h2 h

theorem raiseShifter_of_ge {σ : ExtOrd → ExtOrd} {ξ : Ordinal.{0}} {c a : ExtOrd}
    (h1 : ofOrd ξ ≤ a) (h2 : σ a ≠ ⊥) : raiseShifter σ ξ c a = max (σ a) c := by
  classical
  unfold raiseShifter
  rw [ite_eq_left ⟨h1, h2⟩]

theorem le_raiseShifter (σ : ExtOrd → ExtOrd) (ξ : Ordinal.{0}) (c a : ExtOrd) :
    σ a ≤ raiseShifter σ ξ c a := by
  classical
  unfold raiseShifter
  split_ifs
  · exact le_max_left _ _
  · exact le_rfl

/-- **Raising the shifter above a cutoff** preserves the witness clauses: for thresholds `≤ K` the
orbit of a label stays on its side of the cutoff and the nonbottom fibre is preserved, and
replacement commutes with `max`; for thresholds above `K` the guard `σ a ≤ ⊥` never meets a
raised value. -/
theorem Witness.raise {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd} (hw : Witness g σ) (K : ℕ)
    (hgK : ∀ k, K < k → g k = ⊥) {ξ : Ordinal.{0}} (hξ : K < finitePart ξ) {c : ExtOrd}
    (hc : extVisibilityReplace c K K = c) : Witness g (raiseShifter σ ξ c) where
  anti := hw.anti
  vis := hw.vis
  bot := by rw [raiseShifter_of_lt (bot_lt_ofOrd ξ)]; exact hw.bot
  mono := by
    intro a b hab
    by_cases hσa : σ a = ⊥
    · rw [raiseShifter_of_bot hσa]; exact bot_le
    have hσb : σ b ≠ ⊥ := fun h => hσa (le_bot_iff.mp (h ▸ hw.mono hab))
    by_cases ha : ofOrd ξ ≤ a
    · rw [raiseShifter_of_ge ha hσa, raiseShifter_of_ge (ha.trans hab) hσb]
      exact max_le_max (hw.mono hab) le_rfl
    · rw [not_le] at ha
      rw [raiseShifter_of_lt ha]
      exact (hw.mono hab).trans (le_raiseShifter σ ξ c b)
  clause5 := by
    intro α k hguard i hi
    by_cases hk : k ≤ K
    · by_cases hσ : σ α = ⊥
      · have h5 := hw.clause5 α k (by rw [hσ]; exact bot_le) i hi
        rw [hσ, extVisibilityReplace_bot] at h5
        rw [raiseShifter_of_bot hσ, raiseShifter_of_bot h5, extVisibilityReplace_bot]
      · by_cases hα : ofOrd ξ ≤ α
        · rw [raiseShifter_of_ge hα hσ] at hguard ⊢
          have hg : σ α ≤ g k := (le_max_left _ _).trans hguard
          have h5 := hw.clause5 α k hg i hi
          have hne : σ (extVisibilityReplace α k i) ≠ ⊥ := by
            rw [h5]; exact extVisibilityReplace_ne_bot hσ k i
          rw [raiseShifter_of_ge (extVisReplace_ge_cutoff (hk.trans hξ.le) hα) hne, h5,
            extVisibilityReplace_max _ _ hi,
            extVisReplace_eq_self_of_selfVis (extVisReplace_self_of_le hc hk) i]
        · rw [not_le] at hα
          rw [raiseShifter_of_lt hα] at hguard ⊢
          rw [raiseShifter_of_lt (extVisReplace_lt_cutoff hξ hk hi hα)]
          exact hw.clause5 α k hguard i hi
    · rw [not_le] at hk
      rw [hgK k hk] at hguard
      have hbot : raiseShifter σ ξ c α = ⊥ := le_bot_iff.mp hguard
      have hσ : σ α = ⊥ := le_bot_iff.mp (hbot ▸ le_raiseShifter σ ξ c α)
      have h5 := hw.clause5 α k (by rw [hσ]; exact bot_le) i hi
      rw [hσ, extVisibilityReplace_bot] at h5
      rw [hbot, raiseShifter_of_bot h5, extVisibilityReplace_bot]

/-- Membership in the tail `{α ≥ ξ}` of the block of `ξ`. -/
def InTail (ξ : Ordinal.{0}) (a : ExtOrd) : Prop :=
  ∃ β : Ordinal.{0}, a = ofOrd β ∧ ξ ≤ β ∧ limitPart β = limitPart ξ

open Classical in
/-- The shifter lowered to at most `c` on the tail of the block of `ξ`. -/
noncomputable def lowerShifter (σ : ExtOrd → ExtOrd) (ξ : Ordinal.{0}) (c : ExtOrd) :
    ExtOrd → ExtOrd :=
  fun a => if InTail ξ a then min (σ a) c else σ a

theorem lowerShifter_of_mem {σ : ExtOrd → ExtOrd} {ξ : Ordinal.{0}} {c a : ExtOrd}
    (h : InTail ξ a) :
    lowerShifter σ ξ c a = min (σ a) c := by
  classical
  unfold lowerShifter; rw [ite_eq_left h]
theorem lowerShifter_of_not_mem {σ : ExtOrd → ExtOrd} {ξ : Ordinal.{0}} {c a : ExtOrd}
    (h : ¬ InTail ξ a) : lowerShifter σ ξ c a = σ a := by
  classical
  unfold lowerShifter; rw [ite_eq_right h]
theorem lowerShifter_le (σ : ExtOrd → ExtOrd) (ξ : Ordinal.{0}) (c a : ExtOrd) :
    lowerShifter σ ξ c a ≤ σ a := by
  classical
  unfold lowerShifter; split_ifs
  · exact min_le_left _ _
  · exact le_rfl

theorem not_inTail_of_lt {ξ : Ordinal.{0}} {a : ExtOrd} (h : a < ofOrd ξ) : ¬ InTail ξ a := by
  rintro ⟨β, rfl, hβ, -⟩
  exact absurd (ofOrd_lt_ofOrd.mp h) (not_lt.mpr hβ)
theorem not_inTail_bot (ξ : Ordinal.{0}) : ¬ InTail ξ ⊥ := not_inTail_of_lt (bot_lt_ofOrd ξ)
theorem not_inTail_top (ξ : Ordinal.{0}) : ¬ InTail ξ ⊤ := by
  rintro ⟨β, h, -, -⟩
  exact absurd h.symm (ofOrd_ne_top β)
theorem InTail.ge {ξ : Ordinal.{0}} {a : ExtOrd} (h : InTail ξ a) : ofOrd ξ ≤ a := by
  obtain ⟨β, rfl, hβ, -⟩ := h
  exact ofOrd_le_ofOrd.mpr hβ

/-- Visibility replacement keeps a label's tail membership, in both directions. -/
theorem inTail_extVisReplace_iff {ξ : Ordinal.{0}} {K k i : ℕ} (hξ : K < finitePart ξ) (hk : k ≤ K)
    (hi : i ≤ k) (a : ExtOrd) : InTail ξ (extVisibilityReplace a k i) ↔ InTail ξ a := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
  · rw [extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top]
  · rw [extVisibilityReplace_ofOrd]
    constructor
    · rintro ⟨β, hβ, h1, h2⟩
      have hβ' : visibilityReplace α k i = β := ofOrd_inj.mp hβ
      subst hβ'
      rw [limitPart_visibilityReplace] at h2
      refine ⟨α, rfl, ?_, h2⟩
      by_contra hlt
      rw [not_le] at hlt
      exact absurd (ofOrd_lt_ofOrd.mp (extVisReplace_lt_cutoff hξ hk hi (ofOrd_lt_ofOrd.mpr hlt)))
        (not_lt.mpr h1)
    · rintro ⟨β, hβ, h1, h2⟩
      have hβ' : α = β := ofOrd_inj.mp hβ
      subst hβ'
      refine ⟨visibilityReplace α k i, rfl, ?_, by rw [limitPart_visibilityReplace]; exact h2⟩
      exact ofOrd_le_ofOrd.mp (extVisReplace_ge_cutoff (hk.trans hξ.le) (ofOrd_le_ofOrd.mpr h1))

/-- A label below the block of `ξ`'s tail, but in that block, is below `ξ`. -/
theorem lt_of_not_inTail {ξ β : Ordinal.{0}} (hβ : limitPart β = limitPart ξ)
    (h : ¬ InTail ξ (ofOrd β)) : β < ξ := by
  by_contra hle
  rw [not_lt] at hle
  exact h ⟨β, rfl, hle, hβ⟩

/-- **Lowering the shifter on a block tail** preserves the witness clauses, when the shifter is
already at most `c` below the cutoff. -/
theorem Witness.lower {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd} (hw : Witness g σ) (K : ℕ)
    (hgK : ∀ k, K < k → g k = ⊥) {ξ : Ordinal.{0}} (hξ : K < finitePart ξ) {c : ExtOrd}
    (hc : extVisibilityReplace c K K = c) (hleft : ∀ a, a < ofOrd ξ → σ a ≤ c) :
    Witness g (lowerShifter σ ξ c) where
  anti := hw.anti
  vis := hw.vis
  bot := by rw [lowerShifter_of_not_mem (not_inTail_bot ξ)]; exact hw.bot
  mono := by
    intro a b hab
    by_cases ha : InTail ξ a
    · rw [lowerShifter_of_mem ha]
      by_cases hb : InTail ξ b
      · rw [lowerShifter_of_mem hb]; exact min_le_min_right _ (hw.mono hab)
      · rw [lowerShifter_of_not_mem hb]; exact (min_le_left _ _).trans (hw.mono hab)
    · rw [lowerShifter_of_not_mem ha]
      by_cases hb : InTail ξ b
      · rw [lowerShifter_of_mem hb]
        refine le_min (hw.mono hab) (hleft a ?_)
        -- `a` is not in the tail but lies below `b`, which is in the block of `ξ`
        obtain ⟨β, rfl, hβ, hlp⟩ := hb
        rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
        · exact bot_lt_ofOrd ξ
        · exact absurd (top_le_iff.mp hab) (ofOrd_ne_top β)
        · rw [ofOrd_lt_ofOrd]
          have hαβ := ofOrd_le_ofOrd.mp hab
          by_contra hge
          rw [not_lt] at hge
          apply ha
          refine ⟨α, rfl, hge, le_antisymm ?_ (limitPart_mono hge)⟩
          rw [← hlp]; exact limitPart_mono hαβ
      · rw [lowerShifter_of_not_mem hb]; exact hw.mono hab
  clause5 := by
    intro α k hguard i hi
    by_cases hk : k ≤ K
    · by_cases hα : InTail ξ α
      · -- the tail is fixed by replacement at thresholds `≤ K`
        have hfix : extVisibilityReplace α k i = α := by
          obtain ⟨β, rfl, hβ, hlp⟩ := hα
          rw [extVisibilityReplace_ofOrd]
          congr 1
          unfold visibilityReplace
          rw [ite_eq_right]
          rw [not_lt]
          have : finitePart ξ ≤ finitePart β := by
            have : limitPart ξ + (finitePart ξ : Ordinal) ≤ limitPart ξ + finitePart β := by
              calc limitPart ξ + (finitePart ξ : Ordinal) = ξ := decomposition ξ
                _ ≤ β := hβ
                _ = limitPart β + finitePart β := (decomposition β).symm
                _ = limitPart ξ + finitePart β := by rw [hlp]
            exact_mod_cast (add_le_add_iff_left _).mp this
          omega
        rw [hfix]
        rw [lowerShifter_of_mem hα] at hguard ⊢
        rcases le_total (σ α) c with hσc | hσc
        · rw [min_eq_left hσc] at hguard ⊢
          have h5 := hw.clause5 α k hguard i hi
          rw [hfix] at h5
          exact h5
        · rw [min_eq_right hσc]
          exact (extVisReplace_eq_self_of_selfVis (extVisReplace_self_of_le hc hk) i).symm
      · rw [lowerShifter_of_not_mem hα] at hguard ⊢
        rw [lowerShifter_of_not_mem (fun h => hα ((inTail_extVisReplace_iff hξ hk hi α).mp h))]
        exact hw.clause5 α k hguard i hi
    · rw [not_le] at hk
      rw [hgK k hk] at hguard
      have hbot : lowerShifter σ ξ c α = ⊥ := le_bot_iff.mp hguard
      rw [hbot, extVisibilityReplace_bot]
      apply le_bot_iff.mp
      by_cases hσ : σ α = ⊥
      · have h5 := hw.clause5 α k (by rw [hσ]; exact bot_le) i hi
        rw [hσ, extVisibilityReplace_bot] at h5
        exact (lowerShifter_le σ ξ c _).trans (le_of_eq h5)
      · -- the lowered value is `⊥` only through `c = ⊥`, on the tail
        by_cases hα : InTail ξ α
        · rw [lowerShifter_of_mem hα] at hbot
          have hc0 : c = ⊥ := by
            rcases le_total (σ α) c with h | h
            · rw [min_eq_left h] at hbot; exact absurd hbot hσ
            · rw [min_eq_right h] at hbot; exact hbot
          obtain ⟨β, rfl, hβ, hlp⟩ := hα
          by_cases hb : InTail ξ (extVisibilityReplace (ofOrd β) k i)
          · rw [lowerShifter_of_mem hb, hc0]; exact min_le_right _ _
          · rw [lowerShifter_of_not_mem hb]
            rw [extVisibilityReplace_ofOrd] at hb ⊢
            have hlt : visibilityReplace β k i < ξ :=
              lt_of_not_inTail (by rw [limitPart_visibilityReplace]; exact hlp) hb
            rw [← hc0]
            exact hleft _ (ofOrd_lt_ofOrd.mpr hlt)
        · rw [lowerShifter_of_not_mem hα] at hbot
          exact absurd hbot hσ

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.FaceExtA
section _Consolidated_002

/-! # The A-face obligation of the two-context glue

**Result** (`faceExtA'`): the A-face obligation `FaceExtA'` holds; hence the glued four-point
domain is legal conditional on the B-face obligation alone (`semSchemeGlue_of_B`).

**Constraints extracted before choosing the free value.**  From `p` respecting input A,
`p a₁ ≤ p a₂ ≤ p H₀, p s₀`; from `q` respecting the three-cell family,
`q a₁ ≤ q a₂ ≤ q b₁ ≤ q H₀, q s₀` — all by the antitone probe at a cell whose row value is the
controller's diagonal (`probe_diag₀`, `probe_diag₂`), using the mixed rows: `meet₃ t₀ t₁ = γ₀`
(the decoder depends on its cap only through its overflow value, `shift_min_cap`), so `a₂` reads
`ω+4` at `b₁` and `b₁` reads `ω+4` at `a₂`, `ω+3` at `a₁`.

**The free value** `x = q' b₁`, separated by role:
* preservation of input A's face: `ext₀ p x` is `p` on the image (`ext₀_emb`);
* agreement modulo `γ`: `x = p a₂` if `γ ≤ p a₂` or `q b₁ ≤ p a₂`; `x = q b₁` if `q b₁ ≤ γ`;
  `x = γ` otherwise;
* transformation witnesses: at input A's cells, `p`'s own transformation reindexed, `b₁` sent to
  the controller (`ext₀_locality_emb`); at `b₁`: source collapse of `a₂`'s transformation
  (`x = p a₂`), `q`'s own transformation (`x = q b₁`), or `q`'s transformation capped at `γ`.

No classification of respecting labellings is used.  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-! ## Stage 2: the mixed rows and the constraints they impose -/

section Rows

/-- The decoder's dependence on its cap is only through the overflow value. -/
theorem shift_min_cap {l : ℕ} {S : Finset Ordinal.{0}} {γ γ' : ExtOrd} (hle : γ ≤ γ') (x : ExtOrd) :
    min (shift l S γ x) γ = min (shift l S γ' x) γ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [shift_bot, shift_bot]
  · rw [shift_top, shift_top, min_self, min_eq_right hle]
  · rw [shift_ofOrd, shift_ofOrd]
    split_ifs
    · rw [min_self, min_eq_right hle]
    · rfl

theorem γ₀_le_γ₁ : γ₀ ≤ γ₁ := by
  unfold γ₀ γ₁
  rw [ofOrd_le_ofOrd]
  by_contra h
  rw [not_le] at h
  have := blockIdx_mono h.le
  rw [blockIdx_mul_add, blockIdx_mul_add] at this
  exact absurd (Nat.cast_le.mp this) (by decide)

/-- **The two bases agree up to input A's cap**: same proper row, same witnesses, and the decoders
differ only in their overflow value. -/
theorem agree₃_t₀_t₁ : agree₃ st₀ t₀ t₁ γ₀ := by
  refine ⟨fun c _ => rfl, fun H => ?_, fun s => ?_⟩
  · change min (shift 1 (valuesAt Prop3.gradeP t₀.F 1) γ₀
      (meet₁ (witness1 st₀.hT t₀.F (t₀.orderly st₀)) H)) γ₀ =
      min (shift 1 (valuesAt Prop3.gradeP t₀.F 1) γ₁
        (meet₁ (witness1 st₀.hT t₀.F (t₀.orderly st₀)) H)) γ₀
    exact shift_min_cap γ₀_le_γ₁ _
  · change min (shift 2 (valuesAt Prop3.gradeP t₀.F 2) γ₀ (meet₂ st₀ (t₀.wit2 st₀) s)) γ₀ =
      min (shift 2 (valuesAt Prop3.gradeP t₀.F 2) γ₁ (meet₂ st₀ (t₀.wit2 st₀) s)) γ₀
    exact shift_min_cap γ₀_le_γ₁ _

theorem meet₃_t₀_t₁ : meet₃ st₀ t₀ t₁ = γ₀ := by
  apply le_antisymm
  · exact (meet₃_le st₀ t₀ t₁).trans (min_le_left _ _)
  · apply le_meet₃ st₀
    rw [mem_agreeSet₃ st₀]
    exact ⟨γ₀_mem, le_min le_rfl γ₀_le_γ₁, γ₀_vis, agree₃_t₀_t₁⟩

theorem meet₃_t₁_t₀ : meet₃ st₀ t₁ t₀ = γ₀ := by rw [meet₃_comm, meet₃_t₀_t₁]

/-- The cells of the three-cell family, as `X`-values. -/
noncomputable abbrev a₁X : family₂.X := .inr (.inr (.inr ⟨a₁, Finset.mem_insert_self _ _⟩))
noncomputable abbrev a₂X : family₂.X :=
  .inr (.inr (.inr ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)⟩))
noncomputable abbrev b₁X : family₂.X := .inr (.inr (.inr ⟨b₁,
  Finset.mem_insert_of_mem (Finset.mem_insert_of_mem (Finset.mem_singleton_self _))⟩))
noncomputable abbrev H₀X : family₂.X := .inr (.inl ⟨H₀c, Finset.mem_insert_self _ _⟩)
noncomputable abbrev s₀X : family₂.X := .inr (.inr (.inl ⟨s₀c, Finset.mem_singleton_self _⟩))

/-- Every level-one cell of the three-cell family is `H₀X`, every level-two cell is `s₀X`. -/
theorem eq_H₀X (H : ↥family₂.S₁) : (.inr (.inl H) : family₂.X) = H₀X := by
  have e : H = ⟨H₀c, Finset.mem_insert_self _ _⟩ := Subtype.ext (family₂_S₁ H.1 H.2)
  rw [e]
theorem eq_s₀X (s : ↥family₂.S₂) : (.inr (.inr (.inl s)) : family₂.X) = s₀X := by
  have e : s = ⟨s₀c, Finset.mem_singleton_self _⟩ := Subtype.ext (Finset.mem_singleton.mp s.2)
  rw [e]

/-- **The level-three rows at the witnesses**: each cell reads its cap. -/
theorem rowX_a₁_H : family₂.rowX a₁X H₀X = η₁ := by
  rw [Family.rowX_a_H]
  change min (t₀.rho1 st₀ (witness1 st₀.hT t₀.F (t₀.orderly st₀))) η₁ = η₁
  rw [Core3.rho1_wit1]
  exact min_eq_right η₁_le_γ₀
theorem rowX_a₂_H : family₂.rowX a₂X H₀X = γ₀ := by
  rw [Family.rowX_a_H]
  change min (t₀.rho1 st₀ (witness1 st₀.hT t₀.F (t₀.orderly st₀))) γ₀ = γ₀
  rw [Core3.rho1_wit1]
  change min γ₀ γ₀ = γ₀
  exact min_self _
theorem rowX_b₁_H : family₂.rowX b₁X H₀X = γ₁ := by
  rw [Family.rowX_a_H]
  change min (t₁.rho1 st₀ (witness1 st₀.hT t₁.F (t₁.orderly st₀))) γ₁ = γ₁
  rw [Core3.rho1_wit1]
  change min γ₁ γ₁ = γ₁
  exact min_self _
theorem rowX_a₁_s : family₂.rowX a₁X s₀X = η₁ := by
  rw [Family.rowX_a_s]
  exact CappedCore3.rho2_wit2C st₀ a₁
theorem rowX_a₂_s : family₂.rowX a₂X s₀X = γ₀ := by
  rw [Family.rowX_a_s]
  exact CappedCore3.rho2_wit2C st₀ a₂
theorem rowX_b₁_s : family₂.rowX b₁X s₀X = γ₁ := by
  rw [Family.rowX_a_s]
  exact CappedCore3.rho2_wit2C st₀ b₁

/-- **The level-three rows at the level-three cells.** -/
theorem rowX_a₁_a₁ : family₂.rowX a₁X a₁X = η₁ := by
  rw [Family.rowX_a_a]
  change min (meet₃ st₀ t₀ t₀) (min η₁ η₁) = η₁
  rw [CappedCore3.meet₃_self', min_self]
  exact min_eq_right η₁_le_γ₀
theorem rowX_a₁_a₂ : family₂.rowX a₁X a₂X = η₁ := by
  rw [Family.rowX_a_a]
  change min (meet₃ st₀ t₀ t₀) (min η₁ γ₀) = η₁
  rw [CappedCore3.meet₃_self', min_eq_left η₁_le_γ₀]
  exact min_eq_right η₁_le_γ₀
theorem rowX_a₁_b₁ : family₂.rowX a₁X b₁X = η₁ := by
  rw [Family.rowX_a_a]
  change min (meet₃ st₀ t₀ t₁) (min η₁ γ₁) = η₁
  rw [meet₃_t₀_t₁, min_eq_left (η₁_le_γ₀.trans γ₀_le_γ₁)]
  exact min_eq_right η₁_le_γ₀
theorem rowX_a₂_a₁ : family₂.rowX a₂X a₁X = η₁ := by
  rw [Family.rowX_a_a]
  change min (meet₃ st₀ t₀ t₀) (min γ₀ η₁) = η₁
  rw [CappedCore3.meet₃_self', min_eq_right η₁_le_γ₀]
  exact min_eq_right η₁_le_γ₀
theorem rowX_a₂_a₂ : family₂.rowX a₂X a₂X = γ₀ := by
  rw [Family.rowX_a_a]
  change min (meet₃ st₀ t₀ t₀) (min γ₀ γ₀) = γ₀
  rw [CappedCore3.meet₃_self', min_self]
  change min γ₀ γ₀ = γ₀
  exact min_self _
theorem rowX_a₂_b₁ : family₂.rowX a₂X b₁X = γ₀ := by
  rw [Family.rowX_a_a]
  change min (meet₃ st₀ t₀ t₁) (min γ₀ γ₁) = γ₀
  rw [meet₃_t₀_t₁, min_eq_left γ₀_le_γ₁, min_self]
theorem rowX_b₁_a₁ : family₂.rowX b₁X a₁X = η₁ := by
  rw [Family.rowX_a_a]
  change min (meet₃ st₀ t₁ t₀) (min γ₁ η₁) = η₁
  rw [meet₃_t₁_t₀, min_eq_right (η₁_le_γ₀.trans γ₀_le_γ₁)]
  exact min_eq_right η₁_le_γ₀
theorem rowX_b₁_a₂ : family₂.rowX b₁X a₂X = γ₀ := by
  rw [Family.rowX_a_a]
  change min (meet₃ st₀ t₁ t₀) (min γ₁ γ₀) = γ₀
  rw [meet₃_t₁_t₀, min_eq_right γ₀_le_γ₁, min_self]
theorem rowX_b₁_b₁ : family₂.rowX b₁X b₁X = γ₁ := by
  rw [Family.rowX_a_a]
  change min (meet₃ st₀ t₁ t₁) (min γ₁ γ₁) = γ₁
  rw [CappedCore3.meet₃_self', min_self]
  change min γ₁ γ₁ = γ₁
  exact min_self _

/-- Every row of the three-cell family reads input A's cap or less at every cell except the
level-three cells with a larger cap; the **collapse condition** for the two level-three rows. -/
theorem rowX_b₁_collapse (y : family₂.X) : min (family₂.rowX b₁X y) γ₀ = family₂.rowX a₂X y := by
  rcases y with c | H | s | a
  · rw [Family.rowX_a_inl, Family.rowX_a_inl]
    change min (min (t₀.F c) γ₁) γ₀ = min (t₀.F c) γ₀
    rw [min_assoc, min_eq_right γ₀_le_γ₁]
  · rw [eq_H₀X, rowX_b₁_H, rowX_a₂_H]; exact min_eq_right γ₀_le_γ₁
  · rw [eq_s₀X, rowX_b₁_s, rowX_a₂_s]; exact min_eq_right γ₀_le_γ₁
  · have ha : a.1 ∈ ({a₁, a₂, b₁} : Finset (CappedCore3 Prop3.gradeP T₀)) := a.2
    rcases Finset.mem_insert.mp ha with h | h
    · have e : a = ⟨a₁, Finset.mem_insert_self _ _⟩ := Subtype.ext h
      rw [e]
      change min (family₂.rowX b₁X a₁X) γ₀ = family₂.rowX a₂X a₁X
      rw [rowX_b₁_a₁, rowX_a₂_a₁]
      exact min_eq_left η₁_le_γ₀
    rcases Finset.mem_insert.mp h with h | h
    · have e : a = ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)⟩ := Subtype.ext h
      rw [e]
      change min (family₂.rowX b₁X a₂X) γ₀ = family₂.rowX a₂X a₂X
      rw [rowX_b₁_a₂, rowX_a₂_a₂]
      exact min_self _
    · have e : a = ⟨b₁, Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
        (Finset.mem_singleton_self _))⟩ := Subtype.ext (Finset.mem_singleton.mp h)
      rw [e]
      change min (family₂.rowX b₁X b₁X) γ₀ = family₂.rowX a₂X b₁X
      rw [rowX_b₁_b₁, rowX_a₂_b₁]
      exact min_eq_right γ₀_le_γ₁

end Rows

/-! ## Stage 3: the extension by one value -/

section Extension

/-- Every cell of a three-point family lies below `(univ, 3)`. -/
theorem le_top₀ (d : Cell C₀) : GradedLe (C₀.cell d) (Finset.univ, 3) :=
  ⟨Finset.subset_univ _, (C₀.grade_le_card_scope d).trans
    ((Finset.card_le_univ _).trans (by simp : Fintype.card (Fin 3) ≤ 3))⟩
theorem le_top₂ (d : Cell C₂) : GradedLe (C₂.cell d) (Finset.univ, 3) :=
  ⟨Finset.subset_univ _, (C₂.grade_le_card_scope d).trans
    ((Finset.card_le_univ _).trans (by simp : Fintype.card (Fin 3) ≤ 3))⟩

noncomputable abbrev cell₀ (x : family₀.X) : C₀.below (Finset.univ, 3) := ⟨family₀.e x, le_top₀ _⟩
noncomputable abbrev cell₂ (x : family₂.X) : C₂.below (Finset.univ, 3) := ⟨family₂.e x, le_top₂ _⟩

noncomputable abbrev a₁X₀ : family₀.X := .inr (.inr (.inr ⟨a₁, Finset.mem_insert_self _ _⟩))
noncomputable abbrev a₂X₀ : family₀.X :=
  .inr (.inr (.inr ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩))
noncomputable abbrev H₀X₀ : family₀.X := .inr (.inl ⟨H₀c, Finset.mem_insert_self _ _⟩)
noncomputable abbrev s₀X₀ : family₀.X := .inr (.inr (.inl ⟨s₀c, Finset.mem_singleton_self _⟩))

theorem embX₀_a₁ : embX₀ a₁X₀ = a₁X := rfl
theorem embX₀_a₂ : embX₀ a₂X₀ = a₂X := rfl
theorem embX₀_H₀ : embX₀ H₀X₀ = H₀X := rfl
theorem embX₀_s₀ : embX₀ s₀X₀ = s₀X := rfl

theorem embBelow₀_cell₀ (y : family₀.X) : embBelow₀ (cell₀ y) = cell₂ (embX₀ y) := by
  apply Subtype.ext
  change family₂.e (embX₀ (family₀.e.symm (family₀.e y))) = family₂.e (embX₀ y)
  rw [Equiv.symm_apply_apply]

/-- Rows of input A's family, read at two of its cells. -/
theorem rowX₀_eq (x y : family₀.X) : family₀.rowX x y = family₂.rowX (embX₀ x) (embX₀ y) :=
  (rowX_embX₀ x y).symm

/-- **Antitone probe, in a family**: a cell whose row value at the controller is the controller's
diagonal, of grade at most the controller's, is labelled at least the controller. -/
theorem probe_diag₀ {p : C₀.below (Finset.univ, 3) → ExtOrd}
    (hp : RespectsSemanticsBelow family₀.rows (Finset.univ, 3) p) (x y : family₀.X)
    (hs : (family₀.cellX y).1 ⊆ (family₀.cellX x).1)
    (hgr : (family₀.cellX y).2 ≤ (family₀.cellX x).2)
    (hrow : family₀.rowX x y = family₀.rowX x x) : p (cell₀ x) ≤ p (cell₀ y) := by
  have hle : GradedLe (family₀.scheme.cell (family₀.e y)) (family₀.scheme.cell (family₀.e x)) := by
    rw [Family.cell_e, Family.cell_e]; exact ⟨hs, hgr⟩
  have h := hp.ge_of_row_eq_diag (cell₀ x) ⟨family₀.e y, hle⟩ ?_ ?_
  · exact h
  · change family₀.rowX (family₀.e.symm (family₀.e x)) (family₀.e.symm (family₀.e y)) =
      family₀.rowX (family₀.e.symm (family₀.e x)) (family₀.e.symm (family₀.e x))
    rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply, hrow]
  · change (family₀.scheme.cell (family₀.e y)).2 ≤ (family₀.scheme.cell (family₀.e x)).2
    rw [Family.cell_e, Family.cell_e]; exact hgr

theorem probe_diag₂ {q : C₂.below (Finset.univ, 3) → ExtOrd}
    (hq : RespectsSemanticsBelow family₂.rows (Finset.univ, 3) q) (x y : family₂.X)
    (hs : (family₂.cellX y).1 ⊆ (family₂.cellX x).1)
    (hgr : (family₂.cellX y).2 ≤ (family₂.cellX x).2)
    (hrow : family₂.rowX x y = family₂.rowX x x) : q (cell₂ x) ≤ q (cell₂ y) := by
  have hle : GradedLe (family₂.scheme.cell (family₂.e y)) (family₂.scheme.cell (family₂.e x)) := by
    rw [Family.cell_e, Family.cell_e]; exact ⟨hs, hgr⟩
  have h := hq.ge_of_row_eq_diag (cell₂ x) ⟨family₂.e y, hle⟩ ?_ ?_
  · exact h
  · change family₂.rowX (family₂.e.symm (family₂.e x)) (family₂.e.symm (family₂.e y)) =
      family₂.rowX (family₂.e.symm (family₂.e x)) (family₂.e.symm (family₂.e x))
    rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply, hrow]
  · change (family₂.scheme.cell (family₂.e y)).2 ≤ (family₂.scheme.cell (family₂.e x)).2
    rw [Family.cell_e, Family.cell_e]; exact hgr

/-- **The constraints on input A's labelling `p`**: `p a₁ ≤ p a₂ ≤ p H₀, p s₀`. -/
theorem p_a₁_le_a₂ {p : C₀.below (Finset.univ, 3) → ExtOrd}
    (hp : RespectsSemanticsBelow family₀.rows (Finset.univ, 3) p) :
    p (cell₀ a₁X₀) ≤ p (cell₀ a₂X₀) :=
  probe_diag₀ hp a₁X₀ a₂X₀ (Finset.Subset.refl _) le_rfl
    (by rw [rowX₀_eq, rowX₀_eq, embX₀_a₁, embX₀_a₂, rowX_a₁_a₂, rowX_a₁_a₁])
theorem p_a₂_le_H {p : C₀.below (Finset.univ, 3) → ExtOrd}
    (hp : RespectsSemanticsBelow family₀.rows (Finset.univ, 3) p) :
    p (cell₀ a₂X₀) ≤ p (cell₀ H₀X₀) :=
  probe_diag₀ hp a₂X₀ H₀X₀ (Finset.Subset.refl _) (by change (1 : ℕ) ≤ 3; decide)
    (by rw [rowX₀_eq, rowX₀_eq, embX₀_a₂, embX₀_H₀, rowX_a₂_H, rowX_a₂_a₂])
theorem p_a₂_le_s {p : C₀.below (Finset.univ, 3) → ExtOrd}
    (hp : RespectsSemanticsBelow family₀.rows (Finset.univ, 3) p) :
    p (cell₀ a₂X₀) ≤ p (cell₀ s₀X₀) :=
  probe_diag₀ hp a₂X₀ s₀X₀ (Finset.Subset.refl _) (by change (2 : ℕ) ≤ 3; decide)
    (by rw [rowX₀_eq, rowX₀_eq, embX₀_a₂, embX₀_s₀, rowX_a₂_s, rowX_a₂_a₂])

/-- **The constraints on the three-cell labelling `q`**: `q a₁ ≤ q a₂ ≤ q b₁ ≤ q H₀, q s₀`. -/
theorem q_a₂_le_b₁ {q : C₂.below (Finset.univ, 3) → ExtOrd}
    (hq : RespectsSemanticsBelow family₂.rows (Finset.univ, 3) q) :
    q (cell₂ a₂X) ≤ q (cell₂ b₁X) :=
  probe_diag₂ hq a₂X b₁X (Finset.Subset.refl _) le_rfl (by rw [rowX_a₂_b₁, rowX_a₂_a₂])
theorem q_a₁_le_a₂ {q : C₂.below (Finset.univ, 3) → ExtOrd}
    (hq : RespectsSemanticsBelow family₂.rows (Finset.univ, 3) q) :
    q (cell₂ a₁X) ≤ q (cell₂ a₂X) :=
  probe_diag₂ hq a₁X a₂X (Finset.Subset.refl _) le_rfl (by rw [rowX_a₁_a₂, rowX_a₁_a₁])
theorem q_b₁_le_H {q : C₂.below (Finset.univ, 3) → ExtOrd}
    (hq : RespectsSemanticsBelow family₂.rows (Finset.univ, 3) q) :
    q (cell₂ b₁X) ≤ q (cell₂ H₀X) :=
  probe_diag₂ hq b₁X H₀X (Finset.Subset.refl _) (by change (1 : ℕ) ≤ 3; decide)
    (by rw [rowX_b₁_H, rowX_b₁_b₁])
theorem q_b₁_le_s {q : C₂.below (Finset.univ, 3) → ExtOrd}
    (hq : RespectsSemanticsBelow family₂.rows (Finset.univ, 3) q) :
    q (cell₂ b₁X) ≤ q (cell₂ s₀X) :=
  probe_diag₂ hq b₁X s₀X (Finset.Subset.refl _) (by change (2 : ℕ) ≤ 3; decide)
    (by rw [rowX_b₁_s, rowX_b₁_b₁])

/-! ### The extension by one value at `b₁` -/

theorem a₁_ne_b₁ : a₁ ≠ b₁ := fun h => η₁_ne_γ₁ (congrArg CappedCore3.η h)
theorem a₂_ne_b₁ : a₂ ≠ b₁ := fun h => γ₁_ne_γ₀ (congrArg CappedCore3.η h).symm

/-- The image of input A's cells misses exactly `b₁`. -/
theorem not_emb₀_b₁ (i : Cell C₀) : emb₀ i ≠ (cell₂ b₁X).1 := by
  intro h
  change family₂.e (embX₀ (family₀.e.symm i)) = family₂.e b₁X at h
  have h' := family₂.e.injective h
  rcases hw : family₀.e.symm i with c | H | s | a
  all_goals rw [hw] at h'
  · exact absurd h' (by simp [embX₀])
  · exact absurd h' (by simp [embX₀])
  · exact absurd h' (by simp [embX₀])
  · have h'' : a.1 = b₁ := by
      have := congrArg (fun z : family₂.X => match z with
        | .inr (.inr (.inr b)) => b.1 | _ => b₁) h'
      exact this
    have ha : a.1 ∈ ({a₁, a₂} : Finset (CappedCore3 Prop3.gradeP T₀)) := a.2
    rcases Finset.mem_insert.mp ha with h1 | h1
    · exact a₁_ne_b₁ (h1.symm.trans h'')
    · exact a₂_ne_b₁ ((Finset.mem_singleton.mp h1).symm.trans h'')

theorem embBelow₀_injective : Function.Injective embBelow₀ := fun _ _ h =>
  Subtype.ext (emb₀_injective (congrArg Subtype.val h))

/-- Every cell of the three-cell family is an image or `b₁`. -/
theorem cases₂ (d : C₂.below (Finset.univ, 3)) :
    (∃ c : C₀.below (Finset.univ, 3), embBelow₀ c = d) ∨ d = cell₂ b₁X := by
  by_cases h3 : C₂.grade d.1 ≤ 2
  · obtain ⟨i, hi⟩ := exists_emb₀_of_grade_le_two d.1 h3
    exact Or.inl ⟨⟨i, le_top₀ i⟩, Subtype.ext hi⟩
  · rcases hw : family₂.e.symm d.1 with c | H | s | a
    · exfalso; apply h3
      change (family₂.cellX (family₂.e.symm d.1)).2 ≤ 2
      rw [hw]; exact c.gradeP_le_two
    · exfalso; apply h3
      change (family₂.cellX (family₂.e.symm d.1)).2 ≤ 2
      rw [hw]; change (1 : ℕ) ≤ 2; decide
    · exfalso; apply h3
      change (family₂.cellX (family₂.e.symm d.1)).2 ≤ 2
      rw [hw]; change (2 : ℕ) ≤ 2; decide
    · have ha : a.1 ∈ ({a₁, a₂, b₁} : Finset (CappedCore3 Prop3.gradeP T₀)) := a.2
      have hd : d.1 = family₂.e (.inr (.inr (.inr a))) := by
        rw [← hw, Equiv.apply_symm_apply]
      rcases Finset.mem_insert.mp ha with h | h
      · left
        refine ⟨cell₀ a₁X₀, Subtype.ext ?_⟩
        rw [embBelow₀_cell₀, embX₀_a₁]
        change family₂.e a₁X = d.1
        rw [hd]
        have e : a = ⟨a₁, Finset.mem_insert_self _ _⟩ := Subtype.ext h
        rw [e]
      rcases Finset.mem_insert.mp h with h | h
      · left
        refine ⟨cell₀ a₂X₀, Subtype.ext ?_⟩
        rw [embBelow₀_cell₀, embX₀_a₂]
        change family₂.e a₂X = d.1
        rw [hd]
        have e : a = ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)⟩ := Subtype.ext h
        rw [e]
      · right
        apply Subtype.ext
        change d.1 = family₂.e b₁X
        rw [hd]
        have e : a = ⟨b₁, Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
          (Finset.mem_singleton_self _))⟩ := Subtype.ext (Finset.mem_singleton.mp h)
        rw [e]

open Classical in
/-- **The extension**: input A's labelling on its cells, the value `x` at `b₁`. -/
noncomputable def ext₀ (p : C₀.below (Finset.univ, 3) → ExtOrd) (x : ExtOrd)
    (d : C₂.below (Finset.univ, 3)) : ExtOrd :=
  if h : ∃ c, embBelow₀ c = d then p (Classical.choose h) else x

theorem ext₀_emb (p : C₀.below (Finset.univ, 3) → ExtOrd) (x : ExtOrd)
    (c : C₀.below (Finset.univ, 3)) : ext₀ p x (embBelow₀ c) = p c := by
  classical
  unfold ext₀
  rw [dite_of_pos ⟨c, rfl⟩]
  congr 1
  exact embBelow₀_injective (Classical.choose_spec (⟨c, rfl⟩ : ∃ c', embBelow₀ c' = embBelow₀ c))

theorem ext₀_b₁ (p : C₀.below (Finset.univ, 3) → ExtOrd) (x : ExtOrd) :
    ext₀ p x (cell₂ b₁X) = x := by
  classical
  unfold ext₀
  rw [dite_of_neg]
  rintro ⟨c, hc⟩
  exact not_emb₀_b₁ c.1 (congrArg Subtype.val hc)

end Extension

section Locality

open Classical in
/-- A left inverse of the inclusion of input A's cells (junk off the image). -/
noncomputable def inv₀ (c : Cell C₂) : Cell C₀ :=
  if h : ∃ i, emb₀ i = c then Classical.choose h else family₀.e a₂X₀

theorem emb₀_inv₀ {c : Cell C₂} (h : ∃ i, emb₀ i = c) : emb₀ (inv₀ c) = c := by
  classical
  unfold inv₀
  rw [dite_of_pos h]
  exact Classical.choose_spec h

theorem inv₀_emb₀ (i : Cell C₀) : inv₀ (emb₀ i) = i :=
  emb₀_injective (emb₀_inv₀ ⟨i, rfl⟩)

/-- A cell of the three-cell family other than `b₁` is an image. -/
theorem exists_emb₀_of_ne_b₁ (c : Cell C₂) (h : c ≠ (cell₂ b₁X).1) : ∃ i, emb₀ i = c := by
  rcases cases₂ ⟨c, le_top₂ c⟩ with ⟨c', hc'⟩ | hb
  · exact ⟨c'.1, congrArg Subtype.val hc'⟩
  · exact absurd (congrArg Subtype.val hb) h

theorem grade_b₁ : C₂.grade (cell₂ b₁X).1 = 3 := by
  change (C₂.cell (family₂.e b₁X)).2 = 3
  rw [Family.cell_e]; rfl

/-- The level-three cells of input A are `a₁` and `a₂`. -/
theorem grade3_cases₀ (c : Cell C₀) (h : C₀.grade c = 3) :
    c = family₀.e a₁X₀ ∨ c = family₀.e a₂X₀ := by
  have hc : family₀.cellX (family₀.e.symm c) = (Finset.univ, 3) := by
    rw [← Family.cell_eq]
    refine Prod.ext ?_ h
    apply Finset.eq_univ_of_card
    rw [Fintype.card_fin]
    have h3 := C₀.grade_le_card_scope c
    rw [h] at h3
    exact le_antisymm ((Finset.card_le_univ _).trans (by simp)) h3
  obtain ⟨a, ha⟩ := old_full_three hc
  have ha2 : a.1 ∈ ({a₁, a₂} : Finset (CappedCore3 Prop3.gradeP T₀)) := a.2
  have hc' : c = family₀.e (.inr (.inr (.inr a))) := by rw [← ha, Equiv.apply_symm_apply]
  rcases Finset.mem_insert.mp ha2 with h1 | h1
  · left
    rw [hc']
    have e : a = ⟨a₁, Finset.mem_insert_self _ _⟩ := Subtype.ext h1
    rw [e]
  · right
    rw [hc']
    have e : a = ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩ :=
      Subtype.ext (Finset.mem_singleton.mp h1)
    rw [e]

/-- **The row of `a₁` or `a₂` reads its diagonal at `b₁`.** -/
theorem rowX_at_b₁_eq_diag (c : Cell C₀) (h : C₀.grade c = 3) :
    family₂.rowX (embX₀ (family₀.e.symm c)) b₁X =
      family₂.rowX (embX₀ (family₀.e.symm c)) (embX₀ (family₀.e.symm c)) := by
  rcases grade3_cases₀ c h with rfl | rfl
  · rw [Equiv.symm_apply_apply, embX₀_a₁, rowX_a₁_b₁, rowX_a₁_a₁]
  · rw [Equiv.symm_apply_apply, embX₀_a₂, rowX_a₂_b₁, rowX_a₂_a₂]

/-- The label of `p` at a level-three cell of input A is at most `p a₂`. -/
theorem p_le_a₂_of_grade3 {p : C₀.below (Finset.univ, 3) → ExtOrd}
    (hp : RespectsSemanticsBelow family₀.rows (Finset.univ, 3) p) (c : C₀.below (Finset.univ, 3))
    (h : C₀.grade c.1 = 3) : p c ≤ p (cell₀ a₂X₀) := by
  rcases grade3_cases₀ c.1 h with hc | hc
  · have : c = cell₀ a₁X₀ := Subtype.ext hc
    rw [this]; exact p_a₁_le_a₂ hp
  · have : c = cell₀ a₂X₀ := Subtype.ext hc
    rw [this]

/-- **Locality of the extension at every cell of input A**: input A's transformation, reindexed
along the left inverse, with `b₁` sent to the controller itself (its row value there is the
diagonal's, and its label `x ≥ p a₂` does not lower the cap). -/
theorem ext₀_locality_emb {p : C₀.below (Finset.univ, 3) → ExtOrd}
    (hp : RespectsSemanticsBelow family₀.rows (Finset.univ, 3) p) {x : ExtOrd}
    (hx : p (cell₀ a₂X₀) ≤ x) (c : C₀.below (Finset.univ, 3)) :
    TransformsTo (fun d : C₂.below (C₂.cell (embBelow₀ c).1) => C₂.grade d.1)
      (family₂.rows.E (embBelow₀ c).1)
      (fun d => min (ext₀ p x (CellScheme.below.incl (embBelow₀ c) d))
        (ext₀ p x (embBelow₀ c))) := by
  classical
  -- the lower set of `emb c` maps to the lower set of `c`
  have hmem : ∀ d : C₂.below (C₂.cell (embBelow₀ c).1), d.1 ≠ (cell₂ b₁X).1 →
      GradedLe (C₀.cell (inv₀ d.1)) (C₀.cell c.1) := by
    intro d hd
    have h := d.2
    change GradedLe (C₂.cell d.1) (C₂.cell (emb₀ c.1)) at h
    rw [← emb₀_inv₀ (exists_emb₀_of_ne_b₁ d.1 hd), cell_emb₀, cell_emb₀] at h
    exact h
  have hb₁ : ∀ d : C₂.below (C₂.cell (embBelow₀ c).1), d.1 = (cell₂ b₁X).1 → C₀.grade c.1 = 3 := by
    intro d hd
    have h := d.2.2
    change C₂.grade d.1 ≤ C₂.grade (emb₀ c.1) at h
    rw [hd, grade_b₁] at h
    have h' : C₂.grade (emb₀ c.1) = C₀.grade c.1 := by
      change (C₂.cell (emb₀ c.1)).2 = (C₀.cell c.1).2; rw [cell_emb₀]
    rw [h'] at h
    exact le_antisymm ((C₀.grade_le_card_scope _).trans
      ((Finset.card_le_univ _).trans (by simp))) h
  let ψc : Cell C₂ → Cell C₀ := fun z => if z = (cell₂ b₁X).1 then c.1 else inv₀ z
  have hψc : ∀ d : C₂.below (C₂.cell (embBelow₀ c).1),
      GradedLe (C₀.cell (ψc d.1)) (C₀.cell c.1) := by
    intro d
    by_cases hd : d.1 = (cell₂ b₁X).1
    · change GradedLe (C₀.cell (if d.1 = (cell₂ b₁X).1 then c.1 else inv₀ d.1)) _
      rw [ite_eq_left hd]; exact ⟨Finset.Subset.refl _, le_rfl⟩
    · change GradedLe (C₀.cell (if d.1 = (cell₂ b₁X).1 then c.1 else inv₀ d.1)) _
      rw [ite_eq_right hd]; exact hmem d hd
  let ψ : C₂.below (C₂.cell (embBelow₀ c).1) → C₀.below (C₀.cell c.1) := fun d => ⟨ψc d.1, hψc d⟩
  have hψ_pos : ∀ d : C₂.below (C₂.cell (embBelow₀ c).1), d.1 = (cell₂ b₁X).1 → (ψ d).1 = c.1 :=
    fun d hd => by
      change (if d.1 = (cell₂ b₁X).1 then c.1 else inv₀ d.1) = c.1; rw [ite_eq_left hd]
  have hψ_neg : ∀ d : C₂.below (C₂.cell (embBelow₀ c).1), ¬ d.1 = (cell₂ b₁X).1 →
      (ψ d).1 = inv₀ d.1 := fun d hd => by
    change (if d.1 = (cell₂ b₁X).1 then c.1 else inv₀ d.1) = inv₀ d.1; rw [ite_eq_right hd]
  have key := (hp.locality c).reindex ψ
  refine transformsTo_congr ?_ ?_ ?_ key
  · funext d
    change C₀.grade (ψ d).1 = C₂.grade d.1
    by_cases hd : d.1 = (cell₂ b₁X).1
    · have e : (ψ d).1 = c.1 := hψ_pos d hd
      rw [e, hb₁ d hd, hd, grade_b₁]
    · have e : (ψ d).1 = inv₀ d.1 := hψ_neg d hd
      rw [e]
      change (C₀.cell (inv₀ d.1)).2 = (C₂.cell d.1).2
      rw [← cell_emb₀, emb₀_inv₀ (exists_emb₀_of_ne_b₁ d.1 hd)]
  · funext d
    change family₀.rowX (family₀.e.symm c.1) (family₀.e.symm (ψ d).1) =
      family₂.rowX (family₂.e.symm (emb₀ c.1)) (family₂.e.symm d.1)
    have hc : family₂.e.symm (emb₀ c.1) = embX₀ (family₀.e.symm c.1) := by
      change family₂.e.symm (family₂.e _) = _; rw [Equiv.symm_apply_apply]
    rw [hc]
    by_cases hd : d.1 = (cell₂ b₁X).1
    · have e : (ψ d).1 = c.1 := hψ_pos d hd
      rw [e, hd]
      change family₀.rowX _ _ = family₂.rowX _ (family₂.e.symm (family₂.e b₁X))
      rw [Equiv.symm_apply_apply, rowX_at_b₁_eq_diag c.1 (hb₁ d hd), ← rowX_embX₀]
    · have e : (ψ d).1 = inv₀ d.1 := hψ_neg d hd
      rw [e, ← emb₀_inv₀ (exists_emb₀_of_ne_b₁ d.1 hd)]
      change family₀.rowX _ _ = family₂.rowX _ (family₂.e.symm (family₂.e _))
      rw [Equiv.symm_apply_apply, rowX_embX₀, inv₀_emb₀]
  · funext d
    change min (p (CellScheme.below.incl c (ψ d))) (p c) =
      min (ext₀ p x (CellScheme.below.incl (embBelow₀ c) d)) (ext₀ p x (embBelow₀ c))
    rw [ext₀_emb]
    by_cases hd : d.1 = (cell₂ b₁X).1
    · have e : CellScheme.below.incl (embBelow₀ c) d = cell₂ b₁X := Subtype.ext hd
      have e' : CellScheme.below.incl c (ψ d) = c := Subtype.ext (hψ_pos d hd)
      rw [e, e', ext₀_b₁, min_self, min_eq_right ((p_le_a₂_of_grade3 hp c (hb₁ d hd)).trans hx)]
    · have e : CellScheme.below.incl (embBelow₀ c) d =
          embBelow₀ (CellScheme.below.incl c (ψ d)) := by
        apply Subtype.ext
        change d.1 = emb₀ (ψ d).1
        have e1 : (ψ d).1 = inv₀ d.1 := hψ_neg d hd
        rw [e1, emb₀_inv₀ (exists_emb₀_of_ne_b₁ d.1 hd)]
      rw [e, ext₀_emb]

end Locality

section Main

theorem cell_eq_univ_of_grade3₂ (z : Cell C₂) (h : C₂.grade z = 3) :
    C₂.cell z = (Finset.univ, 3) := by
  refine Prod.ext ?_ h
  apply Finset.eq_univ_of_card
  rw [Fintype.card_fin]
  have h3 := C₂.grade_le_card_scope z
  rw [h] at h3
  exact le_antisymm ((Finset.card_le_univ _).trans (by simp)) h3

theorem grade_emb₀ (c : C₀.below (Finset.univ, 3)) : C₂.grade (embBelow₀ c).1 = C₀.grade c.1 := by
  change (C₂.cell (emb₀ c.1)).2 = (C₀.cell c.1).2
  rw [cell_emb₀]

theorem grade_cell₀_a₂ : C₀.grade (cell₀ a₂X₀).1 = 3 := by
  change (C₀.cell (family₀.e a₂X₀)).2 = 3
  rw [Family.cell_e]; rfl

/-- **The extension respects the three-cell family**, given its locality at `b₁`. -/
theorem respects_ext₀ {p : C₀.below (Finset.univ, 3) → ExtOrd}
    (hp : RespectsSemanticsBelow family₀.rows (Finset.univ, 3) p) {x : ExtOrd}
    (hx_vis : extVisibilityReplace x 3 3 = x) (hx : p (cell₀ a₂X₀) ≤ x)
    (hb : TransformsTo (fun d : C₂.below (C₂.cell (cell₂ b₁X).1) => C₂.grade d.1)
      (family₂.rows.E (cell₂ b₁X).1)
      (fun d => min (ext₀ p x (CellScheme.below.incl (cell₂ b₁X) d)) (ext₀ p x (cell₂ b₁X)))) :
    RespectsSemanticsBelow family₂.rows (Finset.univ, 3) (ext₀ p x) where
  orderly d := by
    rcases cases₂ d with ⟨c, rfl⟩ | rfl
    · have := hp.orderly c
      dsimp only at this ⊢
      rw [ext₀_emb, grade_emb₀]
      exact this
    · dsimp only
      rw [ext₀_b₁, grade_b₁]
      exact hx_vis.symm
  locality Sig := by
    rcases cases₂ Sig with ⟨c, rfl⟩ | rfl
    · exact ext₀_locality_emb hp hx c
    · exact hb
  availability Sig Xi₀ hs hg := by
    by_cases hc : C₂.cell Sig.1 = C₂.cell Xi₀.1
    · exact ⟨Sig, hc, le_rfl⟩
    · have hne3 : C₂.grade Sig.1 ≠ 3 := by
        intro h3
        apply hc
        rw [cell_eq_univ_of_grade3₂ _ h3, cell_eq_univ_of_grade3₂ _ (hg ▸ h3)]
      rcases cases₂ Sig with ⟨c, rfl⟩ | rfl
      · rcases cases₂ Xi₀ with ⟨c', rfl⟩ | rfl
        · obtain ⟨Xi, hcell, hle⟩ := hp.availability c c'
            (by
              have := hs
              change (C₂.cell (emb₀ c.1)).1 ⊆ (C₂.cell (emb₀ c'.1)).1 at this
              rw [cell_emb₀, cell_emb₀] at this
              exact this)
            (by
              have := hg
              rw [grade_emb₀, grade_emb₀] at this
              exact this)
          refine ⟨embBelow₀ Xi, ?_, ?_⟩
          · change C₂.cell (emb₀ Xi.1) = C₂.cell (emb₀ c'.1)
            rw [cell_emb₀, cell_emb₀]; exact hcell
          · rw [ext₀_emb, ext₀_emb]; exact hle
        · exfalso
          apply hne3
          rw [hg, grade_b₁]
      · exact absurd grade_b₁ hne3

theorem hK₂ (d : C₂.below (C₂.cell (cell₂ b₁X).1)) : C₂.grade d.1 ≤ 3 :=
  (C₂.grade_le_card_scope _).trans ((Finset.card_le_univ _).trans (by simp))

theorem γ₀_eq : γ₀ = ofOrd (Ordinal.omega0 * (1 : ℕ) + (4 : ℕ)) := rfl

/-- **`FaceExtA'` holds.**  The free value at `b₁` is `p a₂` when `p a₂ ≥ γ` or `p a₂ ≥ q b₁`
(locality at `b₁` by source collapse of `a₂`'s transformation), `q b₁` when `q b₁ ≤ γ` (`q`'s own
transformation), and `γ` otherwise (`q`'s transformation capped at `γ`). -/
theorem faceExtA' : FaceExtA' := by
  intro p q γ hp hq hγ hagree
  have hq₂b := q_a₂_le_b₁ hq
  have hag₂ : min (q (cell₂ a₂X)) γ = min (p (cell₀ a₂X₀)) γ := by
    have := hagree (cell₀ a₂X₀)
    rw [embBelow₀_cell₀, embX₀_a₂] at this
    exact this
  have hvis₂ : extVisibilityReplace (p (cell₀ a₂X₀)) 3 3 = p (cell₀ a₂X₀) := by
    have := hp.orderly (cell₀ a₂X₀)
    dsimp only at this
    rw [grade_cell₀_a₂] at this
    exact this.symm
  have hvisb : extVisibilityReplace (q (cell₂ b₁X)) 3 3 = q (cell₂ b₁X) := by
    have := hq.orderly (cell₂ b₁X)
    dsimp only at this
    rw [grade_b₁] at this
    exact this.symm
  have hqloc := hq.locality (cell₂ b₁X)
  have hagree_img : ∀ (x : ExtOrd) (c : C₀.below (Finset.univ, 3)),
      min (ext₀ p x (embBelow₀ c)) γ = min (q (embBelow₀ c)) γ := by
    intro x c; rw [ext₀_emb]; exact (hagree c).symm
  by_cases hI : γ ≤ p (cell₀ a₂X₀) ∨ q (cell₂ b₁X) ≤ p (cell₀ a₂X₀)
  · -- the value `p a₂`: locality at `b₁` by source collapse
    refine ⟨ext₀ p (p (cell₀ a₂X₀)), respects_ext₀ hp hvis₂ le_rfl ?_, ?_,
      fun d => ext₀_emb p _ d⟩
    · have h₂ := ext₀_locality_emb hp le_rfl (cell₀ a₂X₀)
      have hcellA : C₂.cell (embBelow₀ (cell₀ a₂X₀)).1 = C₂.cell (cell₂ b₁X).1 := by
        rw [embBelow₀_cell₀, embX₀_a₂]
        change C₂.cell (family₂.e a₂X) = C₂.cell (family₂.e b₁X)
        rw [Family.cell_e, Family.cell_e]; rfl
      let φ : C₂.below (C₂.cell (cell₂ b₁X).1) → C₂.below (C₂.cell (embBelow₀ (cell₀ a₂X₀)).1) :=
        fun d => ⟨d.1, by rw [hcellA]; exact d.2⟩
      have key := h₂.reindex φ
      refine TransformsTo.collapse (K := 3) hK₂ (ξ := Ordinal.omega0 * (1 : ℕ) + (4 : ℕ))
        (by rw [finitePart_mul_add]; decide) ?_ (transformsTo_congr rfl rfl ?_ key)
      · intro d
        change min (family₂.rowX (family₂.e.symm (family₂.e b₁X)) (family₂.e.symm d.1))
          (ofOrd (Ordinal.omega0 * (1 : ℕ) + (4 : ℕ))) =
          family₂.rowX (family₂.e.symm (emb₀ (cell₀ a₂X₀).1)) (family₂.e.symm d.1)
        rw [Equiv.symm_apply_apply, ← γ₀_eq, rowX_b₁_collapse]
        change family₂.rowX a₂X _ = family₂.rowX (family₂.e.symm (family₂.e (embX₀ (family₀.e.symm
          (family₀.e a₂X₀))))) _
        rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply, embX₀_a₂]
      · funext d
        change min (ext₀ p _ (CellScheme.below.incl (embBelow₀ (cell₀ a₂X₀)) (φ d)))
          (ext₀ p _ (embBelow₀ (cell₀ a₂X₀))) =
          min (ext₀ p _ (CellScheme.below.incl (cell₂ b₁X) d)) (ext₀ p _ (cell₂ b₁X))
        rw [ext₀_emb, ext₀_b₁]
        rfl
    · intro d
      rcases cases₂ d with ⟨c, rfl⟩ | rfl
      · exact hagree_img _ c
      · rw [ext₀_b₁]
        rcases hI with h | h
        · rw [min_eq_right h]
          have hγq : γ ≤ q (cell₂ a₂X) := by
            by_contra hlt
            rw [not_le] at hlt
            rw [min_eq_left hlt.le, min_eq_right h] at hag₂
            exact absurd hag₂ (ne_of_lt hlt)
          rw [min_eq_right (hγq.trans hq₂b)]
        · by_cases hγ' : γ ≤ p (cell₀ a₂X₀)
          · rw [min_eq_right hγ']
            have hγq : γ ≤ q (cell₂ a₂X) := by
              by_contra hlt
              rw [not_le] at hlt
              rw [min_eq_left hlt.le, min_eq_right hγ'] at hag₂
              exact absurd hag₂ (ne_of_lt hlt)
            rw [min_eq_right (hγq.trans hq₂b)]
          · rw [not_le] at hγ'
            rw [min_eq_left hγ'.le] at hag₂ ⊢
            have hq₂ : q (cell₂ a₂X) = p (cell₀ a₂X₀) := by
              rw [min_eq_left ((hq₂b.trans h).trans hγ'.le)] at hag₂
              exact hag₂
            have hqb : q (cell₂ b₁X) = p (cell₀ a₂X₀) := le_antisymm h (hq₂ ▸ hq₂b)
            rw [hqb, min_eq_left hγ'.le]
  · rw [not_or, not_le, not_le] at hI
    obtain ⟨hp₂γ, hp₂b⟩ := hI
    by_cases hbγ : q (cell₂ b₁X) ≤ γ
    · -- the value `q b₁`: `q`'s own transformation
      refine ⟨ext₀ p (q (cell₂ b₁X)), respects_ext₀ hp hvisb hp₂b.le ?_, ?_,
        fun d => ext₀_emb p _ d⟩
      · refine transformsTo_congr rfl rfl ?_ hqloc
        funext d
        change min (q (CellScheme.below.incl (cell₂ b₁X) d)) (q (cell₂ b₁X)) =
          min (ext₀ p _ (CellScheme.below.incl (cell₂ b₁X) d)) (ext₀ p _ (cell₂ b₁X))
        rw [ext₀_b₁]
        rcases cases₂ (CellScheme.below.incl (cell₂ b₁X) d) with ⟨c, hc⟩ | hc
        · rw [← hc, ext₀_emb]
          have h1 := hagree c
          calc min (q (embBelow₀ c)) (q (cell₂ b₁X))
              = min (min (q (embBelow₀ c)) γ) (q (cell₂ b₁X)) := by
                rw [min_assoc, min_eq_right hbγ]
            _ = min (min (p c) γ) (q (cell₂ b₁X)) := by rw [h1]
            _ = min (p c) (q (cell₂ b₁X)) := by rw [min_assoc, min_eq_right hbγ]
        · rw [hc, ext₀_b₁]
      · intro d
        rcases cases₂ d with ⟨c, rfl⟩ | rfl
        · exact hagree_img _ c
        · rw [ext₀_b₁]
    · rw [not_le] at hbγ
      -- the value `γ`: `q`'s transformation capped at `γ`
      refine ⟨ext₀ p γ, respects_ext₀ hp hγ hp₂γ.le ?_, ?_, fun d => ext₀_emb p _ d⟩
      · have hcap := hqloc.cap hK₂ hγ
        refine transformsTo_congr rfl rfl ?_ hcap
        funext d
        change min (min (q (CellScheme.below.incl (cell₂ b₁X) d)) (q (cell₂ b₁X))) γ =
          min (ext₀ p γ (CellScheme.below.incl (cell₂ b₁X) d)) (ext₀ p γ (cell₂ b₁X))
        rw [ext₀_b₁]
        rcases cases₂ (CellScheme.below.incl (cell₂ b₁X) d) with ⟨c, hc⟩ | hc
        · rw [← hc, ext₀_emb, min_assoc, min_eq_right hbγ.le, hagree c]
        · rw [hc, ext₀_b₁, min_self, min_eq_right hbγ.le, min_self]
      · intro d
        rcases cases₂ d with ⟨c, rfl⟩ | rfl
        · exact hagree_img _ c
        · rw [ext₀_b₁, min_self, min_eq_right hbγ.le]

/-- **The glued domain, conditional on the B-face obligation alone.** -/
noncomputable def semSchemeGlue_of_B (HB : FaceExtB') : SemScheme 4 := semSchemeGlue' faceExtA' HB

end Main

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.FaceExtB
section _Consolidated_003

/-! # The B-face obligation of the two-context glue

**Result** (`faceExtB'`): the B-face obligation `FaceExtB'` holds.  Input B (`family₁`: `b₁`,
`H₀`, `s₀`, proper) sits inside the three-cell family; the free labels are at `a₁` and `a₂`.
Both are derived from **one mixed witness**: input B's own `b₁`-locality witness `(g, σ)`
(truncated above grade three), read at the sources `ω+3` and `ω+4` that `a₁`, `a₂` present to
`b₁`'s row (`MixedWitness`; the three level-three localities follow from it:
`MixedWitness.locality_b₁`, `locality_a₁`, `locality_a₂`, the latter two by capping).

**Agreement with `q` modulo `γ`** is the acceptance test, not automatic: the label at `a₁` is
settled by the **orbit equation** (`Witness.at_η₁`: under the guard, `σ (ω+3)` is the
`3`-replacement of `σ (ω+1)`), which forces the two witnesses' `ω+3`-values to agree modulo `γ`
from the agreement of their `ω+1`-values (`orbit_agree`); the label at `a₂` is free between
`σ (ω+3)` and input B's cap, and is set to meet `q a₂` modulo `γ` by raising or lowering `σ` on
the block-`ω` tail at `ω+4` (`Witness.raise`, `Witness.lower`).  When input B's cap agrees with
`q b₁` below `γ`, `q`'s own witness serves directly.  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

section InputB

theorem le_top₁ (d : Cell C₁) : GradedLe (C₁.cell d) (Finset.univ, 3) :=
  ⟨Finset.subset_univ _, (C₁.grade_le_card_scope d).trans
    ((Finset.card_le_univ _).trans (by simp : Fintype.card (Fin 3) ≤ 3))⟩

noncomputable abbrev cell₁ (x : family₁.X) : C₁.below (Finset.univ, 3) := ⟨family₁.e x, le_top₁ _⟩

noncomputable abbrev b₁X₁ : family₁.X := .inr (.inr (.inr ⟨b₁, Finset.mem_singleton_self _⟩))
noncomputable abbrev H₀X₁ : family₁.X := .inr (.inl ⟨H₀c, Finset.mem_insert_self _ _⟩)
noncomputable abbrev s₀X₁ : family₁.X := .inr (.inr (.inl ⟨s₀c, Finset.mem_singleton_self _⟩))

theorem embX₁_b₁ : embX₁ b₁X₁ = b₁X := rfl
theorem embX₁_H₀ : embX₁ H₀X₁ = H₀X := rfl
theorem embX₁_s₀ : embX₁ s₀X₁ = s₀X := rfl

theorem embBelow₁_cell₁ (y : family₁.X) : embBelow₁ (cell₁ y) = cell₂ (embX₁ y) := by
  apply Subtype.ext
  change family₂.e (embX₁ (family₁.e.symm (family₁.e y))) = family₂.e (embX₁ y)
  rw [Equiv.symm_apply_apply]

theorem rowX₁_eq (x y : family₁.X) : family₁.rowX x y = family₂.rowX (embX₁ x) (embX₁ y) :=
  (rowX_embX₁ x y).symm

/-- Antitone probe in input B's family. -/
theorem probe_diag₁ {p : C₁.below (Finset.univ, 3) → ExtOrd}
    (hp : RespectsSemanticsBelow family₁.rows (Finset.univ, 3) p) (x y : family₁.X)
    (hs : (family₁.cellX y).1 ⊆ (family₁.cellX x).1)
    (hgr : (family₁.cellX y).2 ≤ (family₁.cellX x).2)
    (hrow : family₁.rowX x y = family₁.rowX x x) : p (cell₁ x) ≤ p (cell₁ y) := by
  have hle : GradedLe (family₁.scheme.cell (family₁.e y)) (family₁.scheme.cell (family₁.e x)) := by
    rw [Family.cell_e, Family.cell_e]; exact ⟨hs, hgr⟩
  have h := hp.ge_of_row_eq_diag (cell₁ x) ⟨family₁.e y, hle⟩ ?_ ?_
  · exact h
  · change family₁.rowX (family₁.e.symm (family₁.e x)) (family₁.e.symm (family₁.e y)) =
      family₁.rowX (family₁.e.symm (family₁.e x)) (family₁.e.symm (family₁.e x))
    rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply, hrow]
  · change (family₁.scheme.cell (family₁.e y)).2 ≤ (family₁.scheme.cell (family₁.e x)).2
    rw [Family.cell_e, Family.cell_e]; exact hgr

/-- **The constraints on input B's labelling `p`**: `p b₁ ≤ p H₀, p s₀`. -/
theorem p_b₁_le_H {p : C₁.below (Finset.univ, 3) → ExtOrd}
    (hp : RespectsSemanticsBelow family₁.rows (Finset.univ, 3) p) :
    p (cell₁ b₁X₁) ≤ p (cell₁ H₀X₁) :=
  probe_diag₁ hp b₁X₁ H₀X₁ (Finset.Subset.refl _) (by change (1 : ℕ) ≤ 3; decide)
    (by rw [rowX₁_eq, rowX₁_eq, embX₁_b₁, embX₁_H₀, rowX_b₁_H, rowX_b₁_b₁])
theorem p_b₁_le_s {p : C₁.below (Finset.univ, 3) → ExtOrd}
    (hp : RespectsSemanticsBelow family₁.rows (Finset.univ, 3) p) :
    p (cell₁ b₁X₁) ≤ p (cell₁ s₀X₁) :=
  probe_diag₁ hp b₁X₁ s₀X₁ (Finset.Subset.refl _) (by change (2 : ℕ) ≤ 3; decide)
    (by rw [rowX₁_eq, rowX₁_eq, embX₁_b₁, embX₁_s₀, rowX_b₁_s, rowX_b₁_b₁])

theorem q_a₁_le_b₁ {q : C₂.below (Finset.univ, 3) → ExtOrd}
    (hq : RespectsSemanticsBelow family₂.rows (Finset.univ, 3) q) :
    q (cell₂ a₁X) ≤ q (cell₂ b₁X) :=
  probe_diag₂ hq a₁X b₁X (Finset.Subset.refl _) le_rfl (by rw [rowX_a₁_b₁, rowX_a₁_a₁])

/-! ### The cells of the three-cell family: images of input B, `a₁`, `a₂` -/

theorem a₁_ne_a₂ : a₁ ≠ a₂ := fun h => η₁_ne_γ₀ (congrArg CappedCore3.η h)

theorem cell₂_a₁_ne_a₂ : (cell₂ a₁X).1 ≠ (cell₂ a₂X).1 := by
  intro h
  have h' := family₂.e.injective h
  have : a₁ = a₂ := by
    have := congrArg (fun z : family₂.X => match z with
      | .inr (.inr (.inr b)) => b.1 | _ => a₁) h'
    exact this
  exact a₁_ne_a₂ this

theorem not_emb₁_a (i : Cell C₁) : emb₁ i ≠ (cell₂ a₁X).1 ∧ emb₁ i ≠ (cell₂ a₂X).1 := by
  have key : ∀ (a : CappedCore3 Prop3.gradeP T₀) (ha : a ∈ family₂.S₃), a ≠ b₁ →
      emb₁ i ≠ family₂.e (.inr (.inr (.inr ⟨a, ha⟩))) := by
    intro a ha hab h
    change family₂.e (embX₁ (family₁.e.symm i)) = family₂.e _ at h
    have h' := family₂.e.injective h
    rcases hw : family₁.e.symm i with c | H | s | b
    all_goals rw [hw] at h'
    · exact absurd h' (by simp [embX₁])
    · exact absurd h' (by simp [embX₁])
    · exact absurd h' (by simp [embX₁])
    · have hb : b.1 = a := by
        have := congrArg (fun z : family₂.X => match z with
          | .inr (.inr (.inr d)) => d.1 | _ => a) h'
        exact this
      have hb1 : b.1 = b₁ := Finset.mem_singleton.mp b.2
      exact hab (hb.symm.trans hb1)
  exact ⟨key a₁ (Finset.mem_insert_self _ _) a₁_ne_b₁,
    key a₂ (Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)) a₂_ne_b₁⟩

theorem embBelow₁_injective : Function.Injective embBelow₁ := fun _ _ h =>
  Subtype.ext (emb₁_injective (congrArg Subtype.val h))

/-- Every cell of the three-cell family is an image of input B, or `a₁`, or `a₂`. -/
theorem cases₂' (d : C₂.below (Finset.univ, 3)) :
    (∃ c : C₁.below (Finset.univ, 3), embBelow₁ c = d) ∨ d = cell₂ a₁X ∨ d = cell₂ a₂X := by
  by_cases h3 : C₂.grade d.1 ≤ 2
  · obtain ⟨i, hi⟩ := exists_emb₁_of_grade_le_two d.1 h3
    exact Or.inl ⟨⟨i, le_top₁ i⟩, Subtype.ext hi⟩
  · rcases hw : family₂.e.symm d.1 with c | H | s | a
    · exfalso; apply h3
      change (family₂.cellX (family₂.e.symm d.1)).2 ≤ 2
      rw [hw]; exact c.gradeP_le_two
    · exfalso; apply h3
      change (family₂.cellX (family₂.e.symm d.1)).2 ≤ 2
      rw [hw]; change (1 : ℕ) ≤ 2; decide
    · exfalso; apply h3
      change (family₂.cellX (family₂.e.symm d.1)).2 ≤ 2
      rw [hw]; change (2 : ℕ) ≤ 2; decide
    · have ha : a.1 ∈ ({a₁, a₂, b₁} : Finset (CappedCore3 Prop3.gradeP T₀)) := a.2
      have hd : d.1 = family₂.e (.inr (.inr (.inr a))) := by
        rw [← hw, Equiv.apply_symm_apply]
      rcases Finset.mem_insert.mp ha with h | h
      · right; left
        apply Subtype.ext
        change d.1 = family₂.e a₁X
        rw [hd]
        have e : a = ⟨a₁, Finset.mem_insert_self _ _⟩ := Subtype.ext h
        rw [e]
      rcases Finset.mem_insert.mp h with h | h
      · right; right
        apply Subtype.ext
        change d.1 = family₂.e a₂X
        rw [hd]
        have e : a = ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)⟩ := Subtype.ext h
        rw [e]
      · left
        refine ⟨cell₁ b₁X₁, Subtype.ext ?_⟩
        rw [embBelow₁_cell₁, embX₁_b₁]
        change family₂.e b₁X = d.1
        rw [hd]
        have e : a = ⟨b₁, Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
          (Finset.mem_singleton_self _))⟩ := Subtype.ext (Finset.mem_singleton.mp h)
        rw [e]

open Classical in
/-- **The extension by two values**: input B's labelling on its cells, `x₁` at `a₁`, `x₂` at
`a₂`. -/
noncomputable def ext₁ (p : C₁.below (Finset.univ, 3) → ExtOrd) (x₁ x₂ : ExtOrd)
    (d : C₂.below (Finset.univ, 3)) : ExtOrd :=
  if h : ∃ c, embBelow₁ c = d then p (Classical.choose h) else if d = cell₂ a₁X then x₁ else x₂

theorem ext₁_emb (p : C₁.below (Finset.univ, 3) → ExtOrd) (x₁ x₂ : ExtOrd)
    (c : C₁.below (Finset.univ, 3)) : ext₁ p x₁ x₂ (embBelow₁ c) = p c := by
  classical
  unfold ext₁
  rw [dite_of_pos ⟨c, rfl⟩]
  congr 1
  exact embBelow₁_injective (Classical.choose_spec (⟨c, rfl⟩ : ∃ c', embBelow₁ c' = embBelow₁ c))

theorem ext₁_a₁ (p : C₁.below (Finset.univ, 3) → ExtOrd) (x₁ x₂ : ExtOrd) :
    ext₁ p x₁ x₂ (cell₂ a₁X) = x₁ := by
  classical
  unfold ext₁
  rw [dite_of_neg, ite_eq_left rfl]
  rintro ⟨c, hc⟩
  exact (not_emb₁_a c.1).1 (congrArg Subtype.val hc)

theorem ext₁_a₂ (p : C₁.below (Finset.univ, 3) → ExtOrd) (x₁ x₂ : ExtOrd) :
    ext₁ p x₁ x₂ (cell₂ a₂X) = x₂ := by
  classical
  unfold ext₁
  rw [dite_of_neg, ite_eq_right]
  · intro h; exact cell₂_a₁_ne_a₂ (congrArg Subtype.val h).symm
  · rintro ⟨c, hc⟩
    exact (not_emb₁_a c.1).2 (congrArg Subtype.val hc)

/-! ### The sources: the three level-three rows at every cell -/

theorem t₀_F_le_η₁ (c : Prop3) : t₀.F c ≤ η₁ := by
  change (if c.gradeP ≤ 1 then v₀ else ⊥) ≤ η₁
  split_ifs
  · exact v₀_le_η₁
  · exact bot_le

/-- The proper values of the level-three rows agree (each caps the shared proper row from above). -/
theorem rowX_a₁_inl (c : Prop3) : family₂.rowX a₁X (.inl c) = t₀.F c := by
  rw [Family.rowX_a_inl]; exact min_eq_left (t₀_F_le_η₁ c)
theorem rowX_a₂_inl (c : Prop3) : family₂.rowX a₂X (.inl c) = t₀.F c := by
  rw [Family.rowX_a_inl]; exact min_eq_left (t₀.F_le c)
theorem rowX_b₁_inl (c : Prop3) : family₂.rowX b₁X (.inl c) = t₀.F c := by
  rw [Family.rowX_a_inl]
  change min (t₀.F c) γ₁ = t₀.F c
  exact min_eq_left ((t₀.F_le c).trans γ₀_le_γ₁)

theorem t₀_F_cases (c : Prop3) : t₀.F c = v₀ ∨ t₀.F c = ⊥ := by
  change (if c.gradeP ≤ 1 then v₀ else ⊥) = v₀ ∨ (if c.gradeP ≤ 1 then v₀ else ⊥) = ⊥
  split_ifs
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- The cells of input B: proper, or one of `H₀`, `s₀`, `b₁`. -/
theorem img_cases (y : family₁.X) : (∃ c, y = .inl c) ∨ y = H₀X₁ ∨ y = s₀X₁ ∨ y = b₁X₁ := by
  rcases y with c | H | s | a
  · exact Or.inl ⟨c, rfl⟩
  · right; left
    have e : H = ⟨H₀c, Finset.mem_insert_self _ _⟩ := Subtype.ext (family₁_S₁ H.1 H.2)
    rw [e]
  · right; right; left
    have e : s = ⟨s₀c, Finset.mem_singleton_self _⟩ := Subtype.ext (Finset.mem_singleton.mp s.2)
    rw [e]
  · right; right; right
    have e : a = ⟨b₁, Finset.mem_singleton_self _⟩ := Subtype.ext (Finset.mem_singleton.mp a.2)
    rw [e]

/-- The sources are the two caps of input A and the shared proper row. -/
theorem η₁_eq : η₁ = ofOrd (Ordinal.omega0 * (1 : ℕ) + (3 : ℕ)) := rfl
theorem γ₁_eq : γ₁ = ofOrd (Ordinal.omega0 * (2 : ℕ) + (3 : ℕ)) := rfl
theorem v₀_eq : v₀ = ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) := rfl

end InputB

/-! ## Orbit facts: the shifter's values at `ω+3` and `ω+4` from its value at `ω+1` -/

section Orbit

theorem evr_v₀_three : extVisibilityReplace v₀ 3 3 = η₁ := by
  rw [v₀_eq, η₁_eq, extVisibilityReplace_ofOrd]
  congr 1
  unfold visibilityReplace
  rw [ite_eq_left (by rw [finitePart_mul_add]; decide)]
  unfold ordinalReplace
  rw [limitPart_mul_add]

theorem evr_v₀_four : extVisibilityReplace v₀ 4 4 = γ₀ := by
  rw [v₀_eq, γ₀_eq, extVisibilityReplace_ofOrd]
  congr 1
  unfold visibilityReplace
  rw [ite_eq_left (by rw [finitePart_mul_add]; decide)]
  unfold ordinalReplace
  rw [limitPart_mul_add]

/-- The `⊥`-fibre of a shifter is closed under visibility replacement. -/
theorem Witness.bot_orbit {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd} (hw : Witness g σ) {a : ExtOrd}
    (h : σ a = ⊥) {k i : ℕ} (hi : i ≤ k) : σ (extVisibilityReplace a k i) = ⊥ := by
  rw [hw.clause5 a k (by rw [h]; exact bot_le) i hi, h, extVisibilityReplace_bot]

/-- **The orbit equation**: under the guard at threshold `3`, the value at `ω+3` is the
`3`-replacement of the value at `ω+1`. -/
theorem Witness.at_η₁ {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd} (hw : Witness g σ)
    (hg : σ v₀ ≤ g 3) : σ η₁ = extVisibilityReplace (σ v₀) 3 3 := by
  rw [← evr_v₀_three]; exact hw.clause5 v₀ 3 hg 3 le_rfl

theorem Witness.at_γ₀_bot {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd} (hw : Witness g σ)
    (h : σ v₀ = ⊥) : σ γ₀ = ⊥ := by
  rw [← evr_v₀_four]; exact hw.bot_orbit h le_rfl

theorem Witness.at_η₁_bot {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd} (hw : Witness g σ)
    (h : σ v₀ = ⊥) : σ η₁ = ⊥ := by
  rw [← evr_v₀_three]; exact hw.bot_orbit h le_rfl

/-- **Agreement of the `ω+3`-values of two witnesses modulo `γ`**, from the agreement of their
`ω+1`-values modulo `γ` under caps at least `γ`. -/
theorem orbit_agree {g g' : ℕ → ExtOrd} {σ σ' : ExtOrd → ExtOrd} (hw : Witness g σ)
    (hw' : Witness g' σ') {γ : ExtOrd} (hg : γ ≤ g 3) (hg' : γ ≤ g' 3)
    (hagree : min (min (σ v₀) (g 1)) γ = min (min (σ' v₀) (g' 1)) γ) :
    min (σ η₁) γ = min (σ' η₁) γ := by
  have hg13 : g 3 ≤ g 1 := hw.anti 1 3 (by decide)
  have hg13' : g' 3 ≤ g' 1 := hw'.anti 1 3 (by decide)
  -- a value at least `γ` forces the other side's value at least `γ`
  have key : ∀ {g g' : ℕ → ExtOrd} {σ σ' : ExtOrd → ExtOrd}, Witness g σ → Witness g' σ' →
      γ ≤ g 3 → γ ≤ g' 3 →
      min (min (σ v₀) (g 1)) γ = min (min (σ' v₀) (g' 1)) γ →
      γ ≤ σ v₀ → γ ≤ σ' η₁ := by
    intro g g' σ σ' hw hw' hg hg' hagree hA
    have hg13 : g 3 ≤ g 1 := hw.anti 1 3 (by decide)
    have hg13' : g' 3 ≤ g' 1 := hw'.anti 1 3 (by decide)
    have h1 : min (min (σ v₀) (g 1)) γ = γ :=
      min_eq_right (le_min hA (hg.trans hg13))
    have hB : γ ≤ σ' v₀ := by
      by_contra hlt
      rw [not_le] at hlt
      have h2 : min (min (σ' v₀) (g' 1)) γ < γ :=
        lt_of_le_of_lt ((min_le_left _ _).trans (min_le_left _ _)) hlt
      rw [← hagree, h1] at h2
      exact lt_irrefl _ h2
    by_cases hguard : σ' v₀ ≤ g' 3
    · rw [hw'.at_η₁ hguard]
      exact hB.trans (le_extVisibilityReplace_self _ _)
    · rw [not_le] at hguard
      exact hB.trans (hw'.mono (show v₀ ≤ η₁ from v₀_le_η₁))
  by_cases hA : γ ≤ σ v₀
  · -- both sides are at least `γ`
    have h1 : γ ≤ σ η₁ := hA.trans (hw.mono v₀_le_η₁)
    have h2 : γ ≤ σ' η₁ := key hw hw' hg hg' hagree hA
    rw [min_eq_right h1, min_eq_right h2]
  · by_cases hB : γ ≤ σ' v₀
    · have h2 : γ ≤ σ' η₁ := hB.trans (hw'.mono v₀_le_η₁)
      have h1 : γ ≤ σ η₁ := key hw' hw hg' hg hagree.symm hB
      rw [min_eq_right h1, min_eq_right h2]
    · rw [not_le] at hA hB
      -- both `ω+1`-values are below `γ`, hence below the caps, and equal
      have hAg : σ v₀ ≤ g 3 := hA.le.trans hg
      have hBg : σ' v₀ ≤ g' 3 := hB.le.trans hg'
      rw [min_eq_left (hAg.trans hg13), min_eq_left (hBg.trans hg13'), min_eq_left hA.le,
        min_eq_left hB.le] at hagree
      rw [hw.at_η₁ hAg, hw'.at_η₁ hBg, hagree]

end Orbit

/-! ## The mixed witness and the extension's respect -/

section Mixed

theorem evr_η₁ : extVisibilityReplace η₁ 3 3 = η₁ := by
  rw [η₁_eq, extVisibilityReplace_ofOrd, visReplace_cutoff (by rw [finitePart_mul_add])]
theorem evr_γ₀ : extVisibilityReplace γ₀ 3 3 = γ₀ := by
  rw [γ₀_eq, extVisibilityReplace_ofOrd, visReplace_cutoff (by rw [finitePart_mul_add]; decide)]

/-- **One mixed witness for the two free labels**: a legal pair `(g, σ)`, `g` trivial above `3`,
reproducing input B's `b₁`-locality, whose values at the sources `ω+3` and `ω+4` are the labels. -/
structure MixedWitness (p : C₁.below (Finset.univ, 3) → ExtOrd) (g : ℕ → ExtOrd)
    (σ : ExtOrd → ExtOrd) (x₁ x₂ : ExtOrd) : Prop where
  wit : Witness g σ
  hgK : ∀ k, 3 < k → g k = ⊥
  heq : ∀ y : family₁.X, min (p (cell₁ y)) (p (cell₁ b₁X₁)) =
    min (σ (family₁.rowX b₁X₁ y)) (g (family₁.cellX y).2)
  hx₁ : min (σ η₁) (g 3) = x₁
  hx₂ : min (σ γ₀) (g 3) = x₂

variable {p : C₁.below (Finset.univ, 3) → ExtOrd} {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd}
  {x₁ x₂ : ExtOrd}

theorem MixedWitness.pb (mw : MixedWitness p g σ x₁ x₂) :
    p (cell₁ b₁X₁) = min (σ γ₁) (g 3) := by
  have h := mw.heq b₁X₁
  rw [min_self, rowX₁_eq, embX₁_b₁, rowX_b₁_b₁] at h
  exact h

theorem MixedWitness.x₁_le_x₂ (mw : MixedWitness p g σ x₁ x₂) : x₁ ≤ x₂ := by
  rw [← mw.hx₁, ← mw.hx₂]
  exact min_le_min_right _ (mw.wit.mono η₁_le_γ₀)

theorem MixedWitness.x₂_le_pb (mw : MixedWitness p g σ x₁ x₂) : x₂ ≤ p (cell₁ b₁X₁) := by
  rw [mw.pb, ← mw.hx₂]
  exact min_le_min_right _ (mw.wit.mono γ₀_le_γ₁)

theorem MixedWitness.x₁_le_pb (mw : MixedWitness p g σ x₁ x₂) : x₁ ≤ p (cell₁ b₁X₁) :=
  mw.x₁_le_x₂.trans mw.x₂_le_pb

theorem MixedWitness.g_le (mw : MixedWitness p g σ x₁ x₂) {k : ℕ} (hk : k ≤ 3) : g 3 ≤ g k := by
  rcases lt_or_eq_of_le hk with h | h
  · exact mw.wit.anti k 3 h
  · rw [h]

/-- A value `min (σ s) (g 3)` is `3`-visible when `s` is fixed by `3`-replacement. -/
theorem MixedWitness.vis_of (mw : MixedWitness p g σ x₁ x₂) {s : ExtOrd}
    (hs : extVisibilityReplace s 3 3 = s) :
    extVisibilityReplace (min (σ s) (g 3)) 3 3 = min (σ s) (g 3) := by
  rcases le_total (σ s) (g 3) with h | h
  · rw [min_eq_left h]
    have := mw.wit.clause5 s 3 h 3 le_rfl
    rw [hs] at this
    exact this.symm
  · rw [min_eq_right h]
    exact (mw.wit.vis 3).symm

theorem MixedWitness.x₁_vis (mw : MixedWitness p g σ x₁ x₂) :
    extVisibilityReplace x₁ 3 3 = x₁ := by rw [← mw.hx₁]; exact mw.vis_of evr_η₁
theorem MixedWitness.x₂_vis (mw : MixedWitness p g σ x₁ x₂) :
    extVisibilityReplace x₂ 3 3 = x₂ := by rw [← mw.hx₂]; exact mw.vis_of evr_γ₀

theorem grade_e₂ (x : family₂.X) : C₂.grade (family₂.e x) = (family₂.cellX x).2 := by
  change (C₂.cell (family₂.e x)).2 = _
  rw [Family.cell_e]

/-- The graded index of an image cell. -/
theorem grade_emb₁_cell₁ (y : family₁.X) :
    C₂.grade (family₂.e (embX₁ y)) = (family₁.cellX y).2 := by
  change (C₂.cell (family₂.e (embX₁ y))).2 = _
  rw [Family.cell_e, cellX_embX₁]

/-- An image cell of the three-cell family, written through input B's cells. -/
theorem image_of_emb {c : C₁.below (Finset.univ, 3)} {d : Cell C₂} (h : emb₁ c.1 = d) :
    ∃ y : family₁.X, c = cell₁ y ∧ d = family₂.e (embX₁ y) := by
  refine ⟨family₁.e.symm c.1, Subtype.ext (Equiv.apply_symm_apply _ _).symm, ?_⟩
  rw [← h]; rfl

theorem ext₁_at_b₁ (p : C₁.below (Finset.univ, 3) → ExtOrd) (x₁ x₂ : ExtOrd) :
    ext₁ p x₁ x₂ (cell₂ b₁X) = p (cell₁ b₁X₁) := by
  rw [← embX₁_b₁, ← embBelow₁_cell₁, ext₁_emb]

/-- A cell below a full-scope controller of the three-cell family, as an element of the top lower
set. -/
theorem below_top {Sig : C₂.below (Finset.univ, 3)} (d : C₂.below (C₂.cell Sig.1)) :
    (CellScheme.below.incl Sig d).1 = d.1 := rfl

theorem grade_le_three (d : Cell C₂) : C₂.grade d ≤ 3 :=
  (C₂.grade_le_card_scope _).trans ((Finset.card_le_univ _).trans (by simp))

/-- **Locality at `b₁`** from the mixed witness. -/
theorem MixedWitness.locality_b₁ (mw : MixedWitness p g σ x₁ x₂) :
    TransformsTo (fun d : C₂.below (C₂.cell (cell₂ b₁X).1) => C₂.grade d.1)
      (family₂.rows.E (cell₂ b₁X).1)
      (fun d => min (ext₁ p x₁ x₂ (CellScheme.below.incl (cell₂ b₁X) d))
        (ext₁ p x₁ x₂ (cell₂ b₁X))) := by
  refine mw.wit.transformsTo ?_
  intro d
  rw [ext₁_at_b₁]
  change min (ext₁ p x₁ x₂ (CellScheme.below.incl (cell₂ b₁X) d)) (p (cell₁ b₁X₁)) =
    min (σ (family₂.rowX (family₂.e.symm (family₂.e b₁X)) (family₂.e.symm d.1))) (g (C₂.grade d.1))
  rw [Equiv.symm_apply_apply]
  rcases cases₂' (CellScheme.below.incl (cell₂ b₁X) d) with ⟨c, hc⟩ | hc | hc
  · obtain ⟨y, rfl, hd⟩ := image_of_emb (congrArg Subtype.val hc)
    rw [← hc, ext₁_emb]
    change d.1 = _ at hd
    rw [hd, Equiv.symm_apply_apply, grade_emb₁_cell₁]
    have := mw.heq y
    rw [rowX₁_eq, embX₁_b₁] at this
    exact this
  · have hd : d.1 = family₂.e a₁X := congrArg Subtype.val hc
    rw [hc, ext₁_a₁, hd, Equiv.symm_apply_apply, rowX_b₁_a₁, grade_e₂]
    change min x₁ (p (cell₁ b₁X₁)) = min (σ η₁) (g 3)
    rw [min_eq_left mw.x₁_le_pb, mw.hx₁]
  · have hd : d.1 = family₂.e a₂X := congrArg Subtype.val hc
    rw [hc, ext₁_a₂, hd, Equiv.symm_apply_apply, rowX_b₁_a₂, grade_e₂]
    change min x₂ (p (cell₁ b₁X₁)) = min (σ γ₀) (g 3)
    rw [min_eq_left mw.x₂_le_pb, mw.hx₂]

/-- The proper-cell equation of the mixed witness, with an extra cap. -/
theorem MixedWitness.proper_cap (mw : MixedWitness p g σ x₁ x₂) (c : Prop3) {x : ExtOrd}
    (hx : x ≤ p (cell₁ b₁X₁)) :
    min (p (cell₁ (.inl c))) x = min (σ (t₀.F c)) (min (g (family₁.cellX (.inl c)).2) x) := by
  have h := mw.heq (.inl c)
  rw [rowX₁_eq, embX₁_b₁, show embX₁ (Sum.inl c) = Sum.inl c from rfl, rowX_b₁_inl] at h
  rw [← min_assoc, ← h, min_assoc, min_eq_right hx]

/-- **Locality at `a₁`** from the mixed witness capped at `x₁`. -/
theorem MixedWitness.locality_a₁ (mw : MixedWitness p g σ x₁ x₂)
    (hp : RespectsSemanticsBelow family₁.rows (Finset.univ, 3) p) :
    TransformsTo (fun d : C₂.below (C₂.cell (cell₂ a₁X).1) => C₂.grade d.1)
      (family₂.rows.E (cell₂ a₁X).1)
      (fun d => min (ext₁ p x₁ x₂ (CellScheme.below.incl (cell₂ a₁X) d))
        (ext₁ p x₁ x₂ (cell₂ a₁X))) := by
  refine (mw.wit.cap 3 mw.x₁_vis).transformsTo ?_
  intro d
  rw [ext₁_a₁, capG_of_le (grade_le_three _)]
  change min (ext₁ p x₁ x₂ (CellScheme.below.incl (cell₂ a₁X) d)) x₁ =
    min (σ (family₂.rowX (family₂.e.symm (family₂.e a₁X)) (family₂.e.symm d.1)))
      (min (g (C₂.grade d.1)) x₁)
  rw [Equiv.symm_apply_apply]
  have hcap : ∀ k, k ≤ 3 → min (σ η₁) (min (g k) x₁) = x₁ := by
    intro k hk
    rw [← min_assoc, min_eq_right]
    rw [← mw.hx₁]
    exact min_le_min_left _ (mw.g_le hk)
  rcases cases₂' (CellScheme.below.incl (cell₂ a₁X) d) with ⟨c, hc⟩ | hc | hc
  · obtain ⟨y, rfl, hd⟩ := image_of_emb (congrArg Subtype.val hc)
    rw [← hc, ext₁_emb]
    change d.1 = _ at hd
    rw [hd, Equiv.symm_apply_apply, grade_emb₁_cell₁]
    rcases img_cases y with ⟨c', rfl⟩ | rfl | rfl | rfl
    · rw [embX₁, rowX_a₁_inl]; exact mw.proper_cap c' mw.x₁_le_pb
    · rw [embX₁_H₀, rowX_a₁_H]
      change min (p (cell₁ H₀X₁)) x₁ = min (σ η₁) (min (g 1) x₁)
      rw [hcap 1 (by decide)]
      exact min_eq_right (mw.x₁_le_pb.trans (p_b₁_le_H hp))
    · rw [embX₁_s₀, rowX_a₁_s]
      change min (p (cell₁ s₀X₁)) x₁ = min (σ η₁) (min (g 2) x₁)
      rw [hcap 2 (by decide)]
      exact min_eq_right (mw.x₁_le_pb.trans (p_b₁_le_s hp))
    · rw [embX₁_b₁, rowX_a₁_b₁]
      change min (p (cell₁ b₁X₁)) x₁ = min (σ η₁) (min (g 3) x₁)
      rw [hcap 3 le_rfl]
      exact min_eq_right mw.x₁_le_pb
  · have hd : d.1 = family₂.e a₁X := congrArg Subtype.val hc
    rw [hc, ext₁_a₁, hd, Equiv.symm_apply_apply, rowX_a₁_a₁, grade_e₂]
    change min x₁ x₁ = min (σ η₁) (min (g 3) x₁)
    rw [hcap 3 le_rfl, min_self]
  · have hd : d.1 = family₂.e a₂X := congrArg Subtype.val hc
    rw [hc, ext₁_a₂, hd, Equiv.symm_apply_apply, rowX_a₁_a₂, grade_e₂]
    change min x₂ x₁ = min (σ η₁) (min (g 3) x₁)
    rw [hcap 3 le_rfl, min_eq_right mw.x₁_le_x₂]

/-- **Locality at `a₂`** from the mixed witness capped at `x₂`. -/
theorem MixedWitness.locality_a₂ (mw : MixedWitness p g σ x₁ x₂)
    (hp : RespectsSemanticsBelow family₁.rows (Finset.univ, 3) p) :
    TransformsTo (fun d : C₂.below (C₂.cell (cell₂ a₂X).1) => C₂.grade d.1)
      (family₂.rows.E (cell₂ a₂X).1)
      (fun d => min (ext₁ p x₁ x₂ (CellScheme.below.incl (cell₂ a₂X) d))
        (ext₁ p x₁ x₂ (cell₂ a₂X))) := by
  refine (mw.wit.cap 3 mw.x₂_vis).transformsTo ?_
  intro d
  rw [ext₁_a₂, capG_of_le (grade_le_three _)]
  change min (ext₁ p x₁ x₂ (CellScheme.below.incl (cell₂ a₂X) d)) x₂ =
    min (σ (family₂.rowX (family₂.e.symm (family₂.e a₂X)) (family₂.e.symm d.1)))
      (min (g (C₂.grade d.1)) x₂)
  rw [Equiv.symm_apply_apply]
  have hcap : ∀ k, k ≤ 3 → min (σ γ₀) (min (g k) x₂) = x₂ := by
    intro k hk
    rw [← min_assoc, min_eq_right]
    rw [← mw.hx₂]
    exact min_le_min_left _ (mw.g_le hk)
  rcases cases₂' (CellScheme.below.incl (cell₂ a₂X) d) with ⟨c, hc⟩ | hc | hc
  · obtain ⟨y, rfl, hd⟩ := image_of_emb (congrArg Subtype.val hc)
    rw [← hc, ext₁_emb]
    change d.1 = _ at hd
    rw [hd, Equiv.symm_apply_apply, grade_emb₁_cell₁]
    rcases img_cases y with ⟨c', rfl⟩ | rfl | rfl | rfl
    · rw [embX₁, rowX_a₂_inl]; exact mw.proper_cap c' mw.x₂_le_pb
    · rw [embX₁_H₀, rowX_a₂_H]
      change min (p (cell₁ H₀X₁)) x₂ = min (σ γ₀) (min (g 1) x₂)
      rw [hcap 1 (by decide)]
      exact min_eq_right (mw.x₂_le_pb.trans (p_b₁_le_H hp))
    · rw [embX₁_s₀, rowX_a₂_s]
      change min (p (cell₁ s₀X₁)) x₂ = min (σ γ₀) (min (g 2) x₂)
      rw [hcap 2 (by decide)]
      exact min_eq_right (mw.x₂_le_pb.trans (p_b₁_le_s hp))
    · rw [embX₁_b₁, rowX_a₂_b₁]
      change min (p (cell₁ b₁X₁)) x₂ = min (σ γ₀) (min (g 3) x₂)
      rw [hcap 3 le_rfl]
      exact min_eq_right mw.x₂_le_pb
  · have hd : d.1 = family₂.e a₁X := congrArg Subtype.val hc
    rw [hc, ext₁_a₁, hd, Equiv.symm_apply_apply, rowX_a₂_a₁, grade_e₂]
    change min x₁ x₂ = min (σ η₁) (min (g 3) x₂)
    rw [← min_assoc, mw.hx₁, min_eq_left mw.x₁_le_x₂]
  · have hd : d.1 = family₂.e a₂X := congrArg Subtype.val hc
    rw [hc, ext₁_a₂, hd, Equiv.symm_apply_apply, rowX_a₂_a₂, grade_e₂]
    change min x₂ x₂ = min (σ γ₀) (min (g 3) x₂)
    rw [hcap 3 le_rfl, min_self]

end Mixed

/-! ## Respect of the extension -/

section Respect

open Classical in
noncomputable def inv₁ (c : Cell C₂) : Cell C₁ :=
  if h : ∃ i, emb₁ i = c then Classical.choose h else family₁.e b₁X₁

theorem emb₁_inv₁ {c : Cell C₂} (h : ∃ i, emb₁ i = c) : emb₁ (inv₁ c) = c := by
  classical
  unfold inv₁
  rw [dite_of_pos h]
  exact Classical.choose_spec h

theorem inv₁_emb₁ (i : Cell C₁) : inv₁ (emb₁ i) = i := emb₁_injective (emb₁_inv₁ ⟨i, rfl⟩)

/-- The level-three cells of input B: only `b₁`. -/
theorem grade3_cases₁ (c : Cell C₁) (h : C₁.grade c = 3) : c = family₁.e b₁X₁ := by
  have hc : family₁.cellX (family₁.e.symm c) = (Finset.univ, 3) := by
    rw [← Family.cell_eq]
    refine Prod.ext ?_ h
    apply Finset.eq_univ_of_card
    rw [Fintype.card_fin]
    have h3 := C₁.grade_le_card_scope c
    rw [h] at h3
    exact le_antisymm ((Finset.card_le_univ _).trans (by simp)) h3
  rcases hw : family₁.e.symm c with p | H | s | a
  · exact absurd (congrArg Prod.fst (hw ▸ hc)) (Prop3.scope_ne_univ p)
  · exact absurd (show (1 : ℕ) = 3 from congrArg Prod.snd (hw ▸ hc)) (by decide)
  · exact absurd (show (2 : ℕ) = 3 from congrArg Prod.snd (hw ▸ hc)) (by decide)
  · have e : a = ⟨b₁, Finset.mem_singleton_self _⟩ := Subtype.ext (Finset.mem_singleton.mp a.2)
    rw [← Equiv.apply_symm_apply family₁.e c, hw, e]

/-- **Locality at a cell of input B of grade at most two**: everything below is an image. -/
theorem ext₁_locality_low {p : C₁.below (Finset.univ, 3) → ExtOrd}
    (hp : RespectsSemanticsBelow family₁.rows (Finset.univ, 3) p) (x₁ x₂ : ExtOrd)
    (c : C₁.below (Finset.univ, 3)) (hc : C₁.grade c.1 ≤ 2) :
    TransformsTo (fun d : C₂.below (C₂.cell (embBelow₁ c).1) => C₂.grade d.1)
      (family₂.rows.E (embBelow₁ c).1)
      (fun d => min (ext₁ p x₁ x₂ (CellScheme.below.incl (embBelow₁ c) d))
        (ext₁ p x₁ x₂ (embBelow₁ c))) := by
  classical
  have hgr : ∀ d : C₂.below (C₂.cell (embBelow₁ c).1), C₂.grade d.1 ≤ 2 := by
    intro d
    have h := d.2.2
    change C₂.grade d.1 ≤ C₂.grade (emb₁ c.1) at h
    have h' : C₂.grade (emb₁ c.1) = C₁.grade c.1 := by
      change (C₂.cell (emb₁ c.1)).2 = (C₁.cell c.1).2; rw [cell_emb₁]
    rw [h'] at h
    exact h.trans hc
  have himg : ∀ d : C₂.below (C₂.cell (embBelow₁ c).1), ∃ i, emb₁ i = d.1 :=
    fun d => exists_emb₁_of_grade_le_two d.1 (hgr d)
  have hmem : ∀ d : C₂.below (C₂.cell (embBelow₁ c).1),
      GradedLe (C₁.cell (inv₁ d.1)) (C₁.cell c.1) := by
    intro d
    have h := d.2
    change GradedLe (C₂.cell d.1) (C₂.cell (emb₁ c.1)) at h
    rw [← emb₁_inv₁ (himg d), cell_emb₁, cell_emb₁] at h
    exact h
  let ψ : C₂.below (C₂.cell (embBelow₁ c).1) → C₁.below (C₁.cell c.1) := fun d =>
    ⟨inv₁ d.1, hmem d⟩
  have key := (hp.locality c).reindex ψ
  refine transformsTo_congr ?_ ?_ ?_ key
  · funext d
    change C₁.grade (inv₁ d.1) = C₂.grade d.1
    change (C₁.cell (inv₁ d.1)).2 = (C₂.cell d.1).2
    rw [← cell_emb₁, emb₁_inv₁ (himg d)]
  · funext d
    obtain ⟨i, hi⟩ := himg d
    have hinv : inv₁ d.1 = i := by rw [← hi, inv₁_emb₁]
    change family₁.rowX (family₁.e.symm c.1) (family₁.e.symm (inv₁ d.1)) =
      family₂.rowX (family₂.e.symm (emb₁ c.1)) (family₂.e.symm d.1)
    rw [hinv, ← hi]
    change _ = family₂.rowX (family₂.e.symm (family₂.e _)) (family₂.e.symm (family₂.e _))
    rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply, rowX_embX₁]
  · funext d
    change min (p (CellScheme.below.incl c (ψ d))) (p c) =
      min (ext₁ p x₁ x₂ (CellScheme.below.incl (embBelow₁ c) d)) (ext₁ p x₁ x₂ (embBelow₁ c))
    rw [ext₁_emb]
    have e : CellScheme.below.incl (embBelow₁ c) d = embBelow₁ (CellScheme.below.incl c (ψ d)) := by
      apply Subtype.ext
      change d.1 = emb₁ (inv₁ d.1)
      rw [emb₁_inv₁ (himg d)]
    rw [e, ext₁_emb]

theorem grade_emb₁' (c : C₁.below (Finset.univ, 3)) : C₂.grade (embBelow₁ c).1 = C₁.grade c.1 := by
  change (C₂.cell (emb₁ c.1)).2 = (C₁.cell c.1).2
  rw [cell_emb₁]

theorem grade_a₁ : C₂.grade (cell₂ a₁X).1 = 3 := by
  change (C₂.cell (family₂.e a₁X)).2 = 3
  rw [Family.cell_e]; rfl
theorem grade_a₂ : C₂.grade (cell₂ a₂X).1 = 3 := by
  change (C₂.cell (family₂.e a₂X)).2 = 3
  rw [Family.cell_e]; rfl

/-- **The extension respects the three-cell family**, from a mixed witness. -/
theorem respects_ext₁ {p : C₁.below (Finset.univ, 3) → ExtOrd}
    (hp : RespectsSemanticsBelow family₁.rows (Finset.univ, 3) p) {g : ℕ → ExtOrd}
    {σ : ExtOrd → ExtOrd} {x₁ x₂ : ExtOrd} (mw : MixedWitness p g σ x₁ x₂) :
    RespectsSemanticsBelow family₂.rows (Finset.univ, 3) (ext₁ p x₁ x₂) where
  orderly d := by
    rcases cases₂' d with ⟨c, rfl⟩ | rfl | rfl
    · have := hp.orderly c
      dsimp only at this ⊢
      rw [ext₁_emb, grade_emb₁']
      exact this
    · dsimp only
      rw [ext₁_a₁, grade_a₁]
      exact mw.x₁_vis.symm
    · dsimp only
      rw [ext₁_a₂, grade_a₂]
      exact mw.x₂_vis.symm
  locality Sig := by
    rcases cases₂' Sig with ⟨c, rfl⟩ | rfl | rfl
    · by_cases hc : C₁.grade c.1 ≤ 2
      · exact ext₁_locality_low hp x₁ x₂ c hc
      · have h3 : C₁.grade c.1 = 3 := by
          have := (C₁.grade_le_card_scope c.1).trans
            ((Finset.card_le_univ _).trans (by simp : Fintype.card (Fin 3) ≤ 3))
          omega
        have hcb : c = cell₁ b₁X₁ := Subtype.ext (grade3_cases₁ c.1 h3)
        subst hcb
        have e : embBelow₁ (cell₁ b₁X₁) = cell₂ b₁X := by rw [embBelow₁_cell₁, embX₁_b₁]
        rw [e]
        exact mw.locality_b₁
    · exact mw.locality_a₁ hp
    · exact mw.locality_a₂ hp
  availability Sig Xi₀ hs hg := by
    by_cases hc : C₂.cell Sig.1 = C₂.cell Xi₀.1
    · exact ⟨Sig, hc, le_rfl⟩
    · have hne3 : C₂.grade Sig.1 ≠ 3 := by
        intro h3
        apply hc
        rw [cell_eq_univ_of_grade3₂ _ h3, cell_eq_univ_of_grade3₂ _ (hg ▸ h3)]
      rcases cases₂' Sig with ⟨c, rfl⟩ | rfl | rfl
      · rcases cases₂' Xi₀ with ⟨c', rfl⟩ | rfl | rfl
        · obtain ⟨Xi, hcell, hle⟩ := hp.availability c c'
            (by
              have := hs
              change (C₂.cell (emb₁ c.1)).1 ⊆ (C₂.cell (emb₁ c'.1)).1 at this
              rw [cell_emb₁, cell_emb₁] at this
              exact this)
            (by
              have := hg
              rw [grade_emb₁', grade_emb₁'] at this
              exact this)
          refine ⟨embBelow₁ Xi, ?_, ?_⟩
          · change C₂.cell (emb₁ Xi.1) = C₂.cell (emb₁ c'.1)
            rw [cell_emb₁, cell_emb₁]; exact hcell
          · rw [ext₁_emb, ext₁_emb]; exact hle
        · exact absurd (hg.trans grade_a₁) hne3
        · exact absurd (hg.trans grade_a₂) hne3
      · exact absurd grade_a₁ hne3
      · exact absurd grade_a₂ hne3

end Respect

/-! ## The main theorem -/

section Main

theorem v₀_lt_ξ : v₀ < ofOrd (Ordinal.omega0 * (1 : ℕ) + (4 : ℕ)) := by
  rw [v₀_eq, ofOrd_lt_ofOrd]
  exact add_lt_add_right (Nat.cast_lt.mpr (by decide : (1 : ℕ) < 4) :
    ((1 : ℕ) : Ordinal) < (4 : ℕ)) _
theorem η₁_lt_ξ : η₁ < ofOrd (Ordinal.omega0 * (1 : ℕ) + (4 : ℕ)) := by
  rw [η₁_eq, ofOrd_lt_ofOrd]
  exact add_lt_add_right (Nat.cast_lt.mpr (by decide : (3 : ℕ) < 4) :
    ((3 : ℕ) : Ordinal) < (4 : ℕ)) _
theorem ξ_le_γ₀ : ofOrd (Ordinal.omega0 * (1 : ℕ) + (4 : ℕ)) ≤ γ₀ := le_rfl
theorem ξ_le_γ₁ : ofOrd (Ordinal.omega0 * (1 : ℕ) + (4 : ℕ)) ≤ γ₁ := γ₀_le_γ₁
theorem fp_ξ : 3 < finitePart (Ordinal.omega0 * (1 : ℕ) + (4 : ℕ)) := by
  rw [finitePart_mul_add]; decide

theorem le_η₁_of_lt_ξ {a : ExtOrd} (h : a < ofOrd (Ordinal.omega0 * (1 : ℕ) + (4 : ℕ))) :
    a ≤ η₁ := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
  · exact bot_le
  · exact absurd h (not_lt.mpr le_top)
  · rw [η₁_eq, ofOrd_le_ofOrd]
    have this := ofOrd_lt_ofOrd.mp h
    have e : ((4 : ℕ) : Ordinal) = ((3 : ℕ) : Ordinal) + 1 := Nat.cast_succ 3
    rw [e, ← add_assoc] at this
    exact Order.lt_add_one_iff.mp this

theorem inTail_γ₀ : InTail (Ordinal.omega0 * (1 : ℕ) + (4 : ℕ)) γ₀ := ⟨_, rfl, le_rfl, rfl⟩

theorem not_inTail_γ₁ : ¬ InTail (Ordinal.omega0 * (1 : ℕ) + (4 : ℕ)) γ₁ := by
  rintro ⟨β, hβ, h1, h2⟩
  have hβ' : Ordinal.omega0 * (2 : ℕ) + (3 : ℕ) = β := ofOrd_inj.mp hβ
  subst hβ'
  rw [limitPart_mul_add, limitPart_mul_add] at h2
  have := blockIdx_mono h1
  rw [blockIdx_mul_add, blockIdx_mul_add] at this
  have h' : (1 : ℕ) ≤ 2 := Nat.cast_le.mp this
  -- the limit parts differ: `ω·2 ≠ ω·1`
  have hc := congrArg blockIdx h2
  have e1 : Ordinal.omega0 * (2 : ℕ) = Ordinal.omega0 * (2 : ℕ) + ((0 : ℕ) : Ordinal) := by
    rw [Nat.cast_zero, add_zero]
  have e2 : Ordinal.omega0 * (1 : ℕ) = Ordinal.omega0 * (1 : ℕ) + ((0 : ℕ) : Ordinal) := by
    rw [Nat.cast_zero, add_zero]
  rw [e1, e2, blockIdx_mul_add, blockIdx_mul_add] at hc
  exact absurd (Nat.cast_injective hc) (by decide)

/-- A value `min (σ s) (g 3)` of a witness is `3`-visible when `s` is fixed by `3`-replacement. -/
theorem Witness.vis_min {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd} (hw : Witness g σ) {s : ExtOrd}
    (hs : extVisibilityReplace s 3 3 = s) :
    extVisibilityReplace (min (σ s) (g 3)) 3 3 = min (σ s) (g 3) := by
  rcases le_total (σ s) (g 3) with h | h
  · rw [min_eq_left h]
    have := hw.clause5 s 3 h 3 le_rfl
    rw [hs] at this
    exact this.symm
  · rw [min_eq_right h]
    exact (hw.vis 3).symm

theorem vis_max {a b : ExtOrd} (ha : extVisibilityReplace a 3 3 = a)
    (hb : extVisibilityReplace b 3 3 = b) : extVisibilityReplace (max a b) 3 3 = max a b := by
  rcases le_total a b with h | h
  · rw [max_eq_right h]; exact hb
  · rw [max_eq_left h]; exact ha

/-- The sources of input B's `b₁`-row: `⊥`, the proper constant, or `b₁`'s cap. -/
theorem rowX₁_b₁_cases (y : family₁.X) :
    family₁.rowX b₁X₁ y = ⊥ ∨ family₁.rowX b₁X₁ y = v₀ ∨ family₁.rowX b₁X₁ y = γ₁ := by
  rw [rowX₁_eq, embX₁_b₁]
  rcases img_cases y with ⟨c, rfl⟩ | rfl | rfl | rfl
  · rw [embX₁, rowX_b₁_inl]
    rcases t₀_F_cases c with h | h
    · exact Or.inr (Or.inl h)
    · exact Or.inl h
  · rw [embX₁_H₀, rowX_b₁_H]; exact Or.inr (Or.inr rfl)
  · rw [embX₁_s₀, rowX_b₁_s]; exact Or.inr (Or.inr rfl)
  · rw [embX₁_b₁, rowX_b₁_b₁]; exact Or.inr (Or.inr rfl)

theorem t₀_F_s1 : t₀.F Prop3.s1 = v₀ := by
  change (if Prop3.s1.gradeP ≤ 1 then v₀ else ⊥) = v₀
  rw [ite_eq_left (by decide)]

/-- **`FaceExtB'` holds.** -/
theorem faceExtB' : FaceExtB' := by
  intro p q γ hp hq hγ hagree
  -- input B's `b₁`-locality witness, truncated above grade three
  obtain ⟨g₀, σ, hw₀, heq₀⟩ := TransformsTo.witness (hp.locality (cell₁ b₁X₁))
  set g : ℕ → ExtOrd := truncG 3 g₀ with hgdef
  have hw : Witness g σ := hw₀.truncate 3
  have hgK : ∀ k, 3 < k → g k = ⊥ := fun k hk => truncG_of_gt hk
  have heq : ∀ y : family₁.X, min (p (cell₁ y)) (p (cell₁ b₁X₁)) =
      min (σ (family₁.rowX b₁X₁ y)) (g (family₁.cellX y).2) := by
    intro y
    have hle : GradedLe (C₁.cell (family₁.e y)) (C₁.cell (cell₁ b₁X₁).1) := by
      have e : C₁.cell (cell₁ b₁X₁).1 = (Finset.univ, 3) := by
        change C₁.cell (family₁.e b₁X₁) = _
        rw [Family.cell_e family₁ b₁X₁]; rfl
      rw [e]; exact le_top₁ _
    have h := heq₀ ⟨family₁.e y, hle⟩
    dsimp only at h
    have e1 : CellScheme.below.incl (cell₁ b₁X₁) ⟨family₁.e y, hle⟩ = cell₁ y := Subtype.ext rfl
    rw [e1] at h
    change _ = min (σ (family₁.rowX (family₁.e.symm (family₁.e b₁X₁))
      (family₁.e.symm (family₁.e y)))) (g₀ (C₁.grade (family₁.e y))) at h
    rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply] at h
    have hgr : C₁.grade (family₁.e y) = (family₁.cellX y).2 := by
      change (C₁.cell (family₁.e y)).2 = _; rw [Family.cell_e]
    have hle3 : (family₁.cellX y).2 ≤ 3 := by
      have := (le_top₁ (family₁.e y)).2
      change (C₁.cell (family₁.e y)).2 ≤ 3 at this
      rw [Family.cell_e] at this; exact this
    rw [h, hgr, hgdef, truncG_of_le hle3]
  -- `q`'s `b₁`-locality witness
  obtain ⟨gq₀, σq, hwq₀, heqq₀⟩ := TransformsTo.witness (hq.locality (cell₂ b₁X))
  set gq : ℕ → ExtOrd := truncG 3 gq₀ with hgqdef
  have hwq : Witness gq σq := hwq₀.truncate 3
  have hgqK : ∀ k, 3 < k → gq k = ⊥ := fun k hk => truncG_of_gt hk
  have heqq : ∀ x : family₂.X, min (q (cell₂ x)) (q (cell₂ b₁X)) =
      min (σq (family₂.rowX b₁X x)) (gq (family₂.cellX x).2) := by
    intro x
    have hle : GradedLe (C₂.cell (family₂.e x)) (C₂.cell (cell₂ b₁X).1) := by
      have e : C₂.cell (cell₂ b₁X).1 = (Finset.univ, 3) := by
        change C₂.cell (family₂.e b₁X) = _
        rw [Family.cell_e family₂ b₁X]; rfl
      rw [e]; exact le_top₂ _
    have h := heqq₀ ⟨family₂.e x, hle⟩
    dsimp only at h
    have e1 : CellScheme.below.incl (cell₂ b₁X) ⟨family₂.e x, hle⟩ = cell₂ x := Subtype.ext rfl
    rw [e1] at h
    change _ = min (σq (family₂.rowX (family₂.e.symm (family₂.e b₁X))
      (family₂.e.symm (family₂.e x)))) (gq₀ (C₂.grade (family₂.e x))) at h
    rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply] at h
    have hle3 : (family₂.cellX x).2 ≤ 3 := by
      have := (le_top₂ (family₂.e x)).2
      change (C₂.cell (family₂.e x)).2 ≤ 3 at this
      rw [Family.cell_e] at this; exact this
    rw [h, grade_e₂, hgqdef, truncG_of_le hle3]
  -- names
  set pb := p (cell₁ b₁X₁) with hpbdef
  set qb := q (cell₂ b₁X) with hqbdef
  set q₁ := q (cell₂ a₁X) with hq₁def
  set q₂ := q (cell₂ a₂X) with hq₂def
  have hpb : pb = min (σ γ₁) (g 3) := by
    have h := heq b₁X₁
    rw [min_self, rowX₁_eq, embX₁_b₁, rowX_b₁_b₁] at h
    exact h
  have hpb_le : pb ≤ g 3 := by rw [hpb]; exact min_le_right _ _
  have hpb_le' : pb ≤ σ γ₁ := by rw [hpb]; exact min_le_left _ _
  have hqb : qb = min (σq γ₁) (gq 3) := by
    have h := heqq b₁X
    rw [min_self, rowX_b₁_b₁] at h
    exact h
  have hq1 : min q₁ qb = min (σq η₁) (gq 3) := by
    have h := heqq a₁X; rw [rowX_b₁_a₁] at h; exact h
  have hq2 : min q₂ qb = min (σq γ₀) (gq 3) := by
    have h := heqq a₂X; rw [rowX_b₁_a₂] at h; exact h
  have hq12 := q_a₁_le_a₂ hq
  have hq2b := q_a₂_le_b₁ hq
  have hq1b := q_a₁_le_b₁ hq
  have hagree' : ∀ y : family₁.X, min (q (cell₂ (embX₁ y))) γ = min (p (cell₁ y)) γ := by
    intro y
    have := hagree (cell₁ y)
    rw [embBelow₁_cell₁] at this
    exact this
  have hagree_b : min qb γ = min pb γ := by
    have := hagree' b₁X₁; rw [embX₁_b₁] at this; exact this
  have hagree_img : ∀ (x₁ x₂ : ExtOrd) (c : C₁.below (Finset.univ, 3)),
      min (ext₁ p x₁ x₂ (embBelow₁ c)) γ = min (q (embBelow₁ c)) γ := by
    intro x₁ x₂ c; rw [ext₁_emb]; exact (hagree c).symm
  have hq₁vis : extVisibilityReplace q₁ 3 3 = q₁ := by
    have := hq.orderly (cell₂ a₁X); dsimp only at this; rw [grade_a₁] at this; exact this.symm
  have hq₂vis : extVisibilityReplace q₂ 3 3 = q₂ := by
    have := hq.orderly (cell₂ a₂X); dsimp only at this; rw [grade_a₂] at this; exact this.symm
  by_cases hI : pb = qb ∧ qb ≤ γ
  · -- **Case I**: `q`'s own witness serves; the free labels are `q a₁`, `q a₂`
    obtain ⟨hpq, hqγ⟩ := hI
    have mw : MixedWitness p gq σq q₁ q₂ :=
      { wit := hwq
        hgK := hgqK
        heq := by
          intro y
          have h := heqq (embX₁ y)
          rw [cellX_embX₁] at h
          rw [rowX₁_eq, embX₁_b₁, ← h, ← hpbdef, hpq]
          have h2 := hagree' y
          calc min (p (cell₁ y)) qb = min (min (p (cell₁ y)) γ) qb := by
                rw [min_assoc, min_eq_right hqγ]
            _ = min (min (q (cell₂ (embX₁ y))) γ) qb := by rw [h2]
            _ = min (q (cell₂ (embX₁ y))) qb := by rw [min_assoc, min_eq_right hqγ]
        hx₁ := by rw [← hq1]; exact min_eq_left hq1b
        hx₂ := by rw [← hq2]; exact min_eq_left hq2b }
    refine ⟨ext₁ p q₁ q₂, respects_ext₁ hp mw, ?_, fun d => ext₁_emb p _ _ d⟩
    intro d
    rcases cases₂' d with ⟨c, rfl⟩ | rfl | rfl
    · exact hagree_img _ _ c
    · rw [ext₁_a₁]
    · rw [ext₁_a₂]
  · -- **Case II**: input B's witness, spliced at `ω+4`
    have hpbγ : γ ≤ pb := by
      by_contra hlt
      rw [not_le] at hlt
      rw [min_eq_left hlt.le] at hagree_b
      apply hI
      by_cases hqγ : qb ≤ γ
      · rw [min_eq_left hqγ] at hagree_b; exact ⟨hagree_b.symm, hqγ⟩
      · rw [not_le] at hqγ
        rw [min_eq_right hqγ.le] at hagree_b
        exact absurd hagree_b (ne_of_gt hlt)
    have hqbγ : γ ≤ qb := by
      by_contra hlt
      rw [not_le] at hlt
      rw [min_eq_left hlt.le, min_eq_right hpbγ] at hagree_b
      exact absurd hagree_b (ne_of_lt hlt)
    have hg3 : γ ≤ g 3 := hpbγ.trans hpb_le
    have hgq3 : γ ≤ gq 3 := hqbγ.trans (hqb ▸ min_le_right _ _)
    -- the `ω+1`-values agree modulo `γ`: the proper cell `s1`
    have hv₀ : min (min (σ v₀) (g 1)) γ = min (min (σq v₀) (gq 1)) γ := by
      have h1 := heq (.inl Prop3.s1)
      rw [rowX₁_eq, embX₁_b₁, show embX₁ (.inl Prop3.s1) = .inl Prop3.s1 from rfl, rowX_b₁_inl,
        t₀_F_s1] at h1
      change min (p (cell₁ (.inl Prop3.s1))) pb = min (σ v₀) (g 1) at h1
      have h2 := heqq (.inl Prop3.s1)
      rw [rowX_b₁_inl, t₀_F_s1] at h2
      change min (q (cell₂ (.inl Prop3.s1))) qb = min (σq v₀) (gq 1) at h2
      rw [← h1, ← h2, min_assoc, min_eq_right hpbγ, min_assoc, min_eq_right hqbγ]
      exact (hagree' (.inl Prop3.s1)).symm
    have horbit : min (σ η₁) γ = min (σq η₁) γ := orbit_agree hw hwq hg3 hgq3 hv₀
    -- the first free label, from input B's witness at `ω+3`
    set x₁ := min (σ η₁) (g 3) with hx₁def
    have hx₁γ : min x₁ γ = min q₁ γ := by
      have e1 : min x₁ γ = min (σ η₁) γ := by rw [hx₁def, min_assoc, min_eq_right hg3]
      have e2 : min q₁ γ = min (σq η₁) γ := by
        have h1b : q₁ ≤ qb := hq1b
        rw [← min_eq_left h1b, hq1, min_assoc, min_eq_right hgq3]
      rw [e1, e2, horbit]
    have hx₁vis : extVisibilityReplace x₁ 3 3 = x₁ := hw.vis_min evr_η₁
    set x₂p := min (σ γ₀) (g 3) with hx₂pdef
    have hx₂p_le_pb : x₂p ≤ pb := by
      rw [hpb]; exact min_le_min_right _ (hw.mono γ₀_le_γ₁)
    have hx₁_le_x₂p : x₁ ≤ x₂p := min_le_min_right _ (hw.mono η₁_le_γ₀)
    -- the second free label, reconciled with `q a₂` modulo `γ`
    set x₂ : ExtOrd := if γ ≤ q₂ then max x₂p γ else q₂ with hx₂def
    have hx₂γ : min x₂ γ = min q₂ γ := by
      rw [hx₂def]; split_ifs with h
      · rw [min_eq_right (le_max_right _ _), min_eq_right h]
      · rfl
    have hx₂_le_pb : x₂ ≤ pb := by
      rw [hx₂def]; split_ifs with h
      · exact max_le hx₂p_le_pb hpbγ
      · rw [not_le] at h; exact h.le.trans hpbγ
    have hx₂vis : extVisibilityReplace x₂ 3 3 = x₂ := by
      rw [hx₂def]; split_ifs with h
      · exact vis_max (hw.vis_min evr_γ₀) hγ
      · exact hq₂vis
    have hx₁_le_x₂ : x₁ ≤ x₂ := by
      rw [hx₂def]; split_ifs with h
      · exact hx₁_le_x₂p.trans (le_max_left _ _)
      · rw [not_le] at h
        have h1 : min q₁ γ = q₁ := min_eq_left (hq12.trans h.le)
        rw [h1] at hx₁γ
        by_contra hlt
        rw [not_le] at hlt
        rcases lt_or_ge x₁ γ with hx | hx
        · rw [min_eq_left hx.le] at hx₁γ
          rw [hx₁γ] at hlt
          exact absurd hlt (not_lt.mpr hq12)
        · rw [min_eq_right hx] at hx₁γ
          rw [hx₁γ] at h
          exact absurd h (not_lt.mpr hq12)
    -- the spliced witness
    have hσ' : ∃ σ' : ExtOrd → ExtOrd, Witness g σ' ∧ σ' ⊥ = ⊥ ∧ σ' v₀ = σ v₀ ∧ σ' η₁ = σ η₁ ∧
        σ' γ₁ = σ γ₁ ∧ min (σ' γ₀) (g 3) = x₂ := by
      by_cases hdir : x₂p ≤ x₂
      · -- raise
        refine ⟨raiseShifter σ (Ordinal.omega0 * (1 : ℕ) + (4 : ℕ)) x₂,
          hw.raise 3 hgK fp_ξ hx₂vis, (raiseShifter_of_lt (bot_lt_ofOrd _)).trans hw.bot,
          raiseShifter_of_lt v₀_lt_ξ, raiseShifter_of_lt η₁_lt_ξ, ?_, ?_⟩
        · by_cases hb : σ γ₁ = ⊥
          · rw [raiseShifter_of_bot hb, hb]
          · rw [raiseShifter_of_ge ξ_le_γ₁ hb]
            exact max_eq_left (hx₂_le_pb.trans hpb_le')
        · by_cases hb : σ γ₀ = ⊥
          · rw [raiseShifter_of_bot hb, min_eq_left bot_le]
            -- the `⊥`-fibre cannot be raised: the second label is `⊥` here
            have hx₂p0 : x₂p = ⊥ := by rw [hx₂pdef, hb, min_eq_left bot_le]
            have hσv : σ v₀ = ⊥ := le_bot_iff.mp (hb ▸ hw.mono v₀_le_γ₀)
            have hs1 : min (p (cell₁ (.inl Prop3.s1))) pb = ⊥ := by
              have h1 := heq (.inl Prop3.s1)
              rw [rowX₁_eq, embX₁_b₁, show embX₁ (.inl Prop3.s1) = .inl Prop3.s1 from rfl,
                rowX_b₁_inl, t₀_F_s1, hσv, min_eq_left bot_le] at h1
              exact h1
            by_cases hγ0 : γ = ⊥
            · rw [hx₂def, hγ0, ite_eq_left bot_le, hx₂p0, max_self]
            · have hγpos : ⊥ < γ := bot_lt_iff_ne_bot.mpr hγ0
              have hps1 : p (cell₁ (.inl Prop3.s1)) = ⊥ := by
                rcases min_eq_bot.mp hs1 with h | h
                · exact h
                · exact absurd (h ▸ hpbγ) (not_le.mpr hγpos)
              have hqs1 : q (cell₂ (.inl Prop3.s1)) = ⊥ := by
                have h := hagree' (.inl Prop3.s1)
                rw [hps1, min_eq_left bot_le] at h
                rcases min_eq_bot.mp h with h' | h'
                · exact h'
                · exact absurd h' hγ0
              -- `q a₂ = ⊥` from `q`'s `a₂`-locality
              obtain ⟨g₂, σ₂, hw₂, heq₂⟩ := TransformsTo.witness (hq.locality (cell₂ a₂X))
              have hle₂ : ∀ x : family₂.X,
                  GradedLe (C₂.cell (family₂.e x)) (C₂.cell (cell₂ a₂X).1) := by
                intro x
                have e : C₂.cell (cell₂ a₂X).1 = (Finset.univ, 3) := by
                  change C₂.cell (family₂.e a₂X) = _
                  rw [Family.cell_e family₂ a₂X]; rfl
                rw [e]; exact le_top₂ _
              have h₂s := heq₂ ⟨family₂.e (.inl Prop3.s1), hle₂ _⟩
              have h₂a := heq₂ ⟨family₂.e a₂X, hle₂ _⟩
              dsimp only at h₂s h₂a
              have e1 : CellScheme.below.incl (cell₂ a₂X) ⟨family₂.e (.inl Prop3.s1), hle₂ _⟩ =
                cell₂ (.inl Prop3.s1) := Subtype.ext rfl
              have e2 : CellScheme.below.incl (cell₂ a₂X) ⟨family₂.e a₂X, hle₂ _⟩ = cell₂ a₂X :=
                Subtype.ext rfl
              rw [e1] at h₂s
              rw [e2, min_self] at h₂a
              change _ = min (σ₂ (family₂.rowX (family₂.e.symm (family₂.e a₂X))
                (family₂.e.symm (family₂.e (.inl Prop3.s1))))) (g₂ (C₂.grade (family₂.e _))) at h₂s
              change _ = min (σ₂ (family₂.rowX (family₂.e.symm (family₂.e a₂X))
                (family₂.e.symm (family₂.e a₂X)))) (g₂ (C₂.grade (family₂.e _))) at h₂a
              rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply, rowX_a₂_inl, t₀_F_s1, grade_e₂,
                hqs1, min_eq_left bot_le] at h₂s
              rw [Equiv.symm_apply_apply, rowX_a₂_a₂, grade_e₂] at h₂a
              change ⊥ = min (σ₂ v₀) (g₂ 1) at h₂s
              change q₂ = min (σ₂ γ₀) (g₂ 3) at h₂a
              have hq₂0 : q₂ = ⊥ := by
                rcases min_eq_bot.mp h₂s.symm with h' | h'
                · rw [h₂a, hw₂.at_γ₀_bot h', min_eq_left bot_le]
                · rw [h₂a]
                  exact le_bot_iff.mp ((min_le_right _ _).trans ((hw₂.anti 1 3 (by decide)).trans
                    (le_of_eq h')))
              rw [hx₂def, hq₂0, ite_eq_right (fun h => absurd (le_bot_iff.mp h) hγ0)]
          · rw [raiseShifter_of_ge ξ_le_γ₀ hb]
            rcases le_total (σ γ₀) x₂ with h | h
            · rw [max_eq_right h]
              exact min_eq_left (hx₂_le_pb.trans hpb_le)
            · rw [max_eq_left h, ← hx₂pdef]
              exact le_antisymm hdir (le_min h (hx₂_le_pb.trans hpb_le))
      · -- lower
        rw [not_le] at hdir
        have hq₂γ : ¬ γ ≤ q₂ := by
          intro h
          apply absurd hdir (not_lt.mpr _)
          rw [hx₂def, ite_eq_left h]; exact le_max_left _ _
        have hx₂q : x₂ = q₂ := by rw [hx₂def, ite_eq_right hq₂γ]
        have hση : σ η₁ ≤ q₂ := by
          have hle : σ η₁ ≤ g 3 := by
            by_contra hlt
            rw [not_le] at hlt
            have : x₁ = g 3 := by rw [hx₁def, min_eq_right hlt.le]
            have h2 : x₂p ≤ g 3 := min_le_right _ _
            exact absurd (lt_of_lt_of_le hdir (h2.trans (this ▸ hx₁_le_x₂))) (lt_irrefl _)
          have : x₁ = σ η₁ := by rw [hx₁def, min_eq_left hle]
          rw [← this, ← hx₂q]; exact hx₁_le_x₂
        refine ⟨lowerShifter σ (Ordinal.omega0 * (1 : ℕ) + (4 : ℕ)) q₂,
          hw.lower 3 hgK fp_ξ hq₂vis (fun a ha => (hw.mono (le_η₁_of_lt_ξ ha)).trans hση),
          (lowerShifter_of_not_mem (not_inTail_bot _)).trans hw.bot,
          lowerShifter_of_not_mem (not_inTail_of_lt v₀_lt_ξ),
          lowerShifter_of_not_mem (not_inTail_of_lt η₁_lt_ξ),
          lowerShifter_of_not_mem not_inTail_γ₁, ?_⟩
        have hd' : q₂ ≤ x₂p := by rw [← hx₂q]; exact hdir.le
        rw [lowerShifter_of_mem inTail_γ₀, hx₂q, min_right_comm, ← hx₂pdef]
        exact min_eq_right hd'
    obtain ⟨σ', hw', hσ'bot, hσ'v₀, hσ'η₁, hσ'γ₁, hσ'γ₀⟩ := hσ'
    have mw : MixedWitness p g σ' x₁ x₂ :=
      { wit := hw'
        hgK := hgK
        heq := by
          intro y
          rw [heq y]
          rcases rowX₁_b₁_cases y with h | h | h <;> rw [h]
          · rw [hσ'bot, hw.bot]
          · rw [hσ'v₀]
          · rw [hσ'γ₁]
        hx₁ := by rw [hσ'η₁]
        hx₂ := hσ'γ₀ }
    refine ⟨ext₁ p x₁ x₂, respects_ext₁ hp mw, ?_, fun d => ext₁_emb p _ _ d⟩
    intro d
    rcases cases₂' d with ⟨c, rfl⟩ | rfl | rfl
    · exact hagree_img _ _ c
    · rw [ext₁_a₁]; exact hx₁γ
    · rw [ext₁_a₂]; exact hx₂γ

end Main

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.GradeTailRestoration
section _Consolidated_004

/-! # Restoring a lower grade under a bounded upper tail

The splice theorem uses an actual lower-domain section, not bountifulness of
the whole output. The second theorem constructs such a section by a faithful
raise. This construction restores one common saturated lower value; it does
not split distinct values that an earlier clipping identified.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GradeTailRestoration
open Transform Value ExtOrd SharpWitnessComposition
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable {sem : Semantics D} {BJ : Finset ι × ℕ} {j : ℕ}

/-- The explicit raising map fixes every value below `M`, and preserves the
`M`-cap of every input, including literal top. -/
theorem raise_cap {ξ : Ordinal.{0}} {L x : ExtOrd} :
    min (raiseShifter id ξ L x) (ofOrd ξ) = min x (ofOrd ξ) := by
  by_cases h : x < ofOrd ξ
  · rw [raiseShifter_of_lt h]; rfl
  · have hx : ofOrd ξ ≤ x := not_lt.mp h
    rw [min_eq_right hx, min_eq_right (hx.trans (le_raiseShifter id ξ L x))]

/-- Construct a lawful lower section and splice it into a bounded upper tail.
Clause 5 is supplied by `Witness.raise`; positive-cap transport handles long
semantic rows without composing faithful transformations. -/
theorem raise_lower_respects (hj : j ≤ BJ.2) {u : D.below BJ → ExtOrd}
    (hu : RespectsSemanticsBelow sem BJ u) {ξ : Ordinal.{0}} {L : ExtOrd}
    (hξ : j < finitePart ξ) (hL : SelfVis j L)
    (hbound : ∀ d, j < D.grade d.1 → u d ≤ ofOrd ξ) :
    RespectsSemanticsBelow sem BJ
      (splice u (fun d => raiseShifter id ξ L (u (lowerIncl hj d)))) := by
  have hl := hu.mono (show GradedLe (BJ.1, j) BJ from ⟨Finset.Subset.refl _, hj⟩)
  have hw := (witness_id j).raise j (fun _ h => gTop_of_gt h) hξ hL
  apply splice_respects hj hu _ hbound (fun _ => raise_cap)
  exact map_respects_of_positive_cap_agreement hl hl (fun d => d.2.2)
    (boundedMap_of_witness hw) (ofOrd_ne_bot ξ) (fun _ => raise_cap)

/-- Literal readback for one saturated value. Values strictly below the
restoration cap stay literal, while the common value `L` may be proper or top.
In particular `L` need not be visible at any of the upper grades. -/
theorem raise_readback {ξ : Ordinal.{0}} {L x : ExtOrd} (hML : ofOrd ξ ≤ L)
    (hx : x < ofOrd ξ ∨ x = L) :
    raiseShifter id ξ L (min x (ofOrd ξ)) = x := by
  rcases hx with hx | rfl
  · rw [min_eq_left hx.le, raiseShifter_of_lt hx]; rfl
  · rw [min_eq_right hML, raiseShifter_of_ge le_rfl (ofOrd_ne_bot ξ)]
    exact max_eq_right hML

/-- A constructed restoration theorem, not an assumed lower-layer lift.
The explicit restriction is one common saturated low value. Distinct lower
values above the cap require a stronger lower-layer completion theorem. -/
theorem exists_single_class_restoration (hj : j ≤ BJ.2)
    {u : D.below BJ → ExtOrd} (hu : RespectsSemanticsBelow sem BJ u)
    {ξ : Ordinal.{0}} {L : ExtOrd} (hM : SelfVis BJ.2 (ofOrd ξ))
    (hξ : j < finitePart ξ) (hL : SelfVis j L) (hML : ofOrd ξ ≤ L)
    {X : Type*} (f : X → D.below BJ) (p : X → ExtOrd)
    (hread : ∀ e, u (f e) = min (p e) (ofOrd ξ))
    (hlow : ∀ e, D.grade (f e).1 ≤ j → p e < ofOrd ξ ∨ p e = L)
    (hhigh : ∀ e, j < D.grade (f e).1 → p e ≤ ofOrd ξ) :
    ∃ r : D.below BJ → ExtOrd,
      RespectsSemanticsBelow sem BJ r ∧ (∀ e, r (f e) = p e) ∧
      (∀ d, min (r d) (ofOrd ξ) = min (u d) (ofOrd ξ)) ∧
      (∀ d, j < D.grade d.1 → r d ≤ ofOrd ξ) := by
  let v : D.below BJ → ExtOrd := fun d => min (u d) (ofOrd ξ)
  let w : D.below (BJ.1, j) → ExtOrd :=
    fun d => raiseShifter id ξ L (v (lowerIncl hj d))
  have hv : RespectsSemanticsBelow sem BJ v := hu.cap hM
  have hr := raise_lower_respects hj hv hξ hL (fun d _ => min_le_right _ _)
  refine ⟨splice v w, hr, ?_, ?_, ?_⟩
  · intro e
    by_cases he : D.grade (f e).1 ≤ j
    · rw [splice_low v w (f e) he]
      change raiseShifter id ξ L (min (u (f e)) (ofOrd ξ)) = p e
      rw [hread, min_assoc, min_self]
      exact raise_readback hML (hlow e he)
    · rw [splice_high v w (f e) he]
      change min (u (f e)) (ofOrd ξ) = p e
      rw [hread, min_assoc, min_self, min_eq_left (hhigh e (not_le.mp he))]
  · intro d
    exact (splice_cap hj (u := v) (v := w) (fun _ => raise_cap) d).trans
      (by dsimp only [v]; rw [min_assoc, min_self])
  · intro d hd
    rw [splice_high v w d (not_le.mpr hd)]
    exact min_le_right _ _

/-- A scalar map cannot undo identification of two distinct values by clipping.
This rejects that restoration recipe, not semantic lifting on a carrier. -/
theorem no_scalar_split {M x y : ExtOrd} (hx : M ≤ x) (hy : M ≤ y) (hne : x ≠ y) :
    ¬ ∃ σ : ExtOrd → ExtOrd, σ (min x M) = x ∧ σ (min y M) = y := by
  rintro ⟨σ, hσx, hσy⟩
  rw [min_eq_right hx] at hσx
  rw [min_eq_right hy] at hσy
  exact hne (hσx.symm.trans hσy)

end
end VaughtConjecture.Knight.GradeTailRestoration

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.LawfulCapping
section _Consolidated_005

/-! # Lawful capping and finite protected cutoffs

Choose permitted caps below a limit stage, preserving finite protected values.
Arbitrary observation cutoffs need not themselves preserve lawfulness.
The historical capping names are retained in their original namespace.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.FiniteCutCapping
open Value ExtOrd

/-- Capping by a nonbottom value preserves and reflects bottom. -/
theorem min_eq_bot_iff {a γ : ExtOrd} (hγ : γ ≠ ⊥) : min a γ = ⊥ ↔ a = ⊥ := by
  constructor
  · intro h
    exact (min_eq_bot.mp h).resolve_right hγ
  · rintro rfl
    exact min_eq_left bot_le

/-- Capping a respecting labelling of a whole finite scheme uses the existing lower-set
cap theorem. No new transformation witness is needed. -/
theorem respects_cap {n : ℕ} {D : SemScheme (n + 1)}
    {q : Cell D.scheme → ExtOrd} (hq : RespectsSemantics D.rows q) {γ : ExtOrd}
    (hγ : extVisibilityReplace γ (n + 1) (n + 1) = γ) :
    RespectsSemantics D.rows (fun d => min (q d) γ) :=
  ((hq.toBelow (Finset.univ, n + 1)).cap hγ).toRespects
    (StageType.gradedLe_univ_succ D.scheme)

/-- A finite family strictly below a nonzero limit has a nonbottom self-visible upper
bound still below that limit. In particular, the cap obstruction needs no extra bound
hypothesis when every old label is below a limit cut. -/
theorem exists_cap_below_limit {I : Type*} [Finite I] (p : I → ExtOrd)
    {β : Ordinal.{0}} (hβ : Order.IsSuccLimit β) (hp : ∀ d, p d < ofOrd β) (K : ℕ) :
    ∃ γ : ExtOrd, extVisibilityReplace γ K K = γ ∧ γ ≠ ⊥ ∧
      (∀ d, p d ≤ γ) ∧ γ < ofOrd β := by
  classical
  let _ := Fintype.ofFinite I
  let m : ExtOrd := max (ofOrd 0) (Finset.univ.sup p)
  have hm : m < ofOrd β := max_lt (ofOrd_lt_ofOrd.mpr hβ.pos)
    ((Finset.sup_lt_iff (bot_lt_ofOrd β)).mpr (fun d _ => hp d))
  have hm0 : ofOrd 0 ≤ m := le_max_left _ _
  have hpm : ∀ d, p d ≤ m := fun d =>
    (Finset.le_sup (Finset.mem_univ d)).trans (le_max_right _ _)
  rcases ExtOrd.cases m with hb | ht | ⟨μ, hμ⟩
  · exact False.elim ((not_ofOrd_le_bot 0) (hb ▸ hm0))
  · exact False.elim ((not_lt.mpr le_top) (ht ▸ hm))
  rw [hμ] at hm hpm
  refine ⟨ofOrd (visibilityReplace μ K K), ?_, ofOrd_ne_bot _, ?_, ?_⟩
  · rw [extVisibilityReplace_ofOrd, ofOrd_inj, visibilityReplace_self_iff]
    unfold visibilityReplace
    split_ifs with h
    · exact (finitePart_limitPart_add_nat μ K).symm ▸ le_rfl
    · exact not_lt.mp h
  · exact fun d => (hpm d).trans (le_extVisibilityReplace_self (ofOrd μ) K)
  · exact ofOrd_lt_ofOrd.mpr (visReplace_lt_of_lt_limit hβ (ofOrd_lt_ofOrd.mp hm) K K)

/-- A permitted ordinal cutoff strictly above a finite family and a requested floor.
The family may be empty; bottom labels are allowed. -/
theorem exists_ordinal_cap_below_limit {I : Type*} [Finite I] (p : I → ExtOrd)
    {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) (hp : ∀ i, p i < ofOrd α)
    {δ : Ordinal.{0}} (hδ : δ < α) (K : ℕ) :
    ∃ b : Ordinal.{0}, b < α ∧ δ < b ∧ SelfVis K (ofOrd b) ∧
      ∀ i, p i < ofOrd b := by
  classical
  let _ := Fintype.ofFinite I
  let a := max δ (Finset.univ.sup fun i => ordOf (p i))
  have ha : a < α := by
    apply max_lt hδ
    apply (Finset.sup_lt_iff hα.pos).mpr
    intro i _
    rcases ExtOrd.cases (p i) with hb | ht | ⟨μ, hμ⟩
    · have hbot : ordOf (⊥ : ExtOrd) = 0 := by
        unfold ordOf
        rw [dite_eq_right]
        rintro ⟨s, hs⟩
        exact ofOrd_ne_bot s hs.symm
      simpa only [hb, hbot] using hα.pos
    · exact (not_lt_of_ge le_top (ht ▸ hp i)).elim
    · simpa only [hμ, ordOf_ofOrd] using ofOrd_lt_ofOrd.mp (hμ ▸ hp i)
  have hab : a < a + (K + 1 : ℕ) := by
    rw [Nat.cast_add, Nat.cast_one, ← add_assoc]
    exact lt_of_le_of_lt le_self_add (lt_add_one _)
  have hb : a + (K + 1 : ℕ) < α := by
    have h : ∀ m : ℕ, a + m < α := by
      intro m
      induction m with
      | zero => simpa using ha
      | succ m ih =>
        rw [Nat.cast_succ, ← add_assoc]
        exact hα.succ_lt ih
    exact h _
  refine ⟨a + (K + 1 : ℕ), hb, (le_max_left _ _).trans_lt hab, ?_, ?_⟩
  · rw [selfVis_ofOrd_iff]
    have he : a + ((K + 1 : ℕ) : Ordinal.{0}) =
        limitPart a + ((finitePart a + (K + 1) : ℕ) : Ordinal.{0}) := by
      conv_lhs => rw [← limitPart_add_finitePart a]
      simp only [add_assoc, Nat.cast_add]
    rw [he, finitePart_limitPart_add_nat]
    omega
  · intro i
    rcases ExtOrd.cases (p i) with hb | ht | ⟨μ, hμ⟩
    · rw [hb]; exact bot_lt_ofOrd _
    · exact (not_lt_of_ge le_top (ht ▸ hp i)).elim
    · rw [hμ, ofOrd_lt_ofOrd]
      have hi := Finset.le_sup (f := fun i => ordOf (p i)) (Finset.mem_univ i)
      rw [hμ, ordOf_ofOrd] at hi
      exact (hi.trans (le_max_right _ _)).trans_lt hab

end VaughtConjecture.Knight.FiniteCutCapping

namespace VaughtConjecture.Knight.StageType
open Value ExtOrd TypeTower

/-- A lawful cutoff above every proper label of a stage type and a requested floor. -/
theorem exists_lawful_cutoff {α : LimitStage} {n : ℕ} (p : S α.1 n)
    {δ : Ordinal.{0}} (hδ : δ < α.1) (K : ℕ) :
    ∃ b : Ordinal.{0}, b < α.1 ∧ δ < b ∧ SelfVis K (ofOrd b) ∧
      ∀ d, p.label d ≠ ⊤ → p.label d < ofOrd b := by
  obtain ⟨b, hb, hδb, hvis, hp⟩ := FiniteCutCapping.exists_ordinal_cap_below_limit
    (fun d : {d : Cell p.scheme.scheme // p.label d ≠ ⊤} => p.label d.1)
    α.2 (fun d => (p.label_bound d.1).resolve_right d.2) hδ K
  exact ⟨b, hb, hδb, hvis, fun d hd => hp ⟨d, hd⟩⟩

end VaughtConjecture.Knight.StageType

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.OrbitPrefixSupport
section _Consolidated_006

/-! # Orbit-supported values survive prefix-fixing decoding

The source-prefix argument in `vc-notes/simplification/note4.md`, Section 4,
needs more than agreement on visible grid cuts: invisible auxiliary values must
come from replacement orbits represented on the proper boundary.

This module proves the scalar consequence of that support condition. A faithful
shifter which fixes the boundary and the grid below a self-visible cut fixes every
supported value below the cut. If its image of the cut reaches the cut, it retains
all supported capped readings. The suppressor bound used by clause 5 is explicit;
neither bottom reflection nor composition of transformations is assumed.

The construction of supported sections, paired normalization, and the right-filled
decoder comparison are not proved here. In particular, `Supported` is an input to
the preservation theorem, not a hidden finite-extension supply assumption.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.OrbitPrefixSupport

open Transform Value ExtOrd

variable {D : Type*} {K : ℕ} {grid : Set ExtOrd} {p : D → ExtOrd}

/-- Bottom, a designated grid value, or a replacement of a proper-boundary value.
The offset may equal the threshold; the supporting boundary value need not itself
be invisible. The finite constructor may establish a stronger support invariant. -/
def Supported (K : ℕ) (grid : Set ExtOrd) (p : D → ExtOrd) (x : ExtOrd) : Prop :=
  x = ⊥ ∨ x ∈ grid ∨ ∃ d i, i ≤ K ∧ x = extVisibilityReplace (p d) K i

/-- A replacement below a self-visible cut has its supporting value below that
cut too. This supplies the strict inequality needed to use boundary fixation. -/
theorem boundary_lt_of_orbit_lt {h : ExtOrd} (hh : SelfVis K h)
    {d : D} {i : ℕ} (hx : extVisibilityReplace (p d) K i < h) : p d < h := by
  by_contra hn
  exact (not_le_of_gt hx) (le_extVisibilityReplace_of_selfVis_le hh (le_of_not_gt hn))

/-- Clause 5 propagates fixation from the protected boundary to every supported
hidden value below the cut, including replacement endpoints. -/
theorem fixed_below {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd} (hw : Witness g σ)
    {h x : ExtOrd} (hh : SelfVis K h) (hguard : h ≤ g K)
    (hgrid : ∀ z ∈ grid, z < h → σ z = z)
    (hboundary : ∀ d, p d < h → σ (p d) = p d)
    (hs : Supported K grid p x) (hx : x < h) : σ x = x := by
  rcases hs with rfl | hs | ⟨d, i, hi, rfl⟩
  · exact hw.bot
  · exact hgrid _ hs hx
  · have hd := boundary_lt_of_orbit_lt hh hx
    have hfix := hboundary d hd
    rw [hw.clause5 (p d) K (by rw [hfix]; exact hd.le.trans hguard) i hi, hfix]

/-- Below the cut there is exact fixation; at and above it monotonicity and the
cut's image preserve the capped reading. Literal top and bottom are included. -/
theorem cap_fixed {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd} (hw : Witness g σ)
    {h x : ExtOrd} (hh : SelfVis K h) (hguard : h ≤ g K) (hreach : h ≤ σ h)
    (hgrid : ∀ z ∈ grid, z < h → σ z = z)
    (hboundary : ∀ d, p d < h → σ (p d) = p d)
    (hs : Supported K grid p x) : min (σ x) h = min x h := by
  by_cases hx : x < h
  · rw [fixed_below hw hh hguard hgrid hboundary hs hx]
  · have hle := le_of_not_gt hx
    rw [min_eq_right hle, min_eq_right (hreach.trans (hw.mono hle))]

/-- A second row with the same source prefix keeps that prefix after decoding.
Support is needed only for the protected row, not for the replacement row. -/
theorem decode_agree {X : Type*} {a b : X → ExtOrd}
    {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd} (hw : Witness g σ)
    {h : ExtOrd} (hh : SelfVis K h) (hguard : h ≤ g K) (hreach : h ≤ σ h)
    (hgrid : ∀ z ∈ grid, z < h → σ z = z)
    (hboundary : ∀ d, p d < h → σ (p d) = p d)
    (hs : ∀ x, Supported K grid p (a x))
    (hag : ∀ x, min (b x) h = min (a x) h) :
    ∀ x, min (σ (b x)) h = min (a x) h := by
  intro x
  have hmin (z : ExtOrd) : min (σ (min z h)) h = min (σ z) h := by
    rw [monotone_min_apply hw.mono, min_assoc, min_eq_right hreach]
  calc
    min (σ (b x)) h = min (σ (min (b x) h)) h := (hmin _).symm
    _ = min (σ (min (a x) h)) h := by rw [hag x]
    _ = min (σ (a x)) h := hmin _
    _ = min (a x) h := cap_fixed hw hh hguard hreach hgrid hboundary (hs x)

/-- At a positive source cut the protected lawful row repairs decoder locality
on arbitrary inherited rows. No short-source hypothesis or composition of
faithful transformations is used. Existence of the lawful coded row remains an
input; this theorem only decodes it and proves its legality and full cap agreement. -/
theorem decode_respects_of_positive_cut
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {S : CellScheme A}
    {sem : Semantics S} {BJ : Finset ι × ℕ} {a b : S.below BJ → ExtOrd}
    {σ : ExtOrd → ExtOrd} (hw : Witness (gTop K) σ)
    (ha : RespectsSemanticsBelow sem BJ a) (hb : RespectsSemanticsBelow sem BJ b)
    (hK : ∀ d : S.below BJ, S.grade d.1 ≤ K)
    {h : ExtOrd} (hh : SelfVis K h) (hpos : h ≠ ⊥) (hreach : h ≤ σ h)
    (hgrid : ∀ z ∈ grid, z < h → σ z = z)
    (hboundary : ∀ d, p d < h → σ (p d) = p d)
    (hs : ∀ d, Supported K grid p (a d))
    (hag : ∀ d, min (b d) h = min (a d) h) :
    RespectsSemanticsBelow sem BJ (fun d => σ (b d)) ∧
      ∀ d, min (σ (b d)) h = min (a d) h := by
  have hguard : h ≤ gTop K K := by rw [gTop_of_le le_rfl]; exact le_top
  have hag' := decode_agree hw hh hguard hreach hgrid hboundary hs hag
  exact ⟨SharpWitnessComposition.map_respects_of_positive_cap_agreement hb ha hK
    (SharpWitnessComposition.boundedMap_of_witness hw) hpos hag', hag'⟩

end VaughtConjecture.Knight.OrbitPrefixSupport

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.OrbitSupportSubstitution
section _Consolidated_007

/-! # Support substitution at one fixed external threshold

The ordinary receiving renderer is composed across point scopes. Its intermediate
auxiliaries are genuine values, not additional original fields. Substitution
below proves that their replacement orbits remain supported by the original
fields and the same visible grid. The endpoint offset is treated separately:
replacing an endpoint again leaves that endpoint, not the new offset.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrbitPrefixSupport
open Transform Value ExtOrd

/-- Exact replacement composition, including the terminal offset. -/
theorem replace_replace (x : ExtOrd) (K i j : ℕ) :
    extVisibilityReplace (extVisibilityReplace x K i) K j =
      extVisibilityReplace x K (if i < K then j else i) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · simp only [extVisibilityReplace_bot]
  · simp only [extVisibilityReplace_top]
  · simp only [extVisibilityReplace_ofOrd, ofOrd_inj]
    rw [visReplace_eq (visibilityReplace a K i), limitPart_visibilityReplace,
      finitePart_visibilityReplace, visReplace_eq a K]
    split_ifs <;> simp_all

/-- A visible grid value is fixed at every replacement offset. -/
theorem replace_visible {K : ℕ} {x : ExtOrd} (hx : SelfVis K x) (i : ℕ) :
    extVisibilityReplace x K i = x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact extVisibilityReplace_bot _ _
  · exact extVisibilityReplace_top _ _
  · exact extVisibilityReplace_of_le_finitePart (selfVis_ofOrd_iff.mp hx) i

theorem Supported.replace {X : Type*} {K : ℕ} {G : Set ExtOrd} {p : X → ExtOrd}
    {x : ExtOrd} (hx : Supported K G p x) (hG : ∀ z ∈ G, SelfVis K z)
    {j : ℕ} (hj : j ≤ K) : Supported K G p (extVisibilityReplace x K j) := by
  rcases hx with rfl | hx | ⟨d, i, hi, rfl⟩
  · exact Or.inl (extVisibilityReplace_bot _ _)
  · rw [replace_visible (hG _ hx)]
    exact Or.inr (Or.inl hx)
  · rw [replace_replace]
    exact Or.inr (Or.inr ⟨d, _, by split_ifs <;> assumption, rfl⟩)

/-- Flatten support through an entire intermediate physical vector. In particular
there is no assumption that its auxiliaries equal original-field readings. -/
theorem Supported.substitute {X Y : Type*} {K : ℕ} {G : Set ExtOrd}
    {p : X → ExtOrd} {q : Y → ExtOrd} {x : ExtOrd}
    (hx : Supported K G q x) (hG : ∀ z ∈ G, SelfVis K z)
    (hq : ∀ d, Supported K G p (q d)) : Supported K G p x := by
  rcases hx with hx | hx | ⟨d, i, hi, rfl⟩
  · exact Or.inl hx
  · exact Or.inr (Or.inl hx)
  · exact (hq d).replace hG hi

/-- Literal fields themselves have support, even if they are invisible. -/
theorem supported_field {X : Type*} (K : ℕ) (G : Set ExtOrd) (p : X → ExtOrd) (d : X) :
    Supported K G p (p d) := by
  rcases ExtOrd.cases (p d) with he | he | ⟨a, he⟩
  · exact Or.inl he
  · exact Or.inr (Or.inr ⟨d, K, le_rfl, by rw [he, extVisibilityReplace_top]⟩)
  · refine Or.inr (Or.inr ⟨d, min (finitePart a) K, min_le_right _ _, ?_⟩)
    rw [he, extVisibilityReplace_ofOrd, ofOrd_inj, visibilityReplace]
    split_ifs with h
    · rw [min_eq_left h.le]
      exact (decomposition a).symm
    · rfl

end VaughtConjecture.Knight.OrbitPrefixSupport

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.RightFilledGap
section _Consolidated_008

/-! # Right-filling an unused decoder gap

This is the gap arithmetic from `vc-notes/simplification/note4.md`, Section 2.
For a finite grid `G`, previous ceiling `L`, and next occupied floor `B`, the gap
is filled at `max L (floor G B)`. It stays between the two occupied pieces, reaches
every grid cut below `B`, preserves cap agreement, and introduces no unsupported
orbit or visibility defect.

These facts do not construct the paired normalization or its full decoder.
Matching the occupied groups of two profiles and locating their last common
source-grid cut remain separate obligations of the decoder comparison theorem.
The grid is explicit and finite; no nonexistent maximum below an arbitrary limit
ordinal is used. In the proposed construction it is the finite grid below the
chosen coded ceiling.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.RightFilledGap

open Transform Value ExtOrd

/-- The greatest grid value below the next floor, or bottom if none qualifies. -/
noncomputable def floor (G : Finset ExtOrd) (B : ExtOrd) : ExtOrd :=
  G.sup (fun z => if z ≤ B then z else ⊥)

theorem floor_le (G : Finset ExtOrd) (B : ExtOrd) : floor G B ≤ B := by
  apply Finset.sup_le
  intro z _
  split_ifs with hz
  · exact hz
  · exact bot_le

theorem le_floor {G : Finset ExtOrd} {h B : ExtOrd} (hh : h ∈ G) (hle : h ≤ B) :
    h ≤ floor G B := by
  unfold floor
  apply Finset.le_sup_of_le hh
  simp only [ite_eq_left hle, le_refl]

theorem floor_mono (G : Finset ExtOrd) : Monotone (floor G) := by
  intro B C hBC
  apply Finset.sup_mono_fun
  intro z _
  by_cases hz : z ≤ B
  · simp only [ite_eq_left hz, ite_eq_left (hz.trans hBC), le_refl]
  · simp only [ite_eq_right hz, bot_le]

theorem floor_eq_self {G : Finset ExtOrd} {h : ExtOrd} (hh : h ∈ G) : floor G h = h :=
  le_antisymm (floor_le G h) (le_floor hh le_rfl)

/-- The finite grid floor commutes with capping at a grid point. -/
theorem floor_cap {G : Finset ExtOrd} {h : ExtOrd} (hh : h ∈ G) (B : ExtOrd) :
    floor G (min B h) = min (floor G B) h := by
  rw [monotone_min_apply (floor_mono G), floor_eq_self hh]

/-- A finite maximum creates no extra value between the grid points. -/
theorem floor_eq_bot_or_mem (G : Finset ExtOrd) (B : ExtOrd) :
    floor G B = ⊥ ∨ floor G B ∈ G := by
  apply Finset.sup_induction (p := fun z => z = ⊥ ∨ z ∈ G)
  · exact Or.inl rfl
  · intro a ha b hb
    rcases le_total a b with hab | hba
    · simpa only [sup_eq_right.mpr hab] using hb
    · simpa only [sup_eq_left.mpr hba] using ha
  · intro z hz
    split_ifs
    · exact Or.inr hz
    · exact Or.inl rfl

/-- The right-filled value of an unused strip. -/
noncomputable def fill (G : Finset ExtOrd) (L B : ExtOrd) : ExtOrd := max L (floor G B)

theorem le_fill (G : Finset ExtOrd) (L B : ExtOrd) : L ≤ fill G L B := le_max_left _ _

theorem fill_le {G : Finset ExtOrd} {L B : ExtOrd} (hLB : L ≤ B) : fill G L B ≤ B :=
  max_le hLB (floor_le G B)

/-- Filling from the right reaches the cut even when the preceding ceiling is
strictly below it. This is the gap preceding a changed upper orbit. -/
theorem cut_le_fill {G : Finset ExtOrd} {h L B : ExtOrd} (hh : h ∈ G) (hB : h ≤ B) :
    h ≤ fill G L B := (le_floor hh hB).trans (le_max_right _ _)

/-- Two corresponding unused strips agree under a grid cut whenever both their
preceding ceilings and following floors agree under that cut. -/
theorem fill_cap_agree {G : Finset ExtOrd} {h L L' B B' : ExtOrd} (hh : h ∈ G)
    (hL : min L h = min L' h) (hB : min B h = min B' h) :
    min (fill G L B) h = min (fill G L' B') h := by
  have hf : min (floor G B) h = min (floor G B') h := by
    rw [← floor_cap hh, ← floor_cap hh, hB]
  simp only [fill, min_max_distrib_right]
  rw [hL, hf]

/-- If both next occupied pieces begin above the cut, no agreement of the earlier
ceilings is needed: both gaps already reach the cut. -/
theorem fill_cap_eq_of_next_ge {G : Finset ExtOrd} {h L L' B B' : ExtOrd}
    (hh : h ∈ G) (hB : h ≤ B) (hB' : h ≤ B') :
    min (fill G L B) h = min (fill G L' B') h := by
  rw [min_eq_right (cut_le_fill hh hB), min_eq_right (cut_le_fill hh hB')]

theorem fill_selfVis {G : Finset ExtOrd} {K : ℕ} {L B : ExtOrd}
    (hL : SelfVis K L) (hG : ∀ z ∈ G, SelfVis K z) : SelfVis K (fill G L B) := by
  have hf : SelfVis K (floor G B) := by
    rcases floor_eq_bot_or_mem G B with hbot | hmem
    · rw [hbot]; exact extVisibilityReplace_bot K K
    · exact hG _ hmem
  rcases le_total L (floor G B) with h | h
  · rw [fill, max_eq_right h]; exact hf
  · rw [fill, max_eq_left h]; exact hL

/-- Right-filling preserves the boundary-orbit support invariant: it returns the
previous supported ceiling, a grid value, or bottom. -/
theorem fill_supported {D : Type*} {G : Finset ExtOrd} {K : ℕ} {p : D → ExtOrd}
    {L B : ExtOrd} (hL : OrbitPrefixSupport.Supported K (G : Set ExtOrd) p L) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (fill G L B) := by
  rcases le_total L (floor G B) with h | h
  · rw [fill, max_eq_right h]
    rcases floor_eq_bot_or_mem G B with hbot | hmem
    · exact Or.inl hbot
    · exact Or.inr (Or.inl hmem)
  · rw [fill, max_eq_left h]; exact hL

end VaughtConjecture.Knight.RightFilledGap

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.SingleFaceTailRestoration
section _Consolidated_009

/-! # Literal single-face restoration from a predecessor lifting clause

The lower ambient is constructed by restricting the capped lawful section.
Lower values need not be equal, bounded by the owner, visible upstairs, or
proper. The unchanged upper tail is bounded by the restoration cap.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.SingleFaceTailRestoration
open Transform Value ExtOrd GradeTailRestoration CoatomBoundaryExtension
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) {C B : Finset ι} {j : ℕ} (hCB : C ⊆ B)

/-- Internal restoration producer. Only the lower lifting clause is used;
no lifting property of the upper output or scalar unsaturation is assumed. -/
theorem exists_restore
    (hlift : CappedLift sem (show GradedLe (C, j) (B, j) from ⟨hCB, le_rfl⟩))
    {p : D.below (C, j + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (C, j + 1) p)
    {u : D.below (B, j + 1) → ExtOrd}
    (hu : RespectsSemanticsBelow sem (B, j + 1) u)
    {M : ExtOrd} (hM : SelfVis (j + 1) M)
    (hread : ∀ e, u (CellScheme.below.mono
      (show GradedLe (C, j + 1) (B, j + 1) from ⟨hCB, le_rfl⟩) e) = min (p e) M)
    (hhigh : ∀ e : D.below (C, j + 1), D.grade e.1 = j + 1 → p e ≤ M) :
    ∃ r : D.below (B, j + 1) → ExtOrd,
      RespectsSemanticsBelow sem (B, j + 1) r ∧
      (∀ e, r (CellScheme.below.mono
        (show GradedLe (C, j + 1) (B, j + 1) from ⟨hCB, le_rfl⟩) e) = p e) ∧
      (∀ d, min (r d) M = min (u d) M) ∧
      ∀ d, j < D.grade d.1 → r d ≤ M := by
  let v := fun d => min (u d) M
  have hv : RespectsSemanticsBelow sem (B, j + 1) v := hu.cap hM
  let hC : GradedLe (C, j) (C, j + 1) := ⟨Finset.Subset.refl _, Nat.le_succ j⟩
  let hB : GradedLe (B, j) (B, j + 1) := ⟨Finset.Subset.refl _, Nat.le_succ j⟩
  let hl : GradedLe (C, j) (B, j) := ⟨hCB, le_rfl⟩
  let pl := p ∘ CellScheme.below.mono hC
  let ql := v ∘ CellScheme.below.mono hB
  have hag (d : D.below (C, j)) :
      min (ql (CellScheme.below.mono hl d)) M = min (pl d) M := by
    change min (min (u _) M) M = min (p _) M
    have hh := congrArg (fun z => min (min z M) M) (hread (CellScheme.below.mono hC d))
    exact hh.trans (by rw [min_assoc, min_self, min_assoc, min_self])
  obtain ⟨w, hw, hwcap, hwread⟩ := hlift pl ql M (hp.mono hC) (hv.mono hB)
    (hM.mono (Nat.le_succ j)) hag
  refine ⟨splice v w, splice_respects (Nat.le_succ j) hv hw
    (fun _ _ => min_le_right _ _) hwcap, ?_, ?_, ?_⟩
  · intro e
    by_cases he : D.grade e.1 ≤ j
    · rw [splice_low v w _ he]
      exact hwread ⟨e.1, e.2.1, he⟩
    · rw [splice_high v w _ he]
      change min (u _) M = p e
      have hg : D.grade e.1 = j + 1 := by
        have hb : D.grade e.1 ≤ j + 1 := e.2.2
        omega
      rw [hread e, min_assoc, min_self, min_eq_left (hhigh e hg)]
  · intro d
    exact (splice_cap (Nat.le_succ j) hwcap d).trans
      (show min (min (u d) M) M = min (u d) M by rw [min_assoc, min_self])
  · intro d hd
    rw [splice_high v w d (not_le.mpr hd)]
    exact min_le_right _ _

/-- Inactive upper prescriptions lift directly from an arbitrary lawful
ambient. This includes bottom and top caps and an empty upper-owner set. -/
theorem exists_inactive
    (hlift : CappedLift sem (show GradedLe (C, j) (B, j) from ⟨hCB, le_rfl⟩))
    {p : D.below (C, j + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (C, j + 1) p)
    {q : D.below (B, j + 1) → ExtOrd}
    (hq : RespectsSemanticsBelow sem (B, j + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (j + 1) γ)
    (hag : ∀ e, min (q (CellScheme.below.mono
      (show GradedLe (C, j + 1) (B, j + 1) from ⟨hCB, le_rfl⟩) e)) γ = min (p e) γ)
    (hhigh : ∀ e : D.below (C, j + 1), D.grade e.1 = j + 1 → p e ≤ γ) :
    ∃ r : D.below (B, j + 1) → ExtOrd,
      RespectsSemanticsBelow sem (B, j + 1) r ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ e, r (CellScheme.below.mono
        (show GradedLe (C, j + 1) (B, j + 1) from ⟨hCB, le_rfl⟩) e) = p e := by
  obtain ⟨r, hr, hread, hcap, _⟩ := exists_restore sem hCB hlift hp (hq.cap hγ) hγ hag hhigh
  exact ⟨r, hr, fun d => (hcap d).trans
    (show min (min (q d) γ) γ = min (q d) γ by rw [min_assoc, min_self]), hread⟩

end
end VaughtConjecture.Knight.SingleFaceTailRestoration

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.TwoContextAmalgam
section _Consolidated_010

/-! # The labelled amalgam of the two contexts

**The unconditional glued domain** `glueDomain : SemScheme 4` (`semSchemeGlue'` with both face
obligations proved).

**Which pairs of input labellings are simultaneously realizable.**  Rigidity (`rigidity₂`)
forces every respecting labelling of the glued domain to agree at input A's level-one witness
`H₀` and at input B's copy of it.  Input A's specified labelling `p₀` (the row of its cap `ω+4`)
reads `ω+4` there, while input B's specified labelling `p₁` (the row of its cap `ω·2+3`) reads
`ω·2+3` there: the pair `(p₀, p₁)` is **not** simultaneously realizable (`not_realizable_p₀_p₁`).

**The amalgam.**  `Q : S stage₃ 4` labels the glued domain by input B's row pulled back along the
retraction.  Its initial face is literally the labelled type `pA` of `semScheme₀` (the coface
equation `isCoface_pA_Q`), whose labels are input B's row read at input A's cells — input A with
its witnesses raised to input B's cap (`ω·2+3` at `H₀`, `s₀`; `ω+4` at `a₂`; `ω+3` at `a₁`).  Its
fresh face carries input B's specified labelling `p₁` literally, cell by cell, through the copy
embedding `copyB` (`label_copyB`, `rows_copyB`, `cell_copyB`); `typeMap` along the fresh face is
defined (`typeMap_embB`), but its value is the restriction with the induced enumeration, which is
not input B's own enumeration (the copy embedding is not monotone in the cell indices).

Not claimed: any logical extension-spectrum distinction, or realization inside fixed models.
Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

section Amalgam

/-- **The glued domain, unconditional.** -/
noncomputable def glueDomain : SemScheme 4 := semSchemeGlue' faceExtA' faceExtB'

theorem glueDomain_scheme : glueDomain.scheme = D₂ := rfl
theorem glueDomain_rows : glueDomain.rows = rows₂ := rfl

/-- The stage `ω·3`, above input B's cap. -/
noncomputable abbrev stage₃ : Ordinal.{0} := Ordinal.omega0 * (2 : ℕ) + Ordinal.omega0

theorem γ₁_lt_stage₃ : γ₁ < ofOrd stage₃ := by
  rw [γ₁_eq, ofOrd_lt_ofOrd]
  exact add_lt_add_right (Ordinal.natCast_lt_omega0 3) _

/-- Input B's row is bounded by its cap. -/
theorem rowX_b₁_le (x : family₂.X) : family₂.rowX b₁X x ≤ γ₁ := by
  rcases x with c | H | s | a
  · rw [rowX_b₁_inl]; exact (t₀.F_le c).trans γ₀_le_γ₁
  · rw [eq_H₀X, rowX_b₁_H]
  · rw [eq_s₀X, rowX_b₁_s]
  · have ha : a.1 ∈ ({a₁, a₂, b₁} : Finset (CappedCore3 Prop3.gradeP T₀)) := a.2
    rcases Finset.mem_insert.mp ha with h | h
    · have e : a = ⟨a₁, Finset.mem_insert_self _ _⟩ := Subtype.ext h
      rw [e]
      change family₂.rowX b₁X a₁X ≤ γ₁
      rw [rowX_b₁_a₁]; exact η₁_le_γ₀.trans γ₀_le_γ₁
    rcases Finset.mem_insert.mp h with h | h
    · have e : a = ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)⟩ := Subtype.ext h
      rw [e]
      change family₂.rowX b₁X a₂X ≤ γ₁
      rw [rowX_b₁_a₂]; exact γ₀_le_γ₁
    · have e : a = ⟨b₁, Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
        (Finset.mem_singleton_self _))⟩ := Subtype.ext (Finset.mem_singleton.mp h)
      rw [e]
      change family₂.rowX b₁X b₁X ≤ γ₁
      rw [rowX_b₁_b₁]

/-! ### Input B's specified labelling: the row of its cap -/

noncomputable def top₁ : Cell C₁ := family₁.e b₁X₁

theorem cell_top₁ : C₁.cell top₁ = (Finset.univ, 3) := Family.cell_e _ _

theorem hall₁ (d : Cell C₁) : GradedLe (C₁.cell d) (C₁.cell top₁) := by
  rw [cell_top₁]; exact le_top₁ d

/-- **Input B labelled by the row of its cap `b₁`.** -/
noncomputable def p₁ : S stage₃ 3 where
  scheme := semScheme₁
  label d := family₁.rows.E top₁ ⟨d, hall₁ d⟩
  label_bound d := by
    left
    change family₁.rowX (family₁.e.symm (family₁.e b₁X₁)) (family₁.e.symm d) < _
    rw [Equiv.symm_apply_apply, rowX₁_eq, embX₁_b₁]
    exact lt_of_le_of_lt (rowX_b₁_le _) γ₁_lt_stage₃
  respects := (family₁.rows_isConsistent top₁).toRespects hall₁

theorem p₁_label (x : family₁.X) : p₁.label (family₁.e x) = family₂.rowX b₁X (embX₁ x) := by
  change family₁.rowX (family₁.e.symm (family₁.e b₁X₁)) (family₁.e.symm (family₁.e x)) = _
  rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply, rowX₁_eq, embX₁_b₁]

/-! ### The amalgam's labelling: input B's row pulled back -/

theorem cell_e₂_b₁ : C₂.cell (family₂.e b₁X) = (Finset.univ, 3) := Family.cell_e _ _

theorem grade_le_three_of_not_mute {d : Cell D₂} (hd : ¬ mute₂ d) : D₂.grade d ≤ 3 := by
  by_contra h4
  rw [not_le] at h4
  have h := D₂.grade_le_card_scope d
  have hc : (D₂.scope d).card ≤ 4 := (Finset.card_le_univ _).trans (by simp)
  apply hd
  refine Prod.ext ?_ ?_
  · apply Finset.eq_univ_of_card; rw [Fintype.card_fin]; change (D₂.scope d).card = 4; omega
  · change D₂.grade d = 4; omega

theorem hret₂ {d : Cell D₂} (hd : ¬ mute₂ d) :
    GradedLe (C₂.cell (ret₂ d)) (C₂.cell (family₂.e b₁X)) := by
  rw [cell_e₂_b₁]
  refine ⟨Finset.subset_univ _, ?_⟩
  change C₂.grade (ret₂ d) ≤ 3
  rw [← grade_ret₂ d hd]
  exact grade_le_three_of_not_mute hd

/-- **The labelling of the glued domain**: input B's row at the retraction, `⊥` at the mute cell. -/
noncomputable def labelQ (d : Cell D₂) : ExtOrd :=
  if hd : mute₂ d then ⊥ else family₂.rows.E (family₂.e b₁X) ⟨ret₂ d, hret₂ hd⟩

theorem labelQ_of_not_mute {d : Cell D₂} (hd : ¬ mute₂ d) :
    labelQ d = family₂.rows.E (family₂.e b₁X) ⟨ret₂ d, hret₂ hd⟩ := by
  unfold labelQ; rw [dite_of_neg hd]

theorem labelQ_of_mute {d : Cell D₂} (hd : mute₂ d) : labelQ d = ⊥ := by
  unfold labelQ; rw [dite_of_pos hd]

theorem labelQ_eq_rowX {d : Cell D₂} (hd : ¬ mute₂ d) :
    labelQ d = family₂.rowX b₁X (family₂.e.symm (ret₂ d)) := by
  rw [labelQ_of_not_mute hd]
  change family₂.rowX (family₂.e.symm (family₂.e b₁X)) _ = _
  rw [Equiv.symm_apply_apply]

theorem labelQ_lt_stage (d : Cell D₂) : labelQ d < ofOrd stage₃ := by
  by_cases hd : mute₂ d
  · rw [labelQ_of_mute hd]; exact bot_lt_ofOrd _
  · rw [labelQ_eq_rowX hd]; exact lt_of_le_of_lt (rowX_b₁_le _) γ₁_lt_stage₃

/-- The fresh copy of `b₁` at full scope: its row is the labelling. -/
noncomputable def ub₁ : Cell D₂ :=
  Fin.natAdd C₀.card ((Fintype.equivFin New₂) (.inr (.inl ⟨family₂.e b₁X, by
    change (C₂.cell (family₂.e b₁X)).1 = _; rw [cell_e₂_b₁]⟩)))

theorem cell_ub₁ : D₂.cell ub₁ = (Finset.univ, 3) := by
  unfold ub₁
  rw [D₂_cell_natAdd, Equiv.symm_apply_apply]
  change (Finset.univ, (C₂.cell (family₂.e b₁X)).2) = _
  rw [cell_e₂_b₁]

theorem ret₂_ub₁ : ret₂ ub₁ = family₂.e b₁X := by
  unfold ub₁; rw [ret₂_natAdd, Equiv.symm_apply_apply]; rfl

theorem not_mute_ub₁ : ¬ mute₂ ub₁ := by
  intro h
  change D₂.cell ub₁ = _ at h
  rw [cell_ub₁] at h
  exact absurd (congrArg Prod.snd h) (by decide)

theorem below_ub₁ {d : Cell D₂} (hd : ¬ mute₂ d) : GradedLe (D₂.cell d) (D₂.cell ub₁) := by
  rw [cell_ub₁]
  refine ⟨Finset.subset_univ _, ?_⟩
  change D₂.grade d ≤ 3
  rw [grade_ret₂ d hd]
  exact (hret₂ hd).2.trans (by rw [cell_e₂_b₁])

theorem rows₂_ub₁ (d : D₂.below (D₂.cell ub₁)) : rows₂.E ub₁ d = labelQ d.1 := by
  have hd : ¬ mute₂ d.1 := hmute_below₂ ub₁ d.1 not_mute_ub₁ d.2
  rw [rows₂_E_of_not_mute not_mute_ub₁, labelQ_of_not_mute hd]
  exact family₂.rows.E_congr' ret₂_ub₁ rfl

/-- **The labelled amalgam.** -/
noncomputable def Q : S stage₃ 4 where
  scheme := glueDomain
  label := labelQ
  label_bound d := Or.inl (labelQ_lt_stage d)
  respects := by
    have hu := rows₂_isConsistent ub₁
    refine ⟨?_, ?_, ?_⟩
    · intro d
      by_cases hd : mute₂ d
      · rw [labelQ_of_mute hd]; exact (extVisibilityReplace_bot _ _).symm
      · have := hu.orderly ⟨d, below_ub₁ hd⟩
        dsimp only at this
        erw [rows₂_ub₁] at this
        exact this
    · intro Sig
      by_cases hSig : mute₂ Sig
      · refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
        funext d
        rw [labelQ_of_mute hSig, min_eq_right bot_le]
      · have key := hu.locality ⟨Sig, below_ub₁ hSig⟩
        refine transformsTo_congr rfl rfl ?_ key
        funext d
        erw [rows₂_ub₁, rows₂_ub₁]
        rfl
    · intro Sig Xi₀ hs hg
      by_cases hSig : mute₂ Sig
      · have hXi : mute₂ Xi₀ := by
          change D₂.cell Xi₀ = _
          change D₂.cell Sig = _ at hSig
          have hs' : Finset.univ ⊆ D₂.scope Xi₀ := by
            have := hs; change (D₂.cell Sig).1 ⊆ _ at this; rw [hSig] at this; exact this
          have hg' : D₂.grade Xi₀ = 4 := by
            have := hg; change (D₂.cell Sig).2 = _ at this; rw [hSig] at this; exact this.symm
          exact Prod.ext (Finset.univ_subset_iff.mp hs') hg'
        refine ⟨Xi₀, rfl, ?_⟩
        rw [labelQ_of_mute hSig]; exact bot_le
      · have hXi : ¬ mute₂ Xi₀ := by
          intro hXi
          apply hSig
          change D₂.cell Xi₀ = _ at hXi
          change D₂.cell Sig = _
          have hg' : D₂.grade Sig = 4 := by
            have := hg; change _ = (D₂.cell Xi₀).2 at this; rw [hXi] at this; exact this
          have hs' : D₂.scope Sig = Finset.univ := by
            apply Finset.eq_univ_of_card
            have := D₂.grade_le_card_scope Sig
            have h4' : (D₂.scope Sig).card ≤ 4 := (Finset.card_le_univ _).trans (by simp)
            rw [Fintype.card_fin]; omega
          exact Prod.ext hs' hg'
        obtain ⟨Xi, hcell, hle⟩ := hu.availability ⟨Sig, below_ub₁ hSig⟩ ⟨Xi₀, below_ub₁ hXi⟩ hs hg
        refine ⟨Xi.1, hcell, ?_⟩
        erw [rows₂_ub₁, rows₂_ub₁] at hle; exact hle

theorem Q_label (d : Cell D₂) : Q.label d = labelQ d := rfl

/-! ### The initial face: input A with its witnesses raised to input B's cap -/

/-- Input A's cells, labelled by input B's row. -/
noncomputable def labelA (i : Cell C₀) : ExtOrd := family₂.rowX b₁X (embX₀ (family₀.e.symm i))

theorem labelQ_castAdd (i : Cell C₀) : labelQ (Fin.castAdd (Fintype.card New₂) i) = labelA i := by
  rw [labelQ_eq_rowX (not_mute₂_castAdd i), ret₂_castAdd]
  change family₂.rowX b₁X (family₂.e.symm (family₂.e _)) = _
  rw [Equiv.symm_apply_apply]
  rfl

/-- The restricted domain of the amalgam along the initial face is input A's domain. -/
theorem glueDomain_restrict : glueDomain.restrictFace Fin.castSuccEmb vis₂ = semScheme₀ := by
  refine SemScheme.ext_of_components (congrArg CellScheme.plan hE₂) (congrArg CellScheme.card hE₂)
    (fun i => CellScheme.cell_cast_of_eq hE₂ i) (fun Sig d => ?_)
  exact rows₂_restrict Sig d _

/-- Transport of respect along an equality of domains. -/
theorem RespectsSemantics.castSem {n : ℕ} {X Y : SemScheme n} (h : X = Y)
    {r : Cell X.scheme → ExtOrd} (hr : RespectsSemantics X.rows r) :
    RespectsSemantics Y.rows (fun i => r (SemScheme.castCell h.symm i)) := by
  subst h
  exact hr

theorem castCell_eq (i : Cell C₀) :
    SemScheme.castCell glueDomain_restrict.symm i = Fin.cast hcard₂.symm i := Fin.ext rfl

/-- **The initial-face labelled type**: `semScheme₀` labelled by input B's row. -/
noncomputable def pA : S stage₃ 3 where
  scheme := semScheme₀
  label := labelA
  label_bound i := Or.inl (lt_of_le_of_lt (rowX_b₁_le _) γ₁_lt_stage₃)
  respects := by
    have h' := RespectsSemantics.castSem glueDomain_restrict
      (Q.restrictFace Fin.castSuccEmb vis₂).respects
    have e : ∀ i, (Q.restrictFace Fin.castSuccEmb vis₂).label
        (SemScheme.castCell glueDomain_restrict.symm i) = labelA i := by
      intro i
      change labelQ (toCell D₂ Fin.castSuccEmb vis₂ (Fin.cast hcard₂.symm i)) = labelA i
      erw [toCell_cast₂, labelQ_castAdd]
    have e' : labelA = fun i => (StageType.restrictFace Q Fin.castSuccEmb vis₂).label
        (SemScheme.castCell glueDomain_restrict.symm i) := funext (fun i => (e i).symm)
    rw [e']
    exact h'

theorem pA_label_H₀ : pA.label (family₀.e H₀X₀) = γ₁ := by
  change family₂.rowX b₁X (embX₀ (family₀.e.symm (family₀.e H₀X₀))) = γ₁
  rw [Equiv.symm_apply_apply, embX₀_H₀, rowX_b₁_H]
theorem pA_label_a₂ : pA.label (family₀.e a₂X₀) = γ₀ := by
  change family₂.rowX b₁X (embX₀ (family₀.e.symm (family₀.e a₂X₀))) = γ₀
  rw [Equiv.symm_apply_apply, embX₀_a₂, rowX_b₁_a₂]
theorem pA_label_a₁ : pA.label (family₀.e a₁X₀) = η₁ := by
  change family₂.rowX b₁X (embX₀ (family₀.e.symm (family₀.e a₁X₀))) = η₁
  rw [Equiv.symm_apply_apply, embX₀_a₁, rowX_b₁_a₁]

/-- **The literal coface equation for the initial face.** -/
theorem isCoface_pA_Q : IsCoface pA Q := by
  change typeMap Fin.castSuccEmb Q = some pA
  rw [typeMap_eq_some _ _ vis₂]
  congr 1
  refine StageType.ext_of_components (congrArg CellScheme.plan hE₂) (congrArg CellScheme.card hE₂)
    (fun i => CellScheme.cell_cast_of_eq hE₂ i) (fun i => ?_) (fun Sig d => ?_)
  · change labelQ (toCell D₂ Fin.castSuccEmb vis₂ (Fin.cast hcard₂.symm i)) = labelA i
    erw [toCell_cast₂, labelQ_castAdd]
  · exact rows₂_restrict Sig d _

/-! ### The fresh face: input B's specified labelling, cell by cell -/

theorem le_fold_B (c : Cell C₁) :
    GradedLe (C₁.cell c) (({1, 2, 3} : Finset (Fin 4)).image fold, 3) := by
  rw [image_fold_one_two_three]; exact le_top₁ c

/-- **The copy embedding** of input B's cells into the fresh face. -/
noncomputable def copyB (c : Cell C₁) : Cell D₂ :=
  (Classical.choose (retB_surj B_face_mem zero_not_mem_B ⟨c, le_fold_B c⟩)).1

theorem copyB_mem (c : Cell C₁) : GradedLe (D₂.cell (copyB c)) ({1, 2, 3}, 3) :=
  (Classical.choose (retB_surj B_face_mem zero_not_mem_B ⟨c, le_fold_B c⟩)).2

theorem retB_copyB (c : Cell C₁) : retB (copyB c) = c :=
  Classical.choose_spec (retB_surj B_face_mem zero_not_mem_B ⟨c, le_fold_B c⟩)

theorem ret₂_copyB (c : Cell C₁) : ret₂ (copyB c) = emb₁ c := by
  have := ret₂_eq_emb₁_retB zero_not_mem_B ⟨copyB c, copyB_mem c⟩
  rw [retB_copyB] at this
  exact this

theorem not_mute_copyB (c : Cell C₁) : ¬ mute₂ (copyB c) :=
  not_mute₂_of_B zero_not_mem_B ⟨copyB c, copyB_mem c⟩

/-- The copy's graded index folds to the cell's. -/
theorem cell_copyB (c : Cell C₁) :
    C₁.cell c = ((D₂.scope (copyB c)).image fold, D₂.grade (copyB c)) := by
  have h := cell_retB zero_not_mem_B ⟨copyB c, copyB_mem c⟩
  rw [retB_copyB] at h
  exact h

/-- **Literal labels on the fresh face.** -/
theorem label_copyB (c : Cell C₁) : Q.label (copyB c) = p₁.label c := by
  rw [Q_label, labelQ_eq_rowX (not_mute_copyB c), ret₂_copyB]
  change family₂.rowX b₁X (family₂.e.symm (family₂.e _)) = family₁.rows.E top₁ ⟨c, hall₁ c⟩
  rw [Equiv.symm_apply_apply]
  change _ = family₁.rowX (family₁.e.symm (family₁.e b₁X₁)) (family₁.e.symm c)
  rw [Equiv.symm_apply_apply, rowX₁_eq, embX₁_b₁]

/-- **Literal rows on the fresh face.** -/
theorem rows_copyB (Sig : Cell C₁) (d : C₁.below (C₁.cell Sig))
    (hd : GradedLe (D₂.cell (copyB d.1)) (D₂.cell (copyB Sig))) :
    rows₂.E (copyB Sig) ⟨copyB d.1, hd⟩ = family₁.rows.E Sig d :=
  rows₂_E_emb₁ (not_mute_copyB Sig) ⟨copyB d.1, hd⟩ Sig d.1 (ret₂_copyB Sig) (ret₂_copyB d.1) d.2

/-- The embedding of the fresh face. -/
def embB : Fin 3 ↪ Fin 4 :=
  ⟨fun i => if i = 0 then 3 else Fin.castSucc i, by decide⟩

theorem embB_image : Finset.univ.image embB = ({1, 2, 3} : Finset (Fin 4)) := by decide

theorem embB_mem : Finset.univ.image embB ∈ D₂.plan := by
  rw [embB_image]; exact B_face_mem

/-- `typeMap` along the fresh face is defined; its value is the restriction with the induced
enumeration. -/
theorem typeMap_embB : typeMap embB Q = some (Q.restrictFace embB embB_mem) :=
  typeMap_eq_some _ _ embB_mem

/-! ### The specified pair `(p₀, p₁)` is not simultaneously realizable -/

theorem p₀_label_H₀ : p₀.label (family₀.e H₀X₀) = γ₀ := by
  change family₀.rows.E top ⟨family₀.e H₀X₀, _⟩ = γ₀
  change family₀.rowX (family₀.e.symm (family₀.e _)) (family₀.e.symm (family₀.e H₀X₀)) = γ₀
  rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply, rowX₀_eq, embX₀_H₀]
  exact rowX_a₂_H

theorem p₁_label_H₀ : p₁.label (family₁.e H₀X₁) = γ₁ := by
  rw [p₁_label, embX₁_H₀, rowX_b₁_H]

theorem ret₂_castAdd_H₀ : ret₂ (Fin.castAdd (Fintype.card New₂) (family₀.e H₀X₀)) =
    ret₂ (copyB (family₁.e H₀X₁)) := by
  rw [ret₂_castAdd, ret₂_copyB]
  change family₂.e (embX₀ (family₀.e.symm (family₀.e H₀X₀))) =
    family₂.e (embX₁ (family₁.e.symm (family₁.e H₀X₁)))
  rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply]; rfl

theorem memA_H₀ : GradedLe (D₂.cell (Fin.castAdd (Fintype.card New₂) (family₀.e H₀X₀)))
    (Finset.univ, 3) := by
  rw [D₂_cell_castAdd, Family.cell_e]; exact ⟨Finset.subset_univ _, by decide⟩
theorem memB_H₀ : GradedLe (D₂.cell (copyB (family₁.e H₀X₁))) (Finset.univ, 3) :=
  (copyB_mem _).trans ⟨Finset.subset_univ _, le_rfl⟩

/-- **Input A's specified row and input B's specified row cannot be realized together**: every
respecting labelling of the glued domain agrees at `H₀` and at its copy (rigidity), where they
read `ω+4` and `ω·2+3`. -/
theorem not_realizable_p₀_p₁ :
    ¬ ∃ q : D₂.below (Finset.univ, 3) → ExtOrd, RespectsSemanticsBelow rows₂ (Finset.univ, 3) q ∧
      q ⟨Fin.castAdd (Fintype.card New₂) (family₀.e H₀X₀), memA_H₀⟩ =
        p₀.label (family₀.e H₀X₀) ∧
      q ⟨copyB (family₁.e H₀X₁), memB_H₀⟩ = p₁.label (family₁.e H₀X₁) := by
  rintro ⟨q, hq, h₀, h₁⟩
  have := rigidity₂ le_rfl hq ⟨Fin.castAdd (Fintype.card New₂) (family₀.e H₀X₀), memA_H₀⟩
    ⟨copyB (family₁.e H₀X₁), memB_H₀⟩ ret₂_castAdd_H₀
  rw [h₀, h₁, p₀_label_H₀, p₁_label_H₀] at this
  exact γ₁_ne_γ₀ this.symm

end Amalgam

end VaughtConjecture.Knight

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.TwoContextPrescribedPair
section _Consolidated_011

/-! # The original prescribed pair: common stage, shared-face compatibility, and the source
equations of the forced identification

**The fresh face, settled** (`reindex_p₁_Q`): input B's specified labelled type `p₁` is a
reindexing of the amalgam's fresh face `Q.restrictFace embB` through the copy embedding — the
literal face equation up to the enumeration of the cells (`typeMap_embB` gives only the
restriction with the induced enumeration; the copy embedding is not monotone in the indices).

**The original pair at a common stage**: `p₀'` is input A's specified labelling `p₀` (the row
of its cap `ω+4`) at the stage `ω·3` of `p₁`.  **Exact shared-face compatibility**
(`reindex_shared`): the restrictions of `p₀'` and of `p₁` to the shared pair `{1, 2}` are
reindexings of each other — graded indices, labels and rows agree cell by cell.  So the two
specified labellings are compatible on the shared face; the obstruction to realizing both is
not on the shared face.

**The source equations of the forced identification** (`mixed_source_eq`): every non-mute
controller of the fixed glue reads the same value at input A's level-one witness `H₀old` (on the
A face) and at its copy `H₀new` (on the fresh face), because both retract to the same cell of the
three-cell family; the controller-probe lemma turns this into `forced_identification` for every
respecting labelling, while the specified labels there differ (`specified_labels_differ`:
`ω+4` versus `ω·2+3`).  Separating the two occurrences requires mixed-controller rows reading
*different* sources there — `Knight/TwoContextSeparation.lean`.

Not claimed: any logical extension-spectrum distinction, or realization inside fixed models.
Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-! ## The fresh face, settled: input B's labelled type is a reindexing of the restriction -/

section FreshFace

theorem D₂_plan : D₂.plan = plan₄ := rfl
theorem C₁_plan : C₁.plan = Prop3.plan := rfl

theorem pullCell_embB : ∀ S ∈ plan₄, S ⊆ ({1, 2, 3} : Finset (Fin 4)) →
    (Finset.univ.filter fun i => embB i ∈ S) = S.image fold := by decide

theorem restrict_plan_embB : (D₂.restrictFace embB embB_mem).plan = Prop3.plan := by
  change ((Finset.univ : Finset (Fin 3)).powerset.filter fun C => C.image embB ∈ plan₄) =
    Prop3.plan
  decide

theorem visible_embB_iff (d : Cell D₂) :
    D₂.scope d ⊆ Finset.univ.image embB ↔ D₂.scope d ⊆ ({1, 2, 3} : Finset (Fin 4)) := by
  rw [embB_image]

/-- A cell visible on the fresh face lies below `({1,2,3}, 3)`. -/
theorem mem_face_of_visible {d : Cell D₂} (h : D₂.scope d ⊆ Finset.univ.image embB) :
    GradedLe (D₂.cell d) ({1, 2, 3}, 3) := by
  rw [visible_embB_iff] at h
  refine ⟨h, ?_⟩
  change D₂.grade d ≤ 3
  apply grade_le_three_of_not_mute
  intro hm
  change D₂.cell d = _ at hm
  have := congrArg Prod.fst hm
  change D₂.scope d = Finset.univ at this
  rw [this] at h
  exact absurd (h (Finset.mem_univ 0)) (by decide)

/-- **The copy embedding is a bijection** onto the cells visible on the fresh face. -/
noncomputable def copyEquiv :
    Cell C₁ ≃ {d : Cell D₂ // D₂.scope d ⊆ Finset.univ.image embB} :=
  Equiv.ofBijective (fun c => ⟨copyB c, (visible_embB_iff _).mpr (copyB_mem c).1⟩)
    ⟨fun c c' h => by
      have := congrArg (fun z => retB z.1) h
      simp only [retB_copyB] at this
      exact this,
     fun d => by
      refine ⟨retB d.1, Subtype.ext ?_⟩
      change copyB (retB d.1) = d.1
      have h := retB_inj zero_not_mem_B ⟨copyB (retB d.1), copyB_mem _⟩
        ⟨d.1, mem_face_of_visible d.2⟩
        (by change retB (copyB (retB d.1)) = retB d.1; rw [retB_copyB])
      exact congrArg Subtype.val h⟩

theorem copyEquiv_val (c : Cell C₁) : (copyEquiv c).1 = copyB c := rfl

/-- **The fresh face, settled**: `p₁` is a reindexing of the amalgam's restriction along the fresh
face — indices, labels and rows agree cell by cell through the copy embedding. -/
theorem reindex_p₁_Q : StageType.Reindex p₁ (Q.restrictFace embB embB_mem) := by
  refine reindex_restrictFace Q embB embB_mem p₁ copyEquiv restrict_plan_embB ?_ ?_ ?_
  · intro c
    change (Finset.univ.filter fun i => embB i ∈ D₂.scope (copyB c), D₂.grade (copyB c)) =
      C₁.cell c
    rw [pullCell_embB _ (D₂.scope_mem_plan _) (copyB_mem c).1]
    exact (cell_copyB c).symm
  · intro c
    change Q.label (copyB c) = p₁.label c
    exact label_copyB c
  · intro Sig d d' hd'
    have hd'' : d'.1 = copyB d.1 := hd'
    change rows₂.E (copyB Sig) d' = family₁.rows.E Sig d
    exact rows₂_E_emb₁ (not_mute_copyB Sig) d' Sig d.1 (ret₂_copyB Sig)
      (by rw [hd'']; exact ret₂_copyB d.1) d.2

end FreshFace

/-! ## The original pair at a common stage, and exact shared-face compatibility -/

section Shared

/-- Input A's specified row is bounded by its cap `ω+4`. -/
theorem rowX_a₂_le (y : family₂.X) : family₂.rowX a₂X y ≤ γ₀ := by
  rcases y with c | H | s | a
  · rw [rowX_a₂_inl]; exact t₀.F_le c
  · rw [eq_H₀X, rowX_a₂_H]
  · rw [eq_s₀X, rowX_a₂_s]
  · have ha : a.1 ∈ ({a₁, a₂, b₁} : Finset (CappedCore3 Prop3.gradeP T₀)) := a.2
    rcases Finset.mem_insert.mp ha with h | h
    · have e : a = ⟨a₁, Finset.mem_insert_self _ _⟩ := Subtype.ext h
      rw [e]; change family₂.rowX a₂X a₁X ≤ γ₀; rw [rowX_a₂_a₁]; exact η₁_le_γ₀
    rcases Finset.mem_insert.mp h with h | h
    · have e : a = ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)⟩ := Subtype.ext h
      rw [e]; change family₂.rowX a₂X a₂X ≤ γ₀; rw [rowX_a₂_a₂]
    · have e : a = ⟨b₁, Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
        (Finset.mem_singleton_self _))⟩ := Subtype.ext (Finset.mem_singleton.mp h)
      rw [e]; change family₂.rowX a₂X b₁X ≤ γ₀; rw [rowX_a₂_b₁]

theorem p₀_label_eq (x : family₀.X) : p₀.label (family₀.e x) = family₂.rowX a₂X (embX₀ x) := by
  change family₀.rows.E top ⟨family₀.e x, _⟩ = _
  change family₀.rowX (family₀.e.symm (family₀.e _)) (family₀.e.symm (family₀.e x)) = _
  rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply, rowX₀_eq]
  change family₂.rowX (embX₀ a₂X₀) (embX₀ x) = _
  rw [embX₀_a₂]

/-- **Input A's specified labelling at the common stage `ω·3`.** -/
noncomputable def p₀' : S stage₃ 3 where
  scheme := semScheme₀
  label := p₀.label
  label_bound d := by
    left
    rw [← Equiv.apply_symm_apply family₀.e d, p₀_label_eq]
    exact lt_of_le_of_lt (rowX_a₂_le _) (lt_of_le_of_lt γ₀_le_γ₁ γ₁_lt_stage₃)
  respects := p₀.respects

theorem p₀'_label (d : Cell C₀) : p₀'.label d = p₀.label d := rfl

/-- The shared pair `{1, 2}`, as a face of either input. -/
def fAB : Fin 2 ↪ Fin 3 := ⟨Fin.succ, Fin.succ_injective _⟩

theorem fAB_image : Finset.univ.image fAB = ({1, 2} : Finset (Fin 3)) := by decide
theorem fAB_mem₀ : Finset.univ.image fAB ∈ C₀.plan := by rw [fAB_image]; decide
theorem fAB_mem₁ : Finset.univ.image fAB ∈ C₁.plan := by rw [fAB_image]; decide

theorem exists_inl_of_scope₁ (i : Cell C₁) (h : C₁.scope i ≠ Finset.univ) :
    ∃ c, family₁.e.symm i = .inl c := by
  have hs : C₁.scope i = (family₁.cellX (family₁.e.symm i)).1 :=
    congrArg Prod.fst (Family.cell_eq family₁ i)
  rcases hw : family₁.e.symm i with c | H | s | a
  · exact ⟨c, rfl⟩
  all_goals exact absurd (by rw [hs, hw]; rfl) h

theorem scope_ne_univ_of_visible₁ {d : Cell C₁} (h : C₁.scope d ⊆ Finset.univ.image fAB) :
    C₁.scope d ≠ Finset.univ := by
  intro hu; rw [hu, fAB_image] at h; exact absurd (h (Finset.mem_univ 0)) (by decide)
theorem scope_ne_univ_of_visible₀ {d : Cell C₀} (h : C₀.scope d ⊆ Finset.univ.image fAB) :
    C₀.scope d ≠ Finset.univ := by
  intro hu; rw [hu, fAB_image] at h; exact absurd (h (Finset.mem_univ 0)) (by decide)

/-- The proper cells of input B, as cells of input A (junk on full cells). -/
noncomputable def embX₁₀ : family₁.X → family₀.X
  | .inl c => .inl c
  | .inr _ => .inr (.inr (.inr ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩))

/-- The visible cells of the two inputs on the shared pair correspond through their proper cells. -/
noncomputable def sharedEquiv :
    {d : Cell C₁ // C₁.scope d ⊆ Finset.univ.image fAB} ≃
      {d : Cell C₀ // C₀.scope d ⊆ Finset.univ.image fAB} where
  toFun d := ⟨family₀.e (embX₁₀ (family₁.e.symm d.1)), by
    obtain ⟨c, hc⟩ := exists_inl_of_scope₁ d.1 (scope_ne_univ_of_visible₁ d.2)
    rw [hc]
    change (C₀.cell (family₀.e (Sum.inl c))).1 ⊆ _
    rw [Family.cell_e]
    have := d.2
    change (C₁.cell d.1).1 ⊆ _ at this
    rw [Family.cell_eq, hc] at this
    exact this⟩
  invFun d := ⟨family₁.e (embX₀₁ (family₀.e.symm d.1)), by
    obtain ⟨c, hc⟩ := exists_inl_of_scope d.1 (scope_ne_univ_of_visible₀ d.2)
    rw [hc]
    change (C₁.cell (family₁.e (Sum.inl c))).1 ⊆ _
    rw [Family.cell_e]
    have := d.2
    change (C₀.cell d.1).1 ⊆ _ at this
    rw [Family.cell_eq, hc] at this
    exact this⟩
  left_inv d := by
    apply Subtype.ext
    obtain ⟨c, hc⟩ := exists_inl_of_scope₁ d.1 (scope_ne_univ_of_visible₁ d.2)
    change family₁.e (embX₀₁ (family₀.e.symm (family₀.e (embX₁₀ (family₁.e.symm d.1))))) = d.1
    rw [Equiv.symm_apply_apply, hc]
    change family₁.e (Sum.inl c) = d.1
    rw [← hc, Equiv.apply_symm_apply]
  right_inv d := by
    apply Subtype.ext
    obtain ⟨c, hc⟩ := exists_inl_of_scope d.1 (scope_ne_univ_of_visible₀ d.2)
    change family₀.e (embX₁₀ (family₁.e.symm (family₁.e (embX₀₁ (family₀.e.symm d.1))))) = d.1
    rw [Equiv.symm_apply_apply, hc]
    change family₀.e (Sum.inl c) = d.1
    rw [← hc, Equiv.apply_symm_apply]

theorem sharedEquiv_val (d : {d : Cell C₁ // C₁.scope d ⊆ Finset.univ.image fAB}) :
    (sharedEquiv d).1 = family₀.e (embX₁₀ (family₁.e.symm d.1)) := rfl

theorem restrict_plan_fAB : (C₀.restrictFace fAB fAB_mem₀).plan =
    (semScheme₁.restrictFace fAB fAB_mem₁).scheme.plan := rfl

/-- **Exact shared-face compatibility of the original pair**: the restriction of `p₁` to the
shared pair is a reindexing of the restriction of `p₀'` (indices, labels and rows agree cell by
cell, through the proper cells). -/
theorem reindex_shared :
    StageType.Reindex (p₁.restrictFace fAB fAB_mem₁) (p₀'.restrictFace fAB fAB_mem₀) := by
  refine reindex_restrictFace p₀' fAB fAB_mem₀ (p₁.restrictFace fAB fAB_mem₁)
    ((restrictEquiv C₁ fAB fAB_mem₁).trans sharedEquiv) rfl ?_ ?_ ?_
  · intro i
    change C₀.pullCell fAB (family₀.e (embX₁₀ (family₁.e.symm (toCell C₁ fAB fAB_mem₁ i)))) =
      C₁.pullCell fAB (toCell C₁ fAB fAB_mem₁ i)
    obtain ⟨c, hc⟩ := exists_inl_of_scope₁ _ (scope_ne_univ_of_visible₁
      (CellScheme.restrictFace.scope_toCell_subset C₁ fAB fAB_mem₁ i))
    rw [hc]
    have h1 : C₀.cell (family₀.e (embX₁₀ (Sum.inl c))) = (c.scope, c.gradeP) := Family.cell_e _ _
    have h2 : C₁.cell (toCell C₁ fAB fAB_mem₁ i) = (c.scope, c.gradeP) := by
      rw [Family.cell_eq, hc]; rfl
    change (Finset.univ.filter fun j => fAB j ∈ (C₀.cell _).1, (C₀.cell _).2) =
      (Finset.univ.filter fun j => fAB j ∈ (C₁.cell _).1, (C₁.cell _).2)
    rw [h1, h2]
  · intro i
    change p₀.label (family₀.e (embX₁₀ (family₁.e.symm (toCell C₁ fAB fAB_mem₁ i)))) =
      p₁.label (toCell C₁ fAB fAB_mem₁ i)
    obtain ⟨c, hc⟩ := exists_inl_of_scope₁ _ (scope_ne_univ_of_visible₁
      (CellScheme.restrictFace.scope_toCell_subset C₁ fAB fAB_mem₁ i))
    rw [hc, ← Equiv.apply_symm_apply family₁.e (toCell C₁ fAB fAB_mem₁ i), hc, p₁_label,
      p₀_label_eq]
    change family₂.rowX a₂X (Sum.inl c) = family₂.rowX b₁X (Sum.inl c)
    rw [rowX_a₂_inl, rowX_b₁_inl]
  · intro Sig d d' _
    change family₀.rows.E (family₀.e (embX₁₀ (family₁.e.symm (toCell C₁ fAB fAB_mem₁ Sig)))) d' =
      family₁.rows.E (toCell C₁ fAB fAB_mem₁ Sig) (belowMap C₁ fAB fAB_mem₁ Sig d)
    obtain ⟨c, hc⟩ := exists_inl_of_scope₁ _ (scope_ne_univ_of_visible₁
      (CellScheme.restrictFace.scope_toCell_subset C₁ fAB fAB_mem₁ Sig))
    change family₀.rowX (family₀.e.symm (family₀.e (embX₁₀ (family₁.e.symm
      (toCell C₁ fAB fAB_mem₁ Sig))))) (family₀.e.symm d'.1) =
      family₁.rowX (family₁.e.symm (toCell C₁ fAB fAB_mem₁ Sig))
        (family₁.e.symm (belowMap C₁ fAB fAB_mem₁ Sig d).1)
    rw [Equiv.symm_apply_apply, hc]
    rfl

end Shared

/-! ## The source equations forcing the witness-copy identification in the fixed glue -/

section Forced

/-- The two occurrences of input A's level-one witness: the old cell, and its copy on the fresh
face. -/
noncomputable def H₀old : Cell D₂ := Fin.castAdd (Fintype.card New₂) (family₀.e H₀X₀)
noncomputable def H₀new : Cell D₂ := copyB (family₁.e H₀X₁)

theorem ret₂_H₀old_new : ret₂ H₀old = ret₂ H₀new := ret₂_castAdd_H₀

/-- **The mixed-controller source equations**: every non-mute controller reads the same value at
the two occurrences, because both retract to the same cell of the three-cell family. -/
theorem mixed_source_eq (c : Cell D₂) (hc : ¬ mute₂ c)
    (hA : GradedLe (D₂.cell H₀old) (D₂.cell c)) (hB : GradedLe (D₂.cell H₀new) (D₂.cell c)) :
    rows₂.E c ⟨H₀old, hA⟩ = rows₂.E c ⟨H₀new, hB⟩ := by
  exact (rows₂_E_of_not_mute hc _).trans
    ((family₂.rows.E_congr' rfl ret₂_H₀old_new).trans (rows₂_E_of_not_mute hc _).symm)

/-- **The forced identification** (rigidity, from the source equations): every respecting
labelling of a full-scope lower set of grade at most three labels the two occurrences equally. -/
theorem forced_identification {j : ℕ} (hj : j ≤ 3) {q : D₂.below (Finset.univ, j) → ExtOrd}
    (hq : RespectsSemanticsBelow rows₂ (Finset.univ, j) q)
    (hA : GradedLe (D₂.cell H₀old) (Finset.univ, j))
    (hB : GradedLe (D₂.cell H₀new) (Finset.univ, j)) :
    q ⟨H₀old, hA⟩ = q ⟨H₀new, hB⟩ :=
  rigidity₂ hj hq _ _ ret₂_H₀old_new

/-- The specified labels at the two occurrences differ: `ω+4` and `ω·2+3`. -/
theorem specified_labels_differ : p₀'.label (family₀.e H₀X₀) ≠ p₁.label (family₁.e H₀X₁) := by
  rw [p₀'_label, p₀_label_H₀, p₁_label_H₀]; exact γ₁_ne_γ₀.symm

end Forced

end VaughtConjecture.Knight

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.TwoContextSeparation
section _Consolidated_012

/-!
# Separating the forced witness-copy identification: necessary conditions, and the local test

The fixed glue `rows₂` identifies the two occurrences of input A's level-one witness (`H₀old`
on the A face, `H₀new` on the fresh B face): every non-mute controller reads the same source at
both, so rigidity forces equal labels.  This scout records what **any** semantics on `D₂` must do
for the specified pair (`ω+4` at `H₀old`, `ω·2+3` at `H₀new`) to be realized by a respecting
labelling — with both input faces (cells, rows, labels) untouched:

* `exists_separating_controller`: at every grade `j ∈ {1,2,3}` at which the B face carries a
  label `≥ ω·2+3`, some full-scope controller `U` of grade `j` is labelled `≥ ω·2+3` and reads a
  **strictly smaller** source at `H₀old` than at `H₀new` (its row separates the occurrences);
* `le_γ₀_of_row_eq`: every controller reading equal sources at the two occurrences is labelled
  `≤ ω+4` (so the unmodified pulled-back controllers can never dominate the B-face labels);
* `IsConsistent.le_of_probe_eq`: at a separating consistent controller `c`, every intermediate
  cell `Sig` reading equal sources is read by `c` at most its `H₀old` value (the cross entries
  are bounded by the old value);
* `IsConsistent.exists_dominating`: at a consistent controller `c`, a value at a cell of the
  **same grade as `c`** is dominated by an entry of `c` at a cell of `c`'s own graded index.  For
  `H₀new` this is row availability at grade one only: at the grade-one controller the diagonal
  (the only full-scope grade-one cell) must be raised as well.  At the grade-two and grade-three
  controllers it says nothing about `H₀new`; there availability supplies domination of the
  separating value at a full-scope grade-one cell of the controller's lower set.

**The general no-go** (`not_realizable_of_grade_one_pullback`): the specified pair `(p₀, p₁)` is
realized by no respecting labelling of *any* semantics on `D₂` whose grade-one full-scope
controller reads equal sources at the two occurrences (the fixed glue `rows₂` is the special case,
`not_realizable_rows₂`).

**The local test, passed** (`separating_row_test`): at the grade-one full controller `U_H` (the
fresh full copy of the level-one witness) the request-dependent row `row₃` — the pulled-back row
with the separating value `ω·(k+1)+2` (the successor of the cap code `ω·(k+1)+1`, `k` the number of
keys of the level-one code) at the copy and at the diagonal — is orderly, coded at grade one,
dominated by its diagonal, strictly separates the two occurrences, and its locality clause at the
copy is witnessed by `Witness.raise` on the identity with cutoff `ω·k+2` (strictly between every
proper-cell code and the cap code, finite part `2 > 1`).  Both input faces are untouched.

Not done here: the full modified semantics (the same separation is forced at grades two and three
by input B's labels `ω·2+3` at `s₀` and `b₁`; the raised grade-one value must propagate coherently
through the higher rows' values at the grade-one full controller — a `Witness.lower` flattening
is a proposed proof route, not established), its bountifulness
(for `rows₂` proved from the two face obligations
`rows₂_isBountiful_of`, which are stated against the glue's rows and would have to be re-proved
for modified rows), and the respecting labelling itself.  Construction-private.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-! ## Generic probe lemmas: strict and equal sources -/

section Probes
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}
  {BJ : Finset ι × ℕ} {q : D.below BJ → ExtOrd}

/-- **Strict probe**: strictly ordered probes at equal grades come from strictly ordered sources. -/
theorem RespectsSemanticsBelow.lt_of_probe_lt (hq : RespectsSemanticsBelow sem BJ q)
    (Sig : D.below BJ) (d d' : D.below (D.cell Sig.1)) (hgr : D.grade d.1 = D.grade d'.1)
    (hlt : min (q (CellScheme.below.incl Sig d)) (q Sig) <
      min (q (CellScheme.below.incl Sig d')) (q Sig)) :
    sem.E Sig.1 d < sem.E Sig.1 d' := by
  obtain ⟨g, σ, -, -, -, hσ, -, heq⟩ := hq.locality Sig
  have h1 := heq d
  have h2 := heq d'
  dsimp only at h1 h2
  rw [h1, h2, hgr] at hlt
  by_contra h
  rw [not_lt] at h
  exact absurd hlt (not_lt.mpr (min_le_min (hσ h) le_rfl))

/-- **Equal probe**: equal sources at equal grades give equal probes. -/
theorem RespectsSemanticsBelow.probe_eq_of_row_eq (hq : RespectsSemanticsBelow sem BJ q)
    (Sig : D.below BJ) (d d' : D.below (D.cell Sig.1)) (hrow : sem.E Sig.1 d = sem.E Sig.1 d')
    (hgr : D.grade d.1 = D.grade d'.1) :
    min (q (CellScheme.below.incl Sig d)) (q Sig) =
      min (q (CellScheme.below.incl Sig d')) (q Sig) := by
  obtain ⟨g, σ, -, -, -, -, -, heq⟩ := hq.locality Sig
  have h1 := heq d
  have h2 := heq d'
  dsimp only at h1 h2
  rw [h1, h2, hrow, hgr]

/-- Equal probes of strictly ordered labels bound the controller by the smaller label. -/
theorem le_of_min_eq_min {a b s : ExtOrd} (hab : a < b) (h : min a s = min b s) : s ≤ a := by
  by_contra hs
  rw [not_le] at hs
  rw [min_eq_left hs.le] at h
  have : a < min b s := lt_min hab hs
  rw [← h] at this
  exact lt_irrefl _ this

/-- **A controller reading equal sources at two cells of equal grade is labelled at most the
smaller of their labels.** -/
theorem RespectsSemanticsBelow.le_of_row_eq (hq : RespectsSemanticsBelow sem BJ q)
    (Sig : D.below BJ) (d d' : D.below (D.cell Sig.1)) (hrow : sem.E Sig.1 d = sem.E Sig.1 d')
    (hgr : D.grade d.1 = D.grade d'.1)
    (hlt : q (CellScheme.below.incl Sig d) < q (CellScheme.below.incl Sig d')) :
    q Sig ≤ q (CellScheme.below.incl Sig d) :=
  le_of_min_eq_min hlt (hq.probe_eq_of_row_eq Sig d d' hrow hgr)

end Probes

/-! ## Consequences of consistency for a separating controller -/

section Consistent
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}

/-- **Cross entries are bounded by the old value**: at a consistent controller `c` reading
strictly ordered sources at `d < d'`, every cell `Sig` below `c` above both, whose own row reads
equal sources there, is read by `c` at most `c`'s value at `d`. -/
theorem Semantics.IsConsistent.le_of_probe_eq (hc : sem.IsConsistent) (c : Cell D)
    (Sig : D.below (D.cell c)) (d d' : D.below (D.cell Sig.1))
    (hrow : sem.E Sig.1 d = sem.E Sig.1 d') (hgr : D.grade d.1 = D.grade d'.1)
    (hlt : sem.E c (CellScheme.below.incl Sig d) < sem.E c (CellScheme.below.incl Sig d')) :
    sem.E c Sig ≤ sem.E c (CellScheme.below.incl Sig d) :=
  (hc c).le_of_row_eq Sig d d' hrow hgr hlt

/-- **Row availability**: a consistent controller's value at any cell below it is dominated by its
value at some cell of the controller's own graded index. -/
theorem Semantics.IsConsistent.exists_dominating (hc : sem.IsConsistent) (c : Cell D)
    (d : D.below (D.cell c)) (hgr : D.grade d.1 = D.grade c) :
    ∃ Xi : D.below (D.cell c), D.cell Xi.1 = D.cell c ∧ sem.E c d ≤ sem.E c Xi :=
  (hc c).availability d ⟨c, GradedLe.refl _⟩ d.2.1 hgr

end Consistent

/-! ## The two occurrences in the glued domain -/

section Separating

/-- Input B's level-two and level-three cells on the fresh face. -/
noncomputable def s₀new : Cell D₂ := copyB (family₁.e s₀X₁)
noncomputable def b₁new : Cell D₂ := copyB (family₁.e b₁X₁)

theorem grade_H₀old : D₂.grade H₀old = 1 := by
  change (D₂.cell H₀old).2 = 1
  unfold H₀old
  rw [D₂_cell_castAdd, Family.cell_e]
  rfl

theorem grade_copyB_eq (x : family₁.X) : D₂.grade (copyB (family₁.e x)) = (family₁.cellX x).2 := by
  have h := cell_copyB (family₁.e x)
  rw [Family.cell_e] at h
  exact (congrArg Prod.snd h).symm

theorem grade_H₀new : D₂.grade H₀new = 1 := grade_copyB_eq H₀X₁
theorem grade_s₀new : D₂.grade s₀new = 2 := grade_copyB_eq s₀X₁
theorem grade_b₁new : D₂.grade b₁new = 3 := grade_copyB_eq b₁X₁

theorem γ₀_lt_γ₁ : γ₀ < γ₁ := lt_of_le_of_ne γ₀_le_γ₁ (Ne.symm γ₁_ne_γ₀)

theorem memA {j : ℕ} (hj : 1 ≤ j) : GradedLe (D₂.cell H₀old) (Finset.univ, j) :=
  ⟨Finset.subset_univ _, by change D₂.grade H₀old ≤ j; rw [grade_H₀old]; exact hj⟩
theorem memB {j : ℕ} (hj : 1 ≤ j) : GradedLe (D₂.cell H₀new) (Finset.univ, j) :=
  ⟨Finset.subset_univ _, by change D₂.grade H₀new ≤ j; rw [grade_H₀new]; exact hj⟩
theorem memB' (c : Cell C₁) : GradedLe (D₂.cell (copyB c)) (Finset.univ, 3) :=
  (copyB_mem c).trans ⟨Finset.subset_univ _, le_rfl⟩
theorem memA' (i : Cell C₀) :
    GradedLe (D₂.cell (Fin.castAdd (Fintype.card New₂) i)) (Finset.univ, 3) := by
  rw [D₂_cell_castAdd]
  refine ⟨Finset.subset_univ _, ?_⟩
  change C₀.grade i ≤ 3
  exact (C₀.grade_le_card_scope i).trans ((Finset.card_le_univ _).trans (by simp))

/-- Full-scope cells of every grade `1 ≤ i ≤ 4` exist. -/
theorem exists_full_cell {i : ℕ} (hi : 0 < i) (hi4 : i ≤ 4) :
    ∃ c : Cell D₂, D₂.cell c = (Finset.univ, i) :=
  D₂_complete _ (AmalgamationPlan.Plan.mem_gradedPlan.mpr ⟨D₂.isPlan.domain_mem, hi, by
    change i ≤ (Finset.univ : Finset (Fin 4)).card
    rw [Finset.card_univ, Fintype.card_fin]; exact hi4⟩)

theorem incl_H₀old {j : ℕ} (hj : 1 ≤ j) (U : D₂.below (Finset.univ, j))
    (hA : GradedLe (D₂.cell H₀old) (D₂.cell U.1)) :
    CellScheme.below.incl U ⟨H₀old, hA⟩ = ⟨H₀old, memA hj⟩ := Subtype.ext rfl
theorem incl_H₀new {j : ℕ} (hj : 1 ≤ j) (U : D₂.below (Finset.univ, j))
    (hB : GradedLe (D₂.cell H₀new) (D₂.cell U.1)) :
    CellScheme.below.incl U ⟨H₀new, hB⟩ = ⟨H₀new, memB hj⟩ := Subtype.ext rfl

/-- **Separation is forced** (any semantics on the glued domain): a respecting labelling of the
grade-`j` full lower set reading the specified labels at the two occurrences, and a label
`≥ ω·2+3` at some cell `Sig₀`, has a full-scope controller `U` of the grade of `Sig₀`, labelled
`≥ ω·2+3`, whose row reads a strictly smaller source at the old occurrence than at the copy. -/
theorem exists_separating_controller {j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 3) {sem : Semantics D₂}
    {q : D₂.below (Finset.univ, j) → ExtOrd} (hq : RespectsSemanticsBelow sem (Finset.univ, j) q)
    (h₀ : q ⟨H₀old, memA hj1⟩ = γ₀) (h₁ : q ⟨H₀new, memB hj1⟩ = γ₁)
    (Sig₀ : D₂.below (Finset.univ, j)) (hSig₀ : γ₁ ≤ q Sig₀) :
    ∃ (U : D₂.below (Finset.univ, j)) (hA : GradedLe (D₂.cell H₀old) (D₂.cell U.1))
      (hB : GradedLe (D₂.cell H₀new) (D₂.cell U.1)),
      D₂.cell U.1 = (Finset.univ, D₂.grade Sig₀.1) ∧ γ₁ ≤ q U ∧
      sem.E U.1 ⟨H₀old, hA⟩ < sem.E U.1 ⟨H₀new, hB⟩ := by
  obtain ⟨c, hc⟩ := exists_full_cell (D₂.grade_pos Sig₀.1)
    ((Sig₀.2.2.trans hj).trans (by decide))
  have hcmem : GradedLe (D₂.cell c) (Finset.univ, j) := by
    rw [hc]; exact ⟨Finset.subset_univ _, Sig₀.2.2⟩
  obtain ⟨U, hU, hle⟩ := hq.availability Sig₀ ⟨c, hcmem⟩
    (by change D₂.scope Sig₀.1 ⊆ (D₂.cell c).1; rw [hc]; exact Finset.subset_univ _)
    (by change (D₂.cell Sig₀.1).2 = (D₂.cell c).2; rw [hc]; rfl)
  have hUc : D₂.cell U.1 = (Finset.univ, D₂.grade Sig₀.1) := hU.trans hc
  have hA : GradedLe (D₂.cell H₀old) (D₂.cell U.1) := by
    rw [hUc]
    exact ⟨Finset.subset_univ _, by
      change D₂.grade H₀old ≤ _; rw [grade_H₀old]; exact D₂.grade_pos _⟩
  have hB : GradedLe (D₂.cell H₀new) (D₂.cell U.1) := by
    rw [hUc]
    exact ⟨Finset.subset_univ _, by
      change D₂.grade H₀new ≤ _; rw [grade_H₀new]; exact D₂.grade_pos _⟩
  have hqU : γ₁ ≤ q U := hSig₀.trans hle
  refine ⟨U, hA, hB, hUc, hqU, ?_⟩
  refine hq.lt_of_probe_lt U ⟨H₀old, hA⟩ ⟨H₀new, hB⟩ (by rw [grade_H₀old, grade_H₀new]) ?_
  rw [incl_H₀old hj1, incl_H₀new hj1, h₀, h₁, min_eq_left (γ₀_lt_γ₁.le.trans hqU),
    min_eq_left hqU]
  exact γ₀_lt_γ₁

/-- **Controllers reading equal sources are bounded by `ω+4`**: no such controller can dominate a
B-face label `ω·2+3`. -/
theorem le_γ₀_of_row_eq {j : ℕ} (hj1 : 1 ≤ j) {sem : Semantics D₂}
    {q : D₂.below (Finset.univ, j) → ExtOrd} (hq : RespectsSemanticsBelow sem (Finset.univ, j) q)
    (h₀ : q ⟨H₀old, memA hj1⟩ = γ₀) (h₁ : q ⟨H₀new, memB hj1⟩ = γ₁)
    (U : D₂.below (Finset.univ, j)) (hA : GradedLe (D₂.cell H₀old) (D₂.cell U.1))
    (hB : GradedLe (D₂.cell H₀new) (D₂.cell U.1))
    (hrow : sem.E U.1 ⟨H₀old, hA⟩ = sem.E U.1 ⟨H₀new, hB⟩) : q U ≤ γ₀ := by
  have := hq.le_of_row_eq U ⟨H₀old, hA⟩ ⟨H₀new, hB⟩ hrow (by rw [grade_H₀old, grade_H₀new])
    (by rw [incl_H₀old hj1, incl_H₀new hj1, h₀, h₁]; exact γ₀_lt_γ₁)
  rw [incl_H₀old hj1, h₀] at this
  exact this

/-! ### The specified pair: input B's labels on the fresh face force separation at every grade -/

theorem p₁_label_s₀ : p₁.label (family₁.e s₀X₁) = γ₁ := by rw [p₁_label, embX₁_s₀, rowX_b₁_s]
theorem p₁_label_b₁ : p₁.label (family₁.e b₁X₁) = γ₁ := by rw [p₁_label, embX₁_b₁, rowX_b₁_b₁]

/-- A labelling of the full grade-three lower set **realizes the specified pair** when it reads
input A's labels on the A face and input B's labels on the fresh face. -/
structure RealizesPair (q : D₂.below (Finset.univ, 3) → ExtOrd) : Prop where
  faceA : ∀ i : Cell C₀, q ⟨Fin.castAdd (Fintype.card New₂) i, memA' i⟩ = p₀.label i
  faceB : ∀ c : Cell C₁, q ⟨copyB c, memB' c⟩ = p₁.label c

theorem RealizesPair.at_H₀old {q} (hq : RealizesPair q) : q ⟨H₀old, memA (by decide)⟩ = γ₀ :=
  (hq.faceA (family₀.e H₀X₀)).trans p₀_label_H₀
theorem RealizesPair.at_H₀new {q} (hq : RealizesPair q) : q ⟨H₀new, memB (by decide)⟩ = γ₁ :=
  (hq.faceB (family₁.e H₀X₁)).trans p₁_label_H₀
theorem RealizesPair.at_s₀new {q} (hq : RealizesPair q) : q ⟨s₀new, memB' _⟩ = γ₁ :=
  (hq.faceB (family₁.e s₀X₁)).trans p₁_label_s₀
theorem RealizesPair.at_b₁new {q} (hq : RealizesPair q) : q ⟨b₁new, memB' _⟩ = γ₁ :=
  (hq.faceB (family₁.e b₁X₁)).trans p₁_label_b₁

/-- **Every grade must separate**: a semantics on the glued domain realizing the specified pair
by a respecting labelling has, at each grade `i ∈ {1, 2, 3}`, a full-scope controller of grade
`i` labelled `≥ ω·2+3` whose row reads a strictly smaller source at `H₀old` than at `H₀new`. -/
theorem separating_controllers_of_realizes {sem : Semantics D₂}
    {q : D₂.below (Finset.univ, 3) → ExtOrd} (hq : RespectsSemanticsBelow sem (Finset.univ, 3) q)
    (hpair : RealizesPair q) :
    ∀ i ∈ ({1, 2, 3} : Finset ℕ),
      ∃ (U : D₂.below (Finset.univ, 3)) (hA : GradedLe (D₂.cell H₀old) (D₂.cell U.1))
        (hB : GradedLe (D₂.cell H₀new) (D₂.cell U.1)),
        D₂.cell U.1 = (Finset.univ, i) ∧ γ₁ ≤ q U ∧
        sem.E U.1 ⟨H₀old, hA⟩ < sem.E U.1 ⟨H₀new, hB⟩ := by
  intro i hi
  have key := fun (Sig₀ : D₂.below (Finset.univ, 3)) (hSig₀ : γ₁ ≤ q Sig₀) =>
    exists_separating_controller (by decide) le_rfl hq hpair.at_H₀old hpair.at_H₀new Sig₀ hSig₀
  simp only [Finset.mem_insert, Finset.mem_singleton] at hi
  rcases hi with rfl | rfl | rfl
  · have := key ⟨H₀new, memB (by decide)⟩ hpair.at_H₀new.ge
    rwa [grade_H₀new] at this
  · have := key ⟨s₀new, memB' _⟩ hpair.at_s₀new.ge
    rwa [grade_s₀new] at this
  · have := key ⟨b₁new, memB' _⟩ hpair.at_b₁new.ge
    rwa [grade_b₁new] at this

/-- **The no-go, for every semantics with pulled-back grade-one controllers**: if every full-scope
controller of grade one reads equal sources at the two occurrences, the specified pair is
realized by no respecting labelling (the fixed glue `rows₂` is the special case). -/
theorem not_realizable_of_grade_one_pullback {sem : Semantics D₂}
    (hpull : ∀ U : Cell D₂, D₂.cell U = (Finset.univ, 1) →
      ∀ (hA : GradedLe (D₂.cell H₀old) (D₂.cell U)) (hB : GradedLe (D₂.cell H₀new) (D₂.cell U)),
      sem.E U ⟨H₀old, hA⟩ = sem.E U ⟨H₀new, hB⟩) :
    ¬ ∃ q : D₂.below (Finset.univ, 3) → ExtOrd,
      RespectsSemanticsBelow sem (Finset.univ, 3) q ∧ RealizesPair q := by
  rintro ⟨q, hq, hpair⟩
  obtain ⟨U, hA, hB, hU, -, hlt⟩ :=
    separating_controllers_of_realizes hq hpair 1 (by decide)
  exact absurd (hpull U.1 hU hA hB) hlt.ne

theorem rows₂_grade_one_pullback (U : Cell D₂) (hU : D₂.cell U = (Finset.univ, 1))
    (hA : GradedLe (D₂.cell H₀old) (D₂.cell U)) (hB : GradedLe (D₂.cell H₀new) (D₂.cell U)) :
    rows₂.E U ⟨H₀old, hA⟩ = rows₂.E U ⟨H₀new, hB⟩ := by
  have hm : ¬ mute₂ U := by
    intro h
    change D₂.cell U = _ at h
    rw [hU] at h
    exact absurd (congrArg Prod.snd h) (by decide)
  exact (rows₂_E_of_not_mute hm _).trans
    ((family₂.rows.E_congr' rfl ret₂_castAdd_H₀).trans (rows₂_E_of_not_mute hm _).symm)

/-- The fixed glue's no-go, recovered from the general one. -/
theorem not_realizable_rows₂ :
    ¬ ∃ q : D₂.below (Finset.univ, 3) → ExtOrd,
      RespectsSemanticsBelow rows₂ (Finset.univ, 3) q ∧ RealizesPair q :=
  not_realizable_of_grade_one_pullback rows₂_grade_one_pullback

end Separating

/-! ## The separating row at the grade-one full controller: the local test -/

section Construction

theorem cell_e₂_H₀ : C₂.cell (family₂.e H₀X) = (Finset.univ, 1) := Family.cell_e _ _

/-- **The grade-one full-scope controller**: the fresh full copy of the level-one witness cell
(the unique cell of `D₂` with graded index `(univ, 1)` reached by the glue). -/
noncomputable def U_H : Cell D₂ :=
  Fin.natAdd C₀.card ((Fintype.equivFin New₂) (.inr (.inl ⟨family₂.e H₀X, by
    change (C₂.cell (family₂.e H₀X)).1 = _; rw [cell_e₂_H₀]⟩)))

theorem cell_U_H : D₂.cell U_H = (Finset.univ, 1) := by
  unfold U_H
  rw [D₂_cell_natAdd, Equiv.symm_apply_apply]
  change (Finset.univ, (C₂.cell (family₂.e H₀X)).2) = _
  rw [cell_e₂_H₀]

theorem grade_U_H : D₂.grade U_H = 1 := by change (D₂.cell U_H).2 = 1; rw [cell_U_H]

theorem ret₂_U_H : ret₂ U_H = family₂.e H₀X := by
  unfold U_H; rw [ret₂_natAdd, Equiv.symm_apply_apply]; rfl

theorem not_mute_U_H : ¬ mute₂ U_H := by
  intro h
  change D₂.cell U_H = _ at h
  rw [cell_U_H] at h
  exact absurd (congrArg Prod.snd h) (by decide)

theorem ret₂_H₀old : ret₂ H₀old = family₂.e H₀X := by
  unfold H₀old
  rw [ret₂_castAdd]
  change family₂.e (embX₀ (family₀.e.symm (family₀.e H₀X₀))) = _
  rw [Equiv.symm_apply_apply, embX₀_H₀]

theorem ret₂_H₀new : ret₂ H₀new = family₂.e H₀X := by
  unfold H₀new
  rw [ret₂_copyB]
  change family₂.e (embX₁ (family₁.e.symm (family₁.e H₀X₁))) = _
  rw [Equiv.symm_apply_apply, embX₁_H₀]

theorem memA_U : GradedLe (D₂.cell H₀old) (D₂.cell U_H) := by rw [cell_U_H]; exact memA le_rfl
theorem memB_U : GradedLe (D₂.cell H₀new) (D₂.cell U_H) := by rw [cell_U_H]; exact memB le_rfl
theorem refl_U : GradedLe (D₂.cell U_H) (D₂.cell U_H) := GradedLe.refl _

/-- The pulled-back rows of the controller and of the copy both read the level-one witness's row
at the retraction. -/
theorem rows₂_U_H_eq (d : D₂.below (D₂.cell U_H)) :
    rows₂.E U_H d = family₂.rowX H₀X (family₂.e.symm (ret₂ d.1)) := by
  refine (rows₂_E_of_not_mute not_mute_U_H d).trans ?_
  change family₂.rowX (family₂.e.symm (ret₂ U_H)) (family₂.e.symm (ret₂ d.1)) = _
  rw [ret₂_U_H, Equiv.symm_apply_apply]

theorem not_mute_H₀new : ¬ mute₂ H₀new := not_mute_copyB _

theorem rows₂_H₀new_eq (d : D₂.below (D₂.cell H₀new)) :
    rows₂.E H₀new d = family₂.rowX H₀X (family₂.e.symm (ret₂ d.1)) := by
  refine (rows₂_E_of_not_mute not_mute_H₀new d).trans ?_
  change family₂.rowX (family₂.e.symm (ret₂ H₀new)) (family₂.e.symm (ret₂ d.1)) = _
  rw [ret₂_H₀new, Equiv.symm_apply_apply]

theorem rowX_H₀X_H₀X : family₂.rowX H₀X H₀X = H₀c.δ := meet₁_self _

/-- The witness row is bounded by its diagonal `δ`. -/
theorem rowX_H₀X_le (y : family₂.X) : family₂.rowX H₀X y ≤ H₀c.δ := by
  rcases y with c | H | s | a
  · by_cases hc : c.gradeP ≤ 1
    · rw [family₂.rowX_H_inl _ c hc]; exact H₀c.G_le c
    · change H₀c.row (if h : c.gradeP ≤ 1 then Sum.inl ⟨c, h⟩ else Sum.inr family₂.H₀) ≤ _
      rw [dite_of_neg hc]
      exact (meet₁_le _ _).trans (min_le_left _ _)
  · exact (meet₁_le _ _).trans (min_le_left _ _)
  · exact (meet₁_le _ _).trans (min_le_left _ _)
  · exact (meet₁_le _ _).trans (min_le_left _ _)

theorem rows₂_U_H_H₀old : rows₂.E U_H ⟨H₀old, memA_U⟩ = H₀c.δ := by
  refine (rows₂_U_H_eq ⟨H₀old, memA_U⟩).trans ?_
  change family₂.rowX H₀X (family₂.e.symm (ret₂ H₀old)) = _
  rw [ret₂_H₀old, Equiv.symm_apply_apply]; exact rowX_H₀X_H₀X

theorem rows₂_U_H_H₀new : rows₂.E U_H ⟨H₀new, memB_U⟩ = H₀c.δ := by
  refine (rows₂_U_H_eq ⟨H₀new, memB_U⟩).trans ?_
  change family₂.rowX H₀X (family₂.e.symm (ret₂ H₀new)) = _
  rw [ret₂_H₀new, Equiv.symm_apply_apply]; exact rowX_H₀X_H₀X

/-! ### The values: the cap code `ω·(k+1)+1`, the separating value `ω·(k+1)+2`, the cutoff -/

/-- The number of keys of the level-one code of `t₀`'s row. -/
noncomputable abbrev kSep : ℕ := (keys 1 (valuesAt Prop3.gradeP t₀.F 1)).card
/-- The limit below the cap code. -/
noncomputable abbrev limSep : Ordinal.{0} := Ordinal.omega0 * ((kSep + 1 : ℕ) : Ordinal)
/-- **The separating value** `ω·(k+1) + 2`: the successor of the cap code. -/
noncomputable def wSep : ExtOrd := ofOrd (limSep + ((2 : ℕ) : Ordinal))
/-- **The cutoff** `ω·k + 2`: strictly above every proper-cell code, strictly below the cap
code, with finite part `2 > 1`. -/
noncomputable abbrev cutSep : Ordinal.{0} :=
  Ordinal.omega0 * ((kSep : ℕ) : Ordinal) + ((2 : ℕ) : Ordinal)

theorem H₀c_δ_eq : H₀c.δ = ofOrd (limSep + ((1 : ℕ) : Ordinal)) := rfl

theorem δ_lt_wSep : H₀c.δ < wSep := by
  rw [H₀c_δ_eq]
  exact ofOrd_lt_ofOrd.mpr (add_lt_add_right (Nat.cast_lt.mpr (by decide)) _)

theorem δ_le_wSep : H₀c.δ ≤ wSep := δ_lt_wSep.le

theorem cutSep_le_δ : ofOrd cutSep ≤ H₀c.δ := by
  rw [H₀c_δ_eq, ofOrd_le_ofOrd]
  calc Ordinal.omega0 * ((kSep : ℕ) : Ordinal) + ((2 : ℕ) : Ordinal)
      ≤ Ordinal.omega0 * ((kSep : ℕ) : Ordinal) + Ordinal.omega0 :=
        add_le_add_right (Ordinal.natCast_lt_omega0 2).le _
    _ = limSep := by unfold limSep; rw [Nat.cast_add_one, mul_add_one]
    _ ≤ limSep + ((1 : ℕ) : Ordinal) := le_self_add

theorem H₀c_G_eq {c : Prop3} (hc : c.gradeP ≤ 1) :
    H₀c.G c = ofOrd (code 1 (valuesAt Prop3.gradeP t₀.F 1)
      (Ordinal.omega0 * ((1 : ℕ) : Ordinal) + ((1 : ℕ) : Ordinal))) := by
  change witnessRow Prop3.gradeP t₀.F 1 _ c = _
  exact witnessRow_ofOrd Prop3.gradeP hc (show t₀.F c = ofOrd _ from by
    change (if c.gradeP ≤ 1 then v₀ else ⊥) = _
    rw [ite_eq_left hc]; rfl)

theorem code_lt_cutSep (v : Ordinal.{0}) : code 1 (valuesAt Prop3.gradeP t₀.F 1) v < cutSep := by
  unfold code
  calc Ordinal.omega0 * ((blockOf 1 (valuesAt Prop3.gradeP t₀.F 1) v : ℕ) : Ordinal) +
        ((min (finitePart v) 1 : ℕ) : Ordinal)
      ≤ Ordinal.omega0 * ((kSep : ℕ) : Ordinal) + ((1 : ℕ) : Ordinal) :=
        add_le_add (mul_le_mul_right (Nat.cast_le.mpr (blockOfKey_le _ _ _)) _)
          (Nat.cast_le.mpr (min_le_right _ _))
    _ < cutSep := add_lt_add_right (Nat.cast_lt.mpr (by decide)) _

theorem G_lt_cutSep {c : Prop3} (hc : c.gradeP ≤ 1) : H₀c.G c < ofOrd cutSep := by
  rw [H₀c_G_eq hc]; exact ofOrd_lt_ofOrd.mpr (code_lt_cutSep _)

theorem G_le_wSep (c : Prop3) : H₀c.G c ≤ wSep := (H₀c.G_le c).trans δ_le_wSep

theorem wSep_selfVis : SelfVis 1 wSep :=
  selfVis_ofOrd_iff.mpr (by rw [finitePart_mul_add]; omega)

/-! ### Distinctness of the three cells -/

theorem zero_mem_scope_H₀old : (0 : Fin 4) ∈ D₂.scope H₀old := by
  unfold H₀old
  rw [D₂_scope_castAdd, Family.scope_eq, Equiv.symm_apply_apply]
  exact Finset.mem_image.mpr ⟨0, Finset.mem_univ _, rfl⟩

theorem three_not_mem_scope_H₀old : (3 : Fin 4) ∉ D₂.scope H₀old := by
  unfold H₀old
  rw [D₂_scope_castAdd]
  intro h
  obtain ⟨x, -, hx⟩ := Finset.mem_image.mp h
  exact absurd hx (Fin.ne_of_lt (Fin.castSucc_lt_last x))

theorem zero_not_mem_scope_H₀new : (0 : Fin 4) ∉ D₂.scope H₀new := fun h =>
  absurd ((copyB_mem _).1 h) (by decide)

theorem H₀old_ne_H₀new : H₀old ≠ H₀new := fun h =>
  zero_not_mem_scope_H₀new (h ▸ zero_mem_scope_H₀old)

theorem H₀old_ne_U_H : H₀old ≠ U_H := fun h => by
  apply three_not_mem_scope_H₀old
  rw [h]
  change (3 : Fin 4) ∈ (D₂.cell U_H).1
  rw [cell_U_H]; exact Finset.mem_univ _

/-! ### The cells below the copy -/

theorem below_H₀new_mem (d : D₂.below (D₂.cell H₀new)) :
    GradedLe (D₂.cell d.1) (({1, 2, 3} : Finset (Fin 4)), 1) :=
  ⟨d.2.1.trans (copyB_mem _).1, d.2.2.trans grade_H₀new.le⟩

/-- A cell below the copy is the copy itself or a proper cell of grade at most one (read at a
proper cell of the three-cell family). -/
theorem below_H₀new_cases (d : D₂.below (D₂.cell H₀new)) :
    d.1 = H₀new ∨ ∃ c : Prop3, c.gradeP ≤ 1 ∧ family₂.e.symm (ret₂ d.1) = .inl c := by
  have hr := ret₂_eq_emb₁_retB zero_not_mem_B ⟨d.1, below_H₀new_mem d⟩
  have hcell := cell_retB zero_not_mem_B ⟨d.1, below_H₀new_mem d⟩
  have h2 : C₁.grade (retB d.1) = D₂.grade d.1 := congrArg Prod.snd hcell
  have h3 : D₂.grade d.1 ≤ 1 := (below_H₀new_mem d).2
  rcases img_cases (family₁.e.symm (retB d.1)) with ⟨c, hc⟩ | hc | hc | hc
  · right
    refine ⟨c, ?_, ?_⟩
    · have h1 : C₁.grade (retB d.1) = c.gradeP := by rw [Family.grade_eq, hc]; rfl
      omega
    · rw [hr]
      change family₂.e.symm (family₂.e (embX₁ (family₁.e.symm (retB d.1)))) = _
      rw [Equiv.symm_apply_apply, hc]; rfl
  · left
    have h1 : retB d.1 = family₁.e H₀X₁ := by rw [← hc, Equiv.apply_symm_apply]
    have := retB_inj zero_not_mem_B ⟨d.1, below_H₀new_mem d⟩
      ⟨H₀new, ⟨(copyB_mem _).1, grade_H₀new.le⟩⟩ (h1.trans (retB_copyB _).symm)
    exact congrArg Subtype.val this
  · exfalso
    have h1 : C₁.grade (retB d.1) = 2 := by rw [Family.grade_eq, hc]; rfl
    omega
  · exfalso
    have h1 : C₁.grade (retB d.1) = 3 := by rw [Family.grade_eq, hc]; rfl
    omega

/-! ### The separating row -/

/-- **The request-dependent row at the grade-one full controller**: the separating value at the
copy and at the diagonal, the pulled-back row elsewhere (both input faces untouched). -/
noncomputable def row₃ (d : D₂.below (D₂.cell U_H)) : ExtOrd :=
  if d.1 = H₀new ∨ d.1 = U_H then wSep else rows₂.E U_H d

theorem row₃_of_eq (d : D₂.below (D₂.cell U_H)) (h : d.1 = H₀new ∨ d.1 = U_H) :
    row₃ d = wSep := by
  unfold row₃; rw [ite_eq_left h]
theorem row₃_of_ne (d : D₂.below (D₂.cell U_H)) (h₁ : d.1 ≠ H₀new) (h₂ : d.1 ≠ U_H) :
    row₃ d = rows₂.E U_H d := by
  unfold row₃; rw [ite_eq_right (by rintro (h | h); exacts [h₁ h, h₂ h])]

theorem row₃_H₀new : row₃ ⟨H₀new, memB_U⟩ = wSep := row₃_of_eq _ (Or.inl rfl)
theorem row₃_diag : row₃ ⟨U_H, refl_U⟩ = wSep := row₃_of_eq _ (Or.inr rfl)
theorem row₃_H₀old : row₃ ⟨H₀old, memA_U⟩ = H₀c.δ :=
  (row₃_of_ne _ H₀old_ne_H₀new H₀old_ne_U_H).trans rows₂_U_H_H₀old

/-- **The row separates the two occurrences.** -/
theorem row₃_separates : row₃ ⟨H₀old, memA_U⟩ < row₃ ⟨H₀new, memB_U⟩ := by
  rw [row₃_H₀old, row₃_H₀new]; exact δ_lt_wSep

/-- **Row availability at the diagonal**: every entry is dominated by the diagonal. -/
theorem row₃_le_diag (d : D₂.below (D₂.cell U_H)) : row₃ d ≤ row₃ ⟨U_H, refl_U⟩ := by
  rw [row₃_diag]
  unfold row₃
  split_ifs
  · exact le_rfl
  · rw [rows₂_U_H_eq]; exact (rowX_H₀X_le _).trans δ_le_wSep

/-- **Orderly.** -/
theorem row₃_orderly : IsOrderly (fun d : D₂.below (D₂.cell U_H) => D₂.grade d.1) row₃ := by
  intro d
  unfold row₃
  split_ifs with h
  · have hg : D₂.grade d.1 = 1 := by
      rcases h with h | h
      · rw [h]; exact grade_H₀new
      · rw [h]; exact grade_U_H
    dsimp only
    rw [hg]; exact wSep_selfVis.symm
  · exact rows₂.orderly U_H d

/-- **Coded at the controller's grade.** -/
theorem row₃_coded (d : D₂.below (D₂.cell U_H)) : IsCodedLabel (D₂.grade U_H) (row₃ d) := by
  unfold row₃
  split_ifs
  · rw [grade_U_H]; exact Or.inr ⟨kSep + 1, 2, by omega, rfl⟩
  · exact rows₂_isCoded U_H d

/-! ### The locality at the copy, witnessed by `Witness.raise` -/

/-- The trivial suppressor at grades `≤ 1` with the identity shifter. -/
theorem witness_id_top : Witness (fun k => if k ≤ 1 then (⊤ : ExtOrd) else ⊥) id where
  anti n m h := by
    split_ifs <;> first | exact le_rfl | exact bot_le | omega
  vis n := by
    split_ifs <;> rfl
  bot := rfl
  mono := monotone_id
  clause5 _ _ _ _ _ := rfl

/-- **The separating witness**: the identity raised to `ω·(k+1)+2` above the cutoff `ω·k+2`. -/
theorem witness_sep :
    Witness (fun k => if k ≤ 1 then (⊤ : ExtOrd) else ⊥) (raiseShifter id cutSep wSep) :=
  witness_id_top.raise 1 (fun k hk => by rw [ite_eq_right (by omega)])
    (by rw [finitePart_mul_add]; omega) wSep_selfVis

theorem ret_ne_of_inl {d : Cell D₂} {c : Prop3} (hc : family₂.e.symm (ret₂ d) = .inl c)
    (hr : ret₂ d = family₂.e H₀X) : False := by
  rw [hr, Equiv.symm_apply_apply] at hc
  change Sum.inr (Sum.inl _) = Sum.inl c at hc
  cases hc

/-- **The locality clause at the copy**: the copy's (unchanged, input-B) row transforms to the
separating row's probes, by the raised identity. -/
theorem locality_H₀new :
    TransformsTo (fun d : D₂.below (D₂.cell H₀new) => D₂.grade d.1) (rows₂.E H₀new)
      (fun d => min (row₃ (CellScheme.below.incl ⟨H₀new, memB_U⟩ d)) (row₃ ⟨H₀new, memB_U⟩)) := by
  refine witness_sep.transformsTo fun d => ?_
  have hg : D₂.grade d.1 ≤ 1 := (below_H₀new_mem d).2
  rw [ite_eq_left hg, min_eq_left le_top, row₃_H₀new]
  rcases below_H₀new_cases d with h | ⟨c, hc1, hc⟩
  · have e1 : row₃ (CellScheme.below.incl ⟨H₀new, memB_U⟩ d) = wSep := row₃_of_eq _ (Or.inl h)
    have e2 : rows₂.E H₀new d = H₀c.δ := by
      refine (rows₂_H₀new_eq d).trans ?_
      rw [h, ret₂_H₀new, Equiv.symm_apply_apply]; exact rowX_H₀X_H₀X
    rw [e1, e2, min_self, raiseShifter_of_ge cutSep_le_δ H₀c_δ_ne_bot]
    change wSep = max H₀c.δ wSep
    rw [max_eq_right δ_le_wSep]
  · have hne1 : d.1 ≠ H₀new := fun h => ret_ne_of_inl hc (by rw [h]; exact ret₂_H₀new)
    have hne2 : d.1 ≠ U_H := fun h => ret_ne_of_inl hc (by rw [h]; exact ret₂_U_H)
    have e1 : row₃ (CellScheme.below.incl ⟨H₀new, memB_U⟩ d) = H₀c.G c := by
      refine (row₃_of_ne _ hne1 hne2).trans ((rows₂_U_H_eq _).trans ?_)
      change family₂.rowX H₀X (family₂.e.symm (ret₂ d.1)) = _
      rw [hc]; exact family₂.rowX_H_inl _ c hc1
    have e2 : rows₂.E H₀new d = H₀c.G c := by
      refine (rows₂_H₀new_eq d).trans ?_
      rw [hc]; exact family₂.rowX_H_inl _ c hc1
    rw [e1, e2, min_eq_left (G_le_wSep c), raiseShifter_of_lt (G_lt_cutSep hc1)]
    rfl

/-- **The local test, banked**: an orderly row at the grade-one full controller, coded at its
grade, dominated by its diagonal, strictly separating the two occurrences of the level-one
witness, whose locality clause at the copy is witnessed — with both input faces untouched. -/
theorem separating_row_test :
    IsOrderly (fun d : D₂.below (D₂.cell U_H) => D₂.grade d.1) row₃ ∧
    (∀ d, IsCodedLabel (D₂.grade U_H) (row₃ d)) ∧
    (∀ d, row₃ d ≤ row₃ ⟨U_H, refl_U⟩) ∧
    row₃ ⟨H₀old, memA_U⟩ < row₃ ⟨H₀new, memB_U⟩ ∧
    TransformsTo (fun d : D₂.below (D₂.cell H₀new) => D₂.grade d.1) (rows₂.E H₀new)
      (fun d => min (row₃ (CellScheme.below.incl ⟨H₀new, memB_U⟩ d)) (row₃ ⟨H₀new, memB_U⟩)) :=
  ⟨row₃_orderly, row₃_coded, row₃_le_diag, row₃_separates, locality_H₀new⟩

end Construction

end VaughtConjecture.Knight

end

end _Consolidated_012
