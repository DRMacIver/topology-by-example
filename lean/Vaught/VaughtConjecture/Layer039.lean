/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer008
public import VaughtConjecture.Layer009
public import VaughtConjecture.Layer011
public import VaughtConjecture.Layer027
public import VaughtConjecture.Layer034
public import VaughtConjecture.Layer037
public import VaughtConjecture.Layer038

/-!
# `VaughtConjecture.Layer039`

DAG-level consolidated bundle of 7 module(s) for parallel build speed.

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

-- Source: VaughtConjecture.Knight.GradeTailRestoration
section _Consolidated_002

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

end _Consolidated_002

-- Source: VaughtConjecture.Knight.LawfulCapping
section _Consolidated_003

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

end _Consolidated_003

-- Source: VaughtConjecture.Knight.OrbitPrefixSupport
section _Consolidated_004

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

end _Consolidated_004

-- Source: VaughtConjecture.Knight.OrbitSupportSubstitution
section _Consolidated_005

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

end _Consolidated_005

-- Source: VaughtConjecture.Knight.RightFilledGap
section _Consolidated_006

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

end _Consolidated_006

-- Source: VaughtConjecture.Knight.SingleFaceTailRestoration
section _Consolidated_007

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

end _Consolidated_007
