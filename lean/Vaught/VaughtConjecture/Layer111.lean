/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer039
public import VaughtConjecture.Layer081
public import VaughtConjecture.Layer090
public import VaughtConjecture.Layer101
public import VaughtConjecture.Layer103
public import VaughtConjecture.Layer105

/-!
# `VaughtConjecture.Layer111`

DAG-level consolidated bundle of 11 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CappedDonorLowHighAboveN
section _Consolidated_001

/-! # The two-threshold fibres at and above the high grade (audit16 §4, note §5)

Both same-grade fibres of the two-threshold family at cutoffs `j ≥ N`, where every request field,
the references, the cap `H` and the stored cutoff are current and HIGH dictates the allowable
repair of the stored cutoff.  Still-future private fields enter only the support clauses and are
retained literally.

* **Gate off, or cap bottom**: the receiving fibre with the stored cutoff unchanged; with `H = ⊥`
  positive-cap agreement keeps it bottom, `B = ⊥`, HIGH is automatic and LOW cannot activate
  (`tadmissible_of_cap_bot`).
* **Private context prescribed** (`exists_private_lift_aboveN`): with `B₁ = cut v₁`, `H₁ = v₁ H`,
  the repaired cutoff is `highCutoff b B₁ H₁ γ` — `B₁` when `B₁ < H₁`, `max H₁ (b ∧ γ)` when
  `B₁ = H₁` — so that `b₁ ∧ H₁ = B₁` (`highCutoff_min_H`) and `b₁ ∧ γ = b ∧ γ`
  (`highCutoff_min_cap`, from the old HIGH equation and cap agreement).  **Separation**
  (`Sep`: `B₁ < H₁` and the empty-max-safe `selMax v₁ < B₁`) is, under HIGH, LOW's antecedent
  (`sep_of_low`).  If it fails, the receiving fibre suffices and LOW cannot activate.  If it
  holds, the **high barrier** (`old_active_of_sep`, audit16 (7)): `B₁ < γ` forces the old LOW
  antecedent — the caps pin the old cutoff to `B₁`, every old non-top request value to the
  selector value below `B₁`, and the old cap above `B₁`.  With `η₁ = max B₁ (e v₁)`: if
  `η₁ ≤ γ` the receiving fibre's request section already satisfies LOW (floor cap, or, when the
  old condition was inactive, `B₁ = η₁ = γ` and HIGH supplies the floor); if `γ < η₁` the tops
  of the lawful selector section `sel v₁` are retargeted to `η₁` with the exact old face restored
  through `min K (arity P)` and the higher selector values attached unchanged — old top caps
  survive because either the old floor reaches `γ` or `γ ≤ B₁` and old HIGH puts every old top
  above `γ`.
* **Request prescribed** (`exists_request_lift_aboveN`): install the face in old `C` at `γ`, clip
  every current private grade at least `N` at `γ`, and put `b₁ = b ∧ γ`; HIGH holds by selector
  naturality (`high_clip`).  If LOW activates then `b₁ < γ`, the old cutoff is `b₁`, every non-top
  request value is pinned below it and the old condition was active; if the frontier exceeds `γ`,
  SHIELD holds and the exact frontier release, followed by reclipping (which changes neither the
  owner nor the low source, `eC_clip`), makes the frontier exactly `γ`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd SharpWitnessComposition AmalgamationPlan

namespace CappedDonor

/-! ## The high cutoff repair -/

/-- The repaired cutoff at and above `N` (audit16 (5)). -/
noncomputable def highCutoff (b B₁ H₁ γ : ExtOrd) : ExtOrd :=
  if B₁ < H₁ then B₁ else max H₁ (min b γ)

theorem highCutoff_of_lt {b B₁ H₁ γ : ExtOrd} (h : B₁ < H₁) : highCutoff b B₁ H₁ γ = B₁ := by
  unfold highCutoff; rw [ite_eq_left h]

theorem highCutoff_of_not_lt {b B₁ H₁ γ : ExtOrd} (h : ¬ B₁ < H₁) :
    highCutoff b B₁ H₁ γ = max H₁ (min b γ) := by
  unfold highCutoff; rw [ite_eq_right h]

/-- `b₁ ∧ H₁ = B₁`. -/
theorem highCutoff_min_H {b B₁ H₁ γ : ExtOrd} (hle : B₁ ≤ H₁) :
    min (highCutoff b B₁ H₁ γ) H₁ = B₁ := by
  by_cases h : B₁ < H₁
  · rw [highCutoff_of_lt h, min_eq_left hle]
  · rw [highCutoff_of_not_lt h, min_eq_right (le_max_left _ _), le_antisymm hle (not_lt.mp h)]

theorem highCutoff_selfVis {K : ℕ} {b B₁ H₁ γ : ExtOrd} (hb : SelfVis K b) (hB : SelfVis K B₁)
    (hH : SelfVis K H₁) (hγ : SelfVis K γ) : SelfVis K (highCutoff b B₁ H₁ γ) := by
  unfold highCutoff; split_ifs
  · exact hB
  · exact TopSupport.selfVis_max_of hH (selfVis_min hb hγ)

/-- The repaired cutoff is below `H₁` only in the separated branch, where it is `B₁`. -/
theorem highCutoff_lt {b B₁ H₁ γ : ExtOrd} (h : highCutoff b B₁ H₁ γ < H₁) :
    B₁ < H₁ ∧ highCutoff b B₁ H₁ γ = B₁ := by
  by_cases hlt : B₁ < H₁
  · exact ⟨hlt, highCutoff_of_lt hlt⟩
  · rw [highCutoff_of_not_lt hlt] at h
    exact absurd h (not_lt.mpr (le_max_left _ _))

/-- **The cap receipt of the repaired cutoff** (pure order form): from the old HIGH equation
`b ∧ H = B₀` and the cap agreements of `B₁` with `B₀` and of `H₁` with `H`. -/
theorem highCutoff_min_cap {b B₀ B₁ H H₁ γ : ExtOrd} (hhigh : min b H = B₀) (hle : B₁ ≤ H₁)
    (hB : min B₁ γ = min B₀ γ) (hH : min H₁ γ = min H γ) :
    min (highCutoff b B₁ H₁ γ) γ = min b γ := by
  have hBγ : min B₁ γ = min (min b γ) (min H₁ γ) := by
    rw [hB, ← hhigh, hH, min_min_min_comm, min_self]
  by_cases hlt : B₁ < H₁
  · rw [highCutoff_of_lt hlt, hBγ]
    apply min_eq_left
    refine le_min ?_ (min_le_right _ _)
    by_contra hgt
    have hgt' : H₁ < min b γ := not_le.mp hgt
    have hH₁γ : H₁ < γ := hgt'.trans_le (min_le_right _ _)
    have hHeq : H = H₁ := eq_of_capAgree_of_lt hH hH₁γ
    have hB₀ : B₀ = H₁ := by
      rw [← hhigh, hHeq, min_eq_right (hgt'.trans_le (min_le_left _ _)).le]
    have hB₁ : B₁ = H₁ := by
      have h1 : min B₁ γ = min H₁ γ := by rw [hB, hB₀]
      exact (eq_of_capAgree_of_lt (x := H₁) (y := B₁) (γ := γ) h1.symm hH₁γ)
    exact absurd hlt (hB₁ ▸ lt_irrefl _)
  · rw [highCutoff_of_not_lt hlt, min_max_distrib_right, min_assoc, min_self]
    apply max_eq_right
    have hBH : B₁ = H₁ := le_antisymm hle (not_lt.mp hlt)
    rw [← hBH, hBγ]
    exact min_le_left _ _

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C}

/-! ## The selector maximum over the non-top donor cells -/

open Classical in
/-- The maximum of the selector over the donor cells with a non-top label (empty maximum
bottom). -/
noncomputable def selMax (v : R.Low → ExtOrd) : ExtOrd :=
  (Finset.univ.filter fun d : Cell P.scheme => R.p d ≠ ⊤).sup fun d => R.sel v d

theorem sel_le_selMax (v : R.Low → ExtOrd) {d : Cell P.scheme} (hd : R.p d ≠ ⊤) :
    R.sel v d ≤ selMax (R := R) v := by
  classical
  exact Finset.le_sup (f := fun d => R.sel v d) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩)

theorem selMax_lt_iff (v : R.Low → ExtOrd) {b : ExtOrd} (hb : ⊥ < b) :
    selMax (R := R) v < b ↔ ∀ d, R.p d ≠ ⊤ → R.sel v d < b := by
  classical
  unfold selMax
  rw [Finset.sup_lt_iff hb]
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]

variable {K : ℕ} (L : R.LowRef K)

/-! ## Vacuous cases at and above `N` -/

/-- With a bottom cap value neither condition is imposed beyond the receiving relation. -/
theorem LowRef.tadmissible_of_cap_bot {j : ℕ} (hj : N ≤ j) {st : R.State j} (hst : R.Admissible st)
    (hc : st.v (R.capC hj) = ⊥) {b : ExtOrd} (hb : SelfVis 1 b) (hbK : K ≤ j → SelfVis K b) :
    L.TAdmissible ⟨st, b⟩ where
  adm := hst
  b_vis := hb
  b_visK := hbK
  low _ _ _ hlt := by
    rw [st.capField_of_present hj, hc] at hlt
    exact absurd hlt not_lt_bot
  high _ _ := by
    have h1 : st.v (R.capC hj) = ⊥ := hc
    rw [h1, min_bot_right]
    symm
    apply le_bot_iff.mp
    exact (R.cut_le_cap _).trans (by rw [R.lowC_cap]; exact h1.le)

/-! ## The high barrier -/

/-- **Separation** (audit16 (6)): `B₁ < H₁` and the selector maximum over the non-top donor cells
is strictly below `B₁`. -/
def Sep {j : ℕ} (hj : N ≤ j) (v₁ : C.scheme.below (effC J j) → ExtOrd) : Prop :=
  R.cut (R.lowC hj v₁) < v₁ (R.capC hj) ∧ selMax (R := R) (R.lowC hj v₁) < R.cut (R.lowC hj v₁)

/-- Under HIGH, LOW's antecedent for a state with private section `v₁` gives separation. -/
theorem sep_of_low {j : ℕ} (hj : N ≤ j) {st : R.State j} {b₁ : ExtOrd}
    (hrel : ∀ d : P.scheme.below (effP nP j),
      min (st.u d) (R.cut (R.lowC hj st.v)) = R.sel (R.lowC hj st.v) d.1)
    (hm : st.nonTopMax < b₁) (hH : b₁ < st.capField)
    (hb₁ : b₁ < st.v (R.capC hj) → b₁ = R.cut (R.lowC hj st.v)) : Sep (R := R) hj st.v := by
  rw [st.capField_of_present hj] at hH
  have hb := hb₁ hH
  rw [hb] at hH hm
  refine ⟨hH, ?_⟩
  rw [selMax_lt_iff _ (bot_le.trans_lt hm)]
  intro d hd
  have h : min (st.u (reqCell d ((R.gradeP_lt_N d).le.trans hj))) (R.cut (R.lowC hj st.v)) =
      R.sel (R.lowC hj st.v) d := hrel (reqCell d ((R.gradeP_lt_N d).le.trans hj))
  rw [← h]
  exact (min_le_left _ _).trans_lt ((st.u_le_nonTopMax _ hd).trans_lt hm)

/-- **The high barrier** (audit16 (7)): with a positive gate and cap, separation of a cap-equivalent
private section and `B₁ < γ` force the old LOW antecedent, with the old cutoff `B₁`. -/
theorem LowRef.old_active_of_sep {j : ℕ} (hj : N ≤ j) {S : R.TState j} (hS : L.TAdmissible S)
    (hg : S.st.gate ≠ ⊥) (hc : S.st.v (R.capC hj) ≠ ⊥) {γ : ExtOrd} (hγN : SelfVis N γ)
    {v₁ : C.scheme.below (effC J j) → ExtOrd} (hagree : ∀ d, min (v₁ d) γ = min (S.st.v d) γ)
    (hsep : Sep (R := R) hj v₁) (hBγ : R.cut (R.lowC hj v₁) < γ) :
    S.b = R.cut (R.lowC hj v₁) ∧ S.st.nonTopMax < S.b ∧ S.b < S.st.capField := by
  have hVγ : (fun d => min (R.lowC hj v₁ d) γ) = fun d => min (R.lowC hj S.st.v d) γ :=
    funext fun d => hagree _
  have hcutγ : min (R.cut (R.lowC hj v₁)) γ = min (R.cut (R.lowC hj S.st.v)) γ := by
    rw [← R.cut_min hγN, ← R.cut_min hγN, hVγ]
  have hselγ : ∀ e, min (R.sel (R.lowC hj v₁) e) γ = min (R.sel (R.lowC hj S.st.v) e) γ := by
    intro e
    rw [← R.sel_min hγN, ← R.sel_min hγN, hVγ]
  have hHγ : min (v₁ (R.capC hj)) γ = min (S.st.v (R.capC hj)) γ := hagree _
  have hhigh := hS.high hj hg
  have hrel := hS.adm.relation hj hg hc
  -- the old cut is `B₁`
  have hB₀ : R.cut (R.lowC hj S.st.v) = R.cut (R.lowC hj v₁) := eq_of_capAgree_of_lt hcutγ hBγ
  -- the old cap is above `B₁`
  have hHB : R.cut (R.lowC hj v₁) < S.st.v (R.capC hj) := by
    by_contra hle
    have hHγ' : S.st.v (R.capC hj) < γ := (not_lt.mp hle).trans_lt hBγ
    have hHeq : v₁ (R.capC hj) = S.st.v (R.capC hj) := eq_of_capAgree_of_lt hHγ.symm hHγ'
    exact absurd (hsep.1.trans_le (hHeq ▸ not_lt.mp hle)) (lt_irrefl _)
  -- the old cutoff is `B₁`
  have hb : S.b = R.cut (R.lowC hj v₁) := by
    have h1 : min (R.cut (R.lowC hj v₁)) (S.st.v (R.capC hj)) = min S.b (S.st.v (R.capC hj)) := by
      rw [min_eq_left hHB.le, hhigh, hB₀]
    exact eq_of_capAgree_of_lt h1 hHB
  refine ⟨hb, ?_, by rw [S.st.capField_of_present hj, hb]; exact hHB⟩
  rw [hb, S.st.nonTopMax_lt_iff (bot_le.trans_lt hsep.2)]
  intro d hd
  rw [S.st.sourceProfile_req_of_present d ((R.gradeP_lt_N d).le.trans hj)]
  have hF₁ : R.sel (R.lowC hj v₁) d < R.cut (R.lowC hj v₁) :=
    (sel_le_selMax _ hd).trans_lt hsep.2
  have hF₀ : R.sel (R.lowC hj S.st.v) d = R.sel (R.lowC hj v₁) d :=
    eq_of_capAgree_of_lt (hselγ d) (hF₁.trans hBγ)
  have h : min (S.st.u (reqCell d ((R.gradeP_lt_N d).le.trans hj))) (R.cut (R.lowC hj S.st.v)) =
      R.sel (R.lowC hj S.st.v) d := hrel (reqCell d ((R.gradeP_lt_N d).le.trans hj))
  rw [hB₀, hF₀] at h
  have hu : S.st.u (reqCell d ((R.gradeP_lt_N d).le.trans hj)) = R.sel (R.lowC hj v₁) d :=
    eq_of_capAgree_of_lt (x := R.sel (R.lowC hj v₁) d) (by rw [min_eq_left hF₁.le]; exact h.symm)
      hF₁
  rw [hu]; exact hF₁

/-! ## HIGH after clipping -/

/-- **HIGH after clipping** (audit16 §4, request prescribed): with the stored cutoff `b ∧ γ` and a
private section agreeing with the old one below `γ`, clipping the coordinates of grade at least
`N` at `γ` satisfies HIGH. -/
theorem LowRef.high_clip {j : ℕ} (hj : N ≤ j) {S : R.TState j} (hS : L.TAdmissible S)
    (hg : S.st.gate ≠ ⊥) {γ : ExtOrd} (hγN : SelfVis N γ)
    {v₀ : C.scheme.below (effC J j) → ExtOrd} (hcap₀ : ∀ d, min (v₀ d) γ = min (S.st.v d) γ) :
    min (min S.b γ) (clip (N := N) γ v₀ (R.capC hj)) = R.cut (R.lowC hj (clip (N := N) γ v₀)) := by
  have hcap' : R.lowC hj (clip (N := N) γ v₀) R.capL = min (R.lowC hj v₀ R.capL) γ :=
    R.clip_cap hj γ v₀
  have href' := R.clip_ref hj γ v₀
  rw [R.cut_clip hcap' href']
  have hV₀γ : (fun e => min (R.lowC hj v₀ e) γ) = fun e => min (R.lowC hj S.st.v e) γ :=
    funext fun e => hcap₀ _
  have hcutγ : min (R.cut (R.lowC hj v₀)) γ = min (R.cut (R.lowC hj S.st.v)) γ := by
    rw [← R.cut_min hγN, ← R.cut_min hγN, hV₀γ]
  have hc : clip (N := N) γ v₀ (R.capC hj) = min (v₀ (R.capC hj)) γ := hcap'
  rw [hcutγ, ← hS.high hj hg, hc, hcap₀ (R.capC hj), min_min_min_comm, min_self]

/-- Clipping at `γ` leaves the frontier unchanged (the owner and the low source have grade below
`N`). -/
theorem LowRef.eC_clip {j : ℕ} (hjK : K ≤ j) (γ : ExtOrd) (v : C.scheme.below (effC J j) → ExtOrd) :
    L.eC hjK (clip (N := N) γ v) = L.eC hjK v :=
  L.e_congr (clip_of_lt γ v (d := L.cC hjK) (by
      change C.scheme.grade L.c < N; rw [L.c_grade]; exact L.K_lt_N))
    (clip_of_lt γ v (d := L.rC hjK) ((L.grade_dom L.r).trans_lt L.K_lt_N))

/-! ## The private fibre at and above `N` -/

/-- **The private fibre at and above `N`** (audit16 §4, note §5.1): every still-future field, the
gate and every shadow retained literally; the stored cutoff repaired to `highCutoff`; the request
tops raised by exact old-face restoration from the lawful selector section when the new floor
exceeds the cap. -/
theorem LowRef.exists_private_lift_aboveN {j : ℕ} (hj : N ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    (hbot : γ ≠ ⊥) (hagree : ∀ d, min (v₁ d) γ = min (S.st.v d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.v = v₁ ∧
      (∀ d, min (S₁.st.u d) γ = min (S.st.u d) γ) ∧ min S₁.b γ = min S.b γ ∧
      S₁.st.gate = S.st.gate ∧ S₁.st.shadowP = S.st.shadowP ∧ S₁.st.shadowC = S.st.shadowC := by
  have hjK : K ≤ j := L.K_lt_N.le.trans hj
  have hγN : SelfVis N γ := R.selfVis_N_of_effC hj hγ
  have hγK : SelfVis K γ := hγN.mono L.K_lt_N.le
  have hpat := bottom_pattern_of_cap_agreement hbot hagree
  obtain ⟨st₁, hst₁, hv, hu, -, hlit⟩ := R.exists_private_lift hS.adm hv₁ hγ hagree
  obtain ⟨hg₁, hP, hC⟩ := hlit hbot
  by_cases hg : S.st.gate = ⊥
  · exact ⟨⟨st₁, S.b⟩, L.tadmissible_of_gate_bot hst₁ (hg₁.trans hg) hS.b_vis hS.b_visK, hv, hu,
      rfl, hg₁, hP, hC⟩
  by_cases hc : S.st.v (R.capC hj) = ⊥
  · have hc₁ : st₁.v (R.capC hj) = ⊥ := by rw [hv]; exact (hpat _).mpr hc
    exact ⟨⟨st₁, S.b⟩, L.tadmissible_of_cap_bot hj hst₁ hc₁ hS.b_vis hS.b_visK, hv, hu, rfl, hg₁,
      hP, hC⟩
  -- the active case
  have hhigh := hS.high hj hg
  have hrel₀ := hS.adm.relation hj hg hc
  have hA₀ := Admissible.active R hS.adm hj hg hc
  have hA₁ : R.Active (R.lowC hj v₁) :=
    ⟨R.lowC_respects hj hv₁, fun h => hc ((hpat _).mp h),
      fun i h => hA₀.ref_pos i ((hpat _).mp h), fun a ha => (hpat _).mpr (hA₀.face_bot a ha)⟩
  have hVγ : (fun d => min (R.lowC hj v₁ d) γ) = fun d => min (R.lowC hj S.st.v d) γ :=
    funext fun d => hagree _
  have hcutγ : min (R.cut (R.lowC hj v₁)) γ = min (R.cut (R.lowC hj S.st.v)) γ := by
    rw [← R.cut_min hγN, ← R.cut_min hγN, hVγ]
  have hselγ : ∀ e, min (R.sel (R.lowC hj v₁) e) γ = min (R.sel (R.lowC hj S.st.v) e) γ := by
    intro e
    rw [← R.sel_min hγN, ← R.sel_min hγN, hVγ]
  have hHγ : min (v₁ (R.capC hj)) γ = min (S.st.v (R.capC hj)) γ := hagree _
  have hB₁H₁ : R.cut (R.lowC hj v₁) ≤ v₁ (R.capC hj) := R.cut_le_cap _
  have hB₁vis : SelfVis K (R.cut (R.lowC hj v₁)) :=
    (R.selfVis_cut (Active.selfVis_cap R hA₁)).mono L.K_lt_N.le
  have hH₁vis : SelfVis K (v₁ (R.capC hj)) := (Active.selfVis_cap R hA₁).mono L.K_lt_N.le
  set b₁ := highCutoff S.b (R.cut (R.lowC hj v₁)) (v₁ (R.capC hj)) γ with hb₁def
  have hb₁vis : SelfVis K b₁ := highCutoff_selfVis (hS.b_visK hjK) hB₁vis hH₁vis hγK
  have hb₁min : min b₁ γ = min S.b γ := highCutoff_min_cap hhigh hB₁H₁ hcutγ hHγ
  have hb₁H : min b₁ (v₁ (R.capC hj)) = R.cut (R.lowC hj v₁) := highCutoff_min_H hB₁H₁
  have hhigh₁ : ∀ (st : R.State j), st.v = v₁ → ∀ (hj₀ : N ≤ j), st.gate ≠ ⊥ →
      min b₁ (st.v (R.capC hj₀)) = R.cut (R.lowC hj₀ st.v) := by
    intro st hst _ _
    rw [hst]; exact hb₁H
  have hcap₁ : st₁.v (R.capC hj) ≠ ⊥ := by rw [hv]; exact hA₁.cap_pos
  by_cases hsep : Sep (R := R) hj v₁
  · obtain ⟨hlt, hsmax⟩ := hsep
    have hb₁B : b₁ = R.cut (R.lowC hj v₁) := highCutoff_of_lt hlt
    have hfloor : min (max (R.cut (R.lowC hj v₁)) (L.eC hjK v₁)) γ =
        min (max S.b (L.eC hjK S.st.v)) γ :=
      floor_min (by rw [← hb₁min, hb₁B]) (L.eC_agree hjK hγK hagree)
    have hB₁pos : ⊥ < R.cut (R.lowC hj v₁) := bot_le.trans_lt hsmax
    have hold : R.cut (R.lowC hj v₁) < γ → S.st.nonTopMax < S.b ∧ S.b < S.st.capField :=
      fun h => (L.old_active_of_sep hj hS hg hc hγN hagree ⟨hlt, hsmax⟩ h).2
    -- when the floor exceeds the cap, every old top reaches the cap
    have htopγ : γ < max (R.cut (R.lowC hj v₁)) (L.eC hjK v₁) →
        ∀ d : P.scheme.below (effP nP j), R.p d.1 = ⊤ → γ ≤ S.st.u d := by
      intro hη d hd
      by_cases hBγ : R.cut (R.lowC hj v₁) < γ
      · obtain ⟨hm₀, hbH₀⟩ := hold hBγ
        have hlow₀ := hS.low hjK hg hm₀ hbH₀ d.1 hd
        have hγfloor : γ ≤ max S.b (L.eC hjK S.st.v) := by
          rw [min_eq_right hη.le] at hfloor
          exact min_eq_right_iff.mp hfloor.symm
        exact hγfloor.trans hlow₀
      · have h := hrel₀ d
        rw [R.sel_of_top hd] at h
        have hB₀ : R.cut (R.lowC hj S.st.v) ≤ S.st.u d := min_eq_right_iff.mp h
        have hγB₀ : γ ≤ R.cut (R.lowC hj S.st.v) := by
          have h2 : min (R.cut (R.lowC hj S.st.v)) γ = γ := by
            rw [← hcutγ, min_eq_right (not_lt.mp hBγ)]
          exact min_eq_right_iff.mp h2
        exact hγB₀.trans hB₀
    by_cases hη : γ < max (R.cut (R.lowC hj v₁)) (L.eC hjK v₁)
    · -- the floor exceeds the cap: retarget the tops of the selector section
      have hF₁ : RespectsSemanticsBelow P.rows (effP nP j)
          (fun d : P.scheme.below (effP nP j) => R.sel (R.lowC hj v₁) d.1) :=
        (Active.sel_respects R hA₁).toBelow _
      have hRD : RetargetData (R := R) (K := K)
          (fun d : P.scheme.below (effP nP j) => R.sel (R.lowC hj v₁) d.1)
          (R.cut (R.lowC hj v₁)) (max (R.cut (R.lowC hj v₁)) (L.eC hjK v₁)) :=
        ⟨hF₁, hB₁vis, hB₁pos, fun d hd => (sel_le_selMax _ hd).trans_lt hsmax,
          fun d hd => (R.sel_of_top hd).symm.le,
          TopSupport.selfVis_max_of hB₁vis (L.eC_selfVis hjK hv₁), le_max_left _ _⟩
      have hface₁ : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
          R.sel (R.lowC hj v₁) a.1 = min (v₁ (R.privFace a h)) (R.cut (R.lowC hj v₁)) :=
        fun a _ => Active.sel_face R hA₁ a
      obtain ⟨u', hu', hnon', htop', hface'⟩ := exists_retarget_restore L hjK hRD hv₁
        (fun a h ha => by
          have hlt' : R.sel (R.lowC hj v₁) a.1 < R.cut (R.lowC hj v₁) :=
            (sel_le_selMax _ ha).trans_lt hsmax
          have h1 : min (R.sel (R.lowC hj v₁) a.1) (R.cut (R.lowC hj v₁)) =
              min (v₁ (R.privFace a h)) (R.cut (R.lowC hj v₁)) := by
            rw [min_eq_left (R.sel_le_cut _ _), hface₁ a h]
          exact eq_of_capAgree_of_lt h1 hlt')
        (fun a h ha => by
          have h1 := hface₁ a h
          rw [R.sel_of_top ha] at h1
          exact max_le (min_eq_right_iff.mp h1.symm) (L.eC_le_top hjK hv₁ a ha))
      have hcap₂ : ∀ d, min (u' d) γ = min (S.st.u d) γ := by
        intro d
        by_cases hd : R.p d.1 = ⊤
        · rw [min_eq_right ((htop' d hd).trans' hη.le), min_eq_right (htopγ hη d hd)]
        · rw [hnon' d hd]
          by_cases hF : R.sel (R.lowC hj v₁) d.1 < γ
          · have hF₀ : R.sel (R.lowC hj S.st.v) d.1 = R.sel (R.lowC hj v₁) d.1 :=
              eq_of_capAgree_of_lt (hselγ d.1) hF
            have h := hrel₀ d
            rw [hF₀] at h
            by_cases hB₀γ : γ ≤ R.cut (R.lowC hj S.st.v)
            · rw [← h, min_assoc, min_eq_right hB₀γ]
            · have hB₀γ' : R.cut (R.lowC hj S.st.v) < γ := not_le.mp hB₀γ
              have hB₁B₀ : R.cut (R.lowC hj v₁) = R.cut (R.lowC hj S.st.v) :=
                eq_of_capAgree_of_lt hcutγ.symm hB₀γ'
              have hlt' : R.sel (R.lowC hj v₁) d.1 < R.cut (R.lowC hj S.st.v) :=
                hB₁B₀ ▸ ((sel_le_selMax _ hd).trans_lt hsmax)
              have hu : S.st.u d = R.sel (R.lowC hj v₁) d.1 :=
                eq_of_capAgree_of_lt (x := R.sel (R.lowC hj v₁) d.1)
                  (by rw [min_eq_left hlt'.le]; exact h.symm) hlt'
              rw [hu]
          · have hγF : γ ≤ R.sel (R.lowC hj v₁) d.1 := not_lt.mp hF
            have h2 : min (R.sel (R.lowC hj S.st.v) d.1) γ = γ := by
              rw [← hselγ d.1, min_eq_right hγF]
            have hγF₀ : γ ≤ R.sel (R.lowC hj S.st.v) d.1 := min_eq_right_iff.mp h2
            have h := hrel₀ d
            have hγu : γ ≤ S.st.u d := hγF₀.trans (h ▸ min_le_left _ _)
            rw [min_eq_right hγF, min_eq_right hγu]
      have hrel₂ : ∀ (hj₀ : N ≤ j), S.st.gate ≠ ⊥ → v₁ (R.capC hj₀) ≠ ⊥ →
          ∀ d : P.scheme.below (effP nP j),
            min (u' d) (R.cut (R.lowC hj₀ v₁)) = R.sel (R.lowC hj₀ v₁) d.1 := by
        intro _ _ _ d
        by_cases hd : R.p d.1 = ⊤
        · rw [R.sel_of_top hd]; exact min_eq_right ((le_max_left _ _).trans (htop' d hd))
        · rw [hnon' d hd]; exact min_eq_left (R.sel_le_cut _ _)
      have hadm₂ : R.Admissible ⟨u', v₁, S.st.gate, S.st.shadowP, S.st.shadowC⟩ :=
        R.admissible_persist hS.adm hbot hu' hv₁ hcap₂ hagree hface' hrel₂
      refine ⟨⟨⟨u', v₁, S.st.gate, S.st.shadowP, S.st.shadowC⟩, b₁⟩,
        ⟨hadm₂, hb₁vis.mono L.K_pos, fun _ => hb₁vis, ?_, hhigh₁ _ rfl⟩, rfl, hcap₂, hb₁min, rfl,
        rfl, rfl⟩
      intro _ _ _ _ t ht
      change max b₁ (L.eC _ v₁) ≤ u' (reqCell t _)
      rw [hb₁B]; exact htop' _ ht
    · -- the floor is at most the cap: the receiving lift with the repaired cutoff
      refine ⟨⟨st₁, b₁⟩, ⟨hst₁, hb₁vis.mono L.K_pos, fun _ => hb₁vis, ?_, hhigh₁ st₁ hv⟩, hv, hu,
        hb₁min, hg₁, hP, hC⟩
      intro hjK' hg₂ _ _ t ht
      have hrel₁ := hst₁.relation hj hg₂ hcap₁
      change max b₁ (L.eC hjK' st₁.v) ≤ st₁.u (reqCell t _)
      rw [hv, hb₁B]
      have hηγ : max (R.cut (R.lowC hj v₁)) (L.eC hjK v₁) ≤ γ := not_lt.mp hη
      by_cases hBγ : R.cut (R.lowC hj v₁) < γ
      · obtain ⟨hm₀, hbH₀⟩ := hold hBγ
        have hlow₀ := hS.low hjK hg hm₀ hbH₀ t ht
        calc max (R.cut (R.lowC hj v₁)) (L.eC hjK' v₁)
            = min (max (R.cut (R.lowC hj v₁)) (L.eC hjK v₁)) γ := (min_eq_left hηγ).symm
          _ = min (max S.b (L.eC hjK S.st.v)) γ := hfloor
          _ ≤ min (S.st.u (reqCell t ((L.top_grade t ht).trans hjK))) γ :=
              min_le_min_right _ hlow₀
          _ = min (st₁.u (reqCell t ((L.top_grade t ht).trans hjK))) γ := (hu _).symm
          _ ≤ st₁.u (reqCell t _) := min_le_left _ _
      · have hηB : max (R.cut (R.lowC hj v₁)) (L.eC hjK' v₁) = R.cut (R.lowC hj v₁) :=
          le_antisymm (hηγ.trans (not_lt.mp hBγ)) (le_max_left _ _)
        rw [hηB]
        have h : min (st₁.u (reqCell t ((L.top_grade t ht).trans hjK))) (R.cut (R.lowC hj st₁.v)) =
            R.sel (R.lowC hj st₁.v) t := hrel₁ (reqCell t ((L.top_grade t ht).trans hjK))
        rw [hv, R.sel_of_top ht] at h
        exact min_eq_right_iff.mp h
  · -- no separation: the receiving lift with the repaired cutoff; LOW cannot activate
    refine ⟨⟨st₁, b₁⟩, ⟨hst₁, hb₁vis.mono L.K_pos, fun _ => hb₁vis, ?_, hhigh₁ st₁ hv⟩, hv, hu,
      hb₁min, hg₁, hP, hC⟩
    intro _ hg₂ hm hH t ht
    exfalso
    have hrel₁ := hst₁.relation hj hg₂ hcap₁
    apply hsep
    have hsep' := sep_of_low (R := R) hj (st := st₁) (b₁ := b₁) hrel₁ hm hH (fun hlt => by
      rw [hv] at hlt ⊢; exact (highCutoff_lt hlt).2)
    rw [hv] at hsep'; exact hsep'

/-! ## The request fibre at and above `N` -/

/-- **The request fibre at and above `N`** (audit16 §4, note §5.2): the face installed in old `C`
at `γ`, every current private grade at least `N` clipped at `γ`, the stored cutoff `b ∧ γ`; HIGH
by selector naturality; the frontier released exactly to the cap, then reclipped, when it exceeds
the cap under an active LOW condition. -/
theorem LowRef.exists_request_lift_aboveN {j : ℕ} (hj : N ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    (hbot : γ ≠ ⊥) (hagree : ∀ d, min (u₁ d) γ = min (S.st.u d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.u = u₁ ∧
      (∀ d, min (S₁.st.v d) γ = min (S.st.v d) γ) ∧ min S₁.b γ = min S.b γ ∧
      S₁.st.gate = S.st.gate ∧ S₁.st.shadowP = S.st.shadowP ∧ S₁.st.shadowC = S.st.shadowC := by
  have hjK : K ≤ j := L.K_lt_N.le.trans hj
  have hγN : SelfVis N γ := R.selfVis_N_of_effC hj hγ
  have hγK : SelfVis K γ := hγN.mono L.K_lt_N.le
  have hcompat : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
      min (S.st.v (R.privFace a h)) γ = min (u₁ (R.reqFace a h)) γ := by
    intro a h
    rw [← hS.adm.face a h]
    exact (hagree _).symm
  obtain ⟨v₀, hv₀, hcap₀, hface₀⟩ := R.exists_installC hS.adm.v_respects hu₁ hγ hcompat
  obtain ⟨hadm₁, hclip⟩ := R.admissible_clip hS.adm hu₁ hγ hagree hbot hv₀ hcap₀ hface₀
  by_cases hg : S.st.gate = ⊥
  · exact ⟨⟨⟨u₁, clip (N := N) γ v₀, S.st.gate, S.st.shadowP, S.st.shadowC⟩, S.b⟩,
      L.tadmissible_of_gate_bot hadm₁ hg hS.b_vis hS.b_visK, rfl, hclip, rfl, rfl, rfl, rfl⟩
  by_cases hc : S.st.v (R.capC hj) = ⊥
  · have hc₁ : clip (N := N) γ v₀ (R.capC hj) = ⊥ := by
      have h := hclip (R.capC hj)
      rw [hc, min_bot_left] at h
      exact (min_eq_bot.mp h).resolve_right hbot
    exact ⟨⟨⟨u₁, clip (N := N) γ v₀, S.st.gate, S.st.shadowP, S.st.shadowC⟩, S.b⟩,
      L.tadmissible_of_cap_bot hj hadm₁ hc₁ hS.b_vis hS.b_visK, rfl, hclip, rfl, rfl, rfl, rfl⟩
  -- the active case
  have hb₁vis : SelfVis K (min S.b γ) := selfVis_min (hS.b_visK hjK) hγK
  have hb₁min : min (min S.b γ) γ = min S.b γ := by rw [min_assoc, min_self]
  -- the activation analysis for any clipped state
  have hlowcore : ∀ (v : C.scheme.below (effC J j) → ExtOrd),
      (∀ d, min (v d) γ = min (S.st.v d) γ) → ∀ st : R.State j, st.u = u₁ →
      st.v = clip (N := N) γ v → st.shadowP = S.st.shadowP →
      st.nonTopMax < min S.b γ → min S.b γ < st.capField →
      S.b < γ ∧ S.st.nonTopMax < S.b ∧ S.b < S.st.capField := by
    intro v hcapv st hstu hstv hstP hm hH
    rw [st.capField_of_present hj, hstv] at hH
    have h1 : clip (N := N) γ v (R.capC hj) = min (v (R.capC hj)) γ := R.clip_cap hj γ v
    rw [h1] at hH
    have hbγ : S.b < γ := by
      by_contra hle
      rw [min_eq_right (not_lt.mp hle)] at hH
      exact absurd (hH.trans_le (min_le_right _ _)) (lt_irrefl _)
    have hb₁ : min S.b γ = S.b := min_eq_left hbγ.le
    rw [hb₁] at hm hH
    refine ⟨hbγ, ?_, ?_⟩
    · have hpin : ∀ d, R.p d.1 ≠ ⊤ → st.u d = S.st.u d :=
        State.pin_of_nonTopMax_lt (st := S.st) (st₁ := st) (by rw [hstu]; exact hagree) hm hbγ.le
      rw [← State.nonTopMax_eq_of_pinned hstP hpin]; exact hm
    · rw [S.st.capField_of_present hj]
      rw [hcapv] at hH
      exact hH.trans_le (min_le_left _ _)
  set st₂ : R.State j := ⟨u₁, clip (N := N) γ v₀, S.st.gate, S.st.shadowP, S.st.shadowC⟩
    with hst₂
  by_cases hact : γ < L.eC hjK (clip (N := N) γ v₀) ∧ st₂.nonTopMax < min S.b γ ∧
      min S.b γ < st₂.capField
  · -- release the frontier exactly to the cap, then reclip
    obtain ⟨he, hm, hH⟩ := hact
    obtain ⟨hbγ, -, -⟩ := hlowcore v₀ hcap₀ st₂ rfl rfl rfl hm hH
    have hshield : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
        R.p a.1 ≠ ⊤ → clip (N := N) γ v₀ (R.privFace a h) < γ := by
      intro a h ha
      have h1 : u₁ (R.reqFace a h) = clip (N := N) γ v₀ (R.privFace a h) := hadm₁.face a h
      rw [← h1]
      exact ((st₂.u_le_nonTopMax _ ha).trans_lt hm).trans_le (min_le_right _ _)
    obtain ⟨v', hv', hface', hcap', -, -, he'⟩ :=
      L.exists_release hjK (clip_respects hγ hv₀) hγ hbot he hshield
    have hcap'' : ∀ d, min (v' d) γ = min (S.st.v d) γ := fun d => (hcap' d).trans (hclip d)
    have hface'' : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
        u₁ (R.reqFace a h) = v' (R.privFace a h) :=
      fun a h => (hadm₁.face a h).trans (hface' a h).symm
    obtain ⟨hadm₃, hclip₃⟩ := R.admissible_clip hS.adm hu₁ hγ hagree hbot hv' hcap'' hface''
    refine ⟨⟨⟨u₁, clip (N := N) γ v', S.st.gate, S.st.shadowP, S.st.shadowC⟩, min S.b γ⟩,
      ⟨hadm₃, hb₁vis.mono L.K_pos, fun _ => hb₁vis, ?_,
        fun _ _ => L.high_clip hj hS hg hγN hcap''⟩, rfl, hclip₃, hb₁min, rfl,
      rfl, rfl⟩
    intro hjK' _ hm₃ hH₃ t ht
    obtain ⟨hbγ', hm₀, hbH₀⟩ := hlowcore v' hcap''
      (⟨u₁, clip (N := N) γ v', S.st.gate, S.st.shadowP, S.st.shadowC⟩ : R.State j) rfl rfl rfl
      hm₃ hH₃
    have hlow₀ := hS.low hjK hg hm₀ hbH₀ t ht
    change max (min S.b γ) (L.eC hjK' (clip (N := N) γ v')) ≤ u₁ (reqCell t _)
    rw [L.eC_clip, he', min_eq_left hbγ'.le, max_eq_right hbγ'.le]
    have hfloor : min (max (min S.b γ) (L.eC hjK (clip (N := N) γ v₀))) γ =
        min (max S.b (L.eC hjK S.st.v)) γ :=
      floor_min hb₁min (L.eC_agree hjK hγK hclip)
    have hγfloor : γ ≤ max S.b (L.eC hjK S.st.v) := by
      rw [min_eq_right (he.le.trans (le_max_right _ _))] at hfloor
      exact min_eq_right_iff.mp hfloor.symm
    exact le_of_capAgree_of_le (hagree _).symm (hγfloor.trans hlow₀)
  · -- the clipped state with the cutoff `b ∧ γ`
    refine ⟨⟨st₂, min S.b γ⟩, ⟨hadm₁, hb₁vis.mono L.K_pos, fun _ => hb₁vis, ?_,
      fun _ _ => L.high_clip hj hS hg hγN hcap₀⟩, rfl,
      hclip, hb₁min, rfl, rfl, rfl⟩
    intro hjK' _ hm hH t ht
    obtain ⟨hbγ, hm₀, hbH₀⟩ := hlowcore v₀ hcap₀ st₂ rfl rfl rfl hm hH
    have hlow₀ := hS.low hjK hg hm₀ hbH₀ t ht
    have he : ¬ γ < L.eC hjK (clip (N := N) γ v₀) := fun h => hact ⟨h, hm, hH⟩
    have hfloor : min (max (min S.b γ) (L.eC hjK (clip (N := N) γ v₀))) γ =
        min (max S.b (L.eC hjK S.st.v)) γ :=
      floor_min hb₁min (L.eC_agree hjK hγK hclip)
    change max (min S.b γ) (L.eC hjK' (clip (N := N) γ v₀)) ≤ u₁ (reqCell t _)
    calc max (min S.b γ) (L.eC hjK' (clip (N := N) γ v₀))
        = min (max (min S.b γ) (L.eC hjK (clip (N := N) γ v₀))) γ :=
          (min_eq_left (max_le (min_le_right _ _) (not_lt.mp he))).symm
      _ = min (max S.b (L.eC hjK S.st.v)) γ := hfloor
      _ ≤ min (S.st.u (reqCell t ((L.top_grade t ht).trans hjK))) γ :=
          min_le_min_right _ hlow₀
      _ = min (u₁ (reqCell t ((L.top_grade t ht).trans hjK))) γ := (hagree _).symm
      _ ≤ u₁ (reqCell t _) := min_le_left _ _

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CappedDonorLowHighFibres
section _Consolidated_002

/-! # The two-threshold same-grade fibres at every cutoff (audit16 §1; note §11 (5))

The all-grade statements of both same-grade fibres of the two-threshold family
(`LowRef.exists_private_lift`, `LowRef.exists_request_lift`): for an admissible two-threshold
state and a lawful current prescription on one original face agreeing with the state below a
permissible cap `γ`, there is an admissible state with that prescription literally, every
coordinate of the other section retained below `γ`, the cap receipts of the gate and of every
persistent field, the cap receipt of the stored cutoff, and — at a positive cap — the gate and
every shadow (every still-future field) retained **literally**.  The cases: below `K`, at bottom
cap, between `K` and `N`, and at or above `N`.

On **source profiles** (`Synchronized`), resynchronization preserves two-threshold admissibility
(`TAdmissible.resync`: the source vector, hence the non-top maximum and the cap field, is
unchanged), and both fibres carry complete cap receipts for every persistent field
(`exists_private_lift_sync`, `exists_request_lift_sync`).

This is a theorem about complete source states with one prescribed original face, not about
simultaneous exact prescriptions on two original faces or arbitrary physical histories; the
conversion of the complete field receipts into controller/node/guard receipts of a constructed
physical scheme is the separate prefix/row obligation, not asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd AmalgamationPlan

namespace CappedDonor

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C} {K : ℕ} (L : R.LowRef K)

/-! ## Both fibres at every cutoff -/

/-- **The private fibre** (all cutoffs). -/
theorem LowRef.exists_private_lift {j : ℕ} {S : R.TState j} (hS : L.TAdmissible S)
    {v₁ : C.scheme.below (effC J j) → ExtOrd} (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁)
    {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (v₁ d) γ = min (S.st.v d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.v = v₁ ∧
      (∀ d, min (S₁.st.u d) γ = min (S.st.u d) γ) ∧ R.CapReceipts γ S.st S₁.st ∧
      min S₁.b γ = min S.b γ ∧
      (γ ≠ ⊥ → S₁.st.gate = S.st.gate ∧ S₁.st.shadowP = S.st.shadowP ∧
        S₁.st.shadowC = S.st.shadowC) := by
  by_cases hbot : γ = ⊥
  · subst hbot
    obtain ⟨S₁, hS₁, hv, -⟩ := L.exists_private_lift_bot hS hv₁
    exact ⟨S₁, hS₁, hv, fun _ => by rw [min_bot_right, min_bot_right], R.capReceipts_bot _ _,
      by rw [min_bot_right, min_bot_right], fun h => absurd rfl h⟩
  by_cases hjK : j < K
  · exact L.exists_private_lift_lt_K hjK hS hv₁ hγ hagree
  by_cases hjN : j < N
  · obtain ⟨S₁, hS₁, hv, hu, hb, hg, hP, hC⟩ :=
      L.exists_private_lift_belowN (not_lt.mp hjK) hjN hS hv₁ hγ hbot hagree
    exact ⟨S₁, hS₁, hv, hu, R.capReceipts_of_eq γ hg hP hC, hb, fun _ => ⟨hg, hP, hC⟩⟩
  · obtain ⟨S₁, hS₁, hv, hu, hb, hg, hP, hC⟩ :=
      L.exists_private_lift_aboveN (not_lt.mp hjN) hS hv₁ hγ hbot hagree
    exact ⟨S₁, hS₁, hv, hu, R.capReceipts_of_eq γ hg hP hC, hb, fun _ => ⟨hg, hP, hC⟩⟩

/-- **The request fibre** (all cutoffs). -/
theorem LowRef.exists_request_lift {j : ℕ} {S : R.TState j} (hS : L.TAdmissible S)
    {u₁ : P.scheme.below (effP nP j) → ExtOrd} (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁)
    {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (u₁ d) γ = min (S.st.u d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.u = u₁ ∧
      (∀ d, min (S₁.st.v d) γ = min (S.st.v d) γ) ∧ R.CapReceipts γ S.st S₁.st ∧
      min S₁.b γ = min S.b γ ∧
      (γ ≠ ⊥ → S₁.st.gate = S.st.gate ∧ S₁.st.shadowP = S.st.shadowP ∧
        S₁.st.shadowC = S.st.shadowC) := by
  by_cases hbot : γ = ⊥
  · subst hbot
    obtain ⟨S₁, hS₁, hu, -⟩ := L.exists_request_lift_bot hS hu₁
    exact ⟨S₁, hS₁, hu, fun _ => by rw [min_bot_right, min_bot_right], R.capReceipts_bot _ _,
      by rw [min_bot_right, min_bot_right], fun h => absurd rfl h⟩
  by_cases hjK : j < K
  · exact L.exists_request_lift_lt_K hjK hS hu₁ hγ hagree
  by_cases hjN : j < N
  · obtain ⟨S₁, hS₁, hu, hv, hb, hg, hP, hC⟩ :=
      L.exists_request_lift_belowN (not_lt.mp hjK) hjN hS hu₁ hγ hbot hagree
    exact ⟨S₁, hS₁, hu, hv, R.capReceipts_of_eq γ hg hP hC, hb, fun _ => ⟨hg, hP, hC⟩⟩
  · obtain ⟨S₁, hS₁, hu, hv, hb, hg, hP, hC⟩ :=
      L.exists_request_lift_aboveN (not_lt.mp hjN) hS hu₁ hγ hbot hagree
    exact ⟨S₁, hS₁, hu, hv, R.capReceipts_of_eq γ hg hP hC, hb, fun _ => ⟨hg, hP, hC⟩⟩

/-! ## Source profiles -/

/-- The source vector is unchanged by resynchronization. -/
theorem sourceProfile_resync {j : ℕ} (st : R.State j) :
    (resync st).sourceProfile = st.sourceProfile := by
  funext f
  by_cases h : f.grade ≤ j
  · rw [State.sourceProfile_of_present _ h, State.sourceProfile_of_present _ h]
    cases f <;> rfl
  · rw [State.sourceProfile_of_future _ h, State.sourceProfile_of_future _ h]
    cases f with
    | req d => exact resync_shadowP_of_future st h
    | priv d => exact resync_shadowC_of_future st h
    | gate => rfl

theorem nonTopMax_resync {j : ℕ} (st : R.State j) : (resync st).nonTopMax = st.nonTopMax := by
  unfold State.nonTopMax; rw [sourceProfile_resync]

theorem capField_resync {j : ℕ} (st : R.State j) : (resync st).capField = st.capField := by
  unfold State.capField; rw [sourceProfile_resync]

/-- Resynchronization preserves two-threshold admissibility. -/
theorem LowRef.TAdmissible.resync {j : ℕ} {S : R.TState j} (hS : L.TAdmissible S) :
    L.TAdmissible ⟨resync S.st, S.b⟩ where
  adm := hS.adm.resync
  b_vis := hS.b_vis
  b_visK := hS.b_visK
  low hj hg hm hH := by
    rw [nonTopMax_resync] at hm
    rw [capField_resync] at hH
    exact hS.low hj hg hm hH
  high := hS.high

/-- **The private fibre on source profiles**: admissible, synchronized, with complete cap
receipts for every persistent field and for the stored cutoff. -/
theorem LowRef.exists_private_lift_sync {j : ℕ} {S : R.TState j} (hS : L.TAdmissible S)
    (hs : Synchronized S.st) {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (v₁ d) γ = min (S.st.v d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ Synchronized S₁.st ∧ S₁.st.v = v₁ ∧
      (∀ d, min (S₁.st.u d) γ = min (S.st.u d) γ) ∧ R.CapReceipts γ S.st S₁.st ∧
      min S₁.b γ = min S.b γ := by
  obtain ⟨S₁, hS₁, hv, hu, hrec, hb, -⟩ := L.exists_private_lift hS hv₁ hγ hagree
  refine ⟨⟨resync S₁.st, S₁.b⟩, hS₁.resync, resync_synchronized hS₁.adm, hv, hu, ?_, hb⟩
  exact resync_capReceipts (R := R) hs hγ hu (fun d => by rw [hv]; exact hagree d) hrec

/-- **The request fibre on source profiles**. -/
theorem LowRef.exists_request_lift_sync {j : ℕ} {S : R.TState j} (hS : L.TAdmissible S)
    (hs : Synchronized S.st) {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (u₁ d) γ = min (S.st.u d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ Synchronized S₁.st ∧ S₁.st.u = u₁ ∧
      (∀ d, min (S₁.st.v d) γ = min (S.st.v d) γ) ∧ R.CapReceipts γ S.st S₁.st ∧
      min S₁.b γ = min S.b γ := by
  obtain ⟨S₁, hS₁, hu, hv, hrec, hb, -⟩ := L.exists_request_lift hS hu₁ hγ hagree
  refine ⟨⟨resync S₁.st, S₁.b⟩, hS₁.resync, resync_synchronized hS₁.adm, hu, hv, ?_, hb⟩
  exact resync_capReceipts (R := R) hs hγ (fun d => by rw [hu]; exact hagree d) hv hrec

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CappedDonorLowHighNormalization
section _Consolidated_003

/-! # Current-grade normalization and the terminal-block decoding of the two-threshold family
(audit16 §5; note §7, §11 (1), (6))

**Closure under current-grade maps** (`TAdmissible.map`): every bottom-reflecting normalized
witness through the grades currently present (and grade one) preserves two-threshold
admissibility.  LOW transports because a strict *output* antecedent reflects through a monotone
map to a strict source antecedent (`lt_of_map_lt`), the non-top maximum and the cap field commute
with the map (`nonTopMax_map`, `capField_map`), and the frontier commutes once the map commutes
with replacement through `K` (`eC_map`); HIGH transports through `cut_map`.  No commutation
through the private arity is needed.

**Canonical normalization on the complete inventory** (`TField`, `TState.profile`,
`normalizeT`): the paired point/orbit encoder built from the values of the **complete** source
vector — every receiving field *and the stored cutoff* — applied to every field.  It preserves
admissibility (`normalizeT_tadmissible`) and synchronization, yields coded (`normalizeT_coded`,
block bound `2·|TField|`) and `j`-short (`normalizeT_short`) values with literal top and bottom
preserved, and has relative prefix preservation (`normalizeT_prefix`).  Both same-grade fibres on
source profiles compose with it (`exists_private_lift_normalized`,
`exists_request_lift_normalized`).

**The supported decoding contract with terminal-block top** (`exists_terminal_decoding`): for
any admissible state, choose a fresh limit block floor `λ` above every proper value of the source
vector and above a prescribed prefix cut, and `β = λ + j`; capping at `β` (`capWitness`, a
bottom-reflecting witness through `j`) gives an admissible **proper** state with the same prefix
below the cut; the reviewer's right-filled decoder reads its normalization back exactly
(`decode_normalize`), and collapsing the **whole** terminal block and everything above to top
(`collapseBlock`, a bottom-reflecting witness through `j` because it acts on whole blocks:
`collapseBlock_witness`) recovers the original vector literally, tops included.  The composite
outgoing map is one normalized witness through `j` (`Witness.comp_of_bottom_reflecting`).  A
jump only at the endpoint `β` would not commute with replacement on the short strip below `β`;
whole-block collapse does.  Normalization itself does not retain a top-valued prescription
literally; the fibre retained it before coding and the decoder reads it back.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd AmalgamationPlan

/-! ## Order facts about limit block floors -/

/-- Below a limit block floor, replacement stays below it. -/
theorem evr_lt_of_lt_limit {l : Ordinal.{0}} (hl : limitPart l = l) {x : ExtOrd}
    (hx : x < ofOrd l) (k i : ℕ) : extVisibilityReplace x k i < ofOrd l := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [extVisibilityReplace_bot]; exact hx
  · exact absurd hx not_top_lt
  · rw [extVisibilityReplace_ofOrd]
    unfold visibilityReplace
    split_ifs with hf
    · unfold ordinalReplace
      rw [ofOrd_lt_ofOrd] at hx ⊢
      have h1 : limitPart α < limitPart l := by
        rw [hl]
        exact (limitPart_le α).trans_lt hx
      exact (((add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 i)).trans_le
        (limitPart_add_omega0_le h1)).trans_le hl.le
    · exact hx

/-- Above a limit block floor, replacement stays above it. -/
theorem le_evr_of_limit_le {l : Ordinal.{0}} (hl : limitPart l = l) {x : ExtOrd}
    (hx : ofOrd l ≤ x) (k i : ℕ) : ofOrd l ≤ extVisibilityReplace x k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · exact absurd hx (not_le.mpr (bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)))
  · rw [extVisibilityReplace_top]; exact le_top
  · rw [extVisibilityReplace_ofOrd]
    unfold visibilityReplace
    split_ifs with hf
    · unfold ordinalReplace
      rw [ofOrd_le_ofOrd] at hx ⊢
      have h1 : l ≤ limitPart α := by rw [← hl]; exact limitPart_mono hx
      exact h1.trans le_self_add
    · exact hx

/-! ## Two elementary witnesses -/

/-- Capping at a `j`-visible positive value is a bottom-reflecting witness through `j`. -/
theorem capWitness {j : ℕ} {β : ExtOrd} (hβ : SelfVis j β) (hβbot : β ≠ ⊥) :
    Witness (gTop j) (fun x => min x β) where
  anti := (witness_id j).anti
  vis := (witness_id j).vis
  bot := min_bot_left _
  mono := fun _ _ h => min_le_min_right _ h
  clause5 := by
    intro x kk hle i hi
    by_cases hkk : kk ≤ j
    · exact (evr_min_of_selfVis hβ hkk hi x).symm
    · rw [gTop_of_gt (not_le.mp hkk), le_bot_iff] at hle
      have hx : x = ⊥ := (min_eq_bot.mp hle).resolve_right hβbot
      rw [hx, extVisibilityReplace_bot, min_bot_left, extVisibilityReplace_bot]

theorem capWitness_reflects_bottom {β : ExtOrd} (hβbot : β ≠ ⊥) (x : ExtOrd)
    (h : min x β = ⊥) : x = ⊥ := (min_eq_bot.mp h).resolve_right hβbot

/-- Collapse a whole terminal block and everything above it to top. -/
noncomputable def collapseBlock (l : Ordinal.{0}) (x : ExtOrd) : ExtOrd :=
  if ofOrd l ≤ x then ⊤ else x

theorem collapseBlock_of_le {l : Ordinal.{0}} {x : ExtOrd} (h : ofOrd l ≤ x) :
    collapseBlock l x = ⊤ := by
  unfold collapseBlock; rw [ite_eq_left h]

theorem collapseBlock_of_lt {l : Ordinal.{0}} {x : ExtOrd} (h : x < ofOrd l) :
    collapseBlock l x = x := by
  unfold collapseBlock; rw [ite_eq_right (not_le.mpr h)]

theorem collapseBlock_reflects_bottom (l : Ordinal.{0}) (x : ExtOrd) (h : collapseBlock l x = ⊥) :
    x = ⊥ := by
  unfold collapseBlock at h
  split_ifs at h with hx
  · exact absurd h top_ne_bot
  · exact h

/-- Whole-block collapse at a limit floor is a witness through every grade. -/
theorem collapseBlock_witness (j : ℕ) {l : Ordinal.{0}} (hl : limitPart l = l) :
    Witness (gTop j) (collapseBlock l) where
  anti := (witness_id j).anti
  vis := (witness_id j).vis
  bot := collapseBlock_of_lt (bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _))
  mono := by
    intro x y hxy
    by_cases hx : ofOrd l ≤ x
    · rw [collapseBlock_of_le hx, collapseBlock_of_le (hx.trans hxy)]
    · rw [collapseBlock_of_lt (not_le.mp hx)]
      by_cases hy : ofOrd l ≤ y
      · rw [collapseBlock_of_le hy]; exact le_top
      · rw [collapseBlock_of_lt (not_le.mp hy)]; exact hxy
  clause5 := by
    intro x kk hle i hi
    by_cases hx : ofOrd l ≤ x
    · rw [collapseBlock_of_le hx, collapseBlock_of_le (le_evr_of_limit_le hl hx kk i),
        extVisibilityReplace_top]
    · rw [collapseBlock_of_lt (not_le.mp hx),
        collapseBlock_of_lt (evr_lt_of_lt_limit hl (not_le.mp hx) kk i)]

/-- Readback: collapsing the terminal block after capping at `β ≥ λ` recovers every value below
`λ` and literal top. -/
theorem collapseBlock_min {l : Ordinal.{0}} {β x : ExtOrd} (hβ : ofOrd l ≤ β)
    (hx : x < ofOrd l ∨ x = ⊤) : collapseBlock l (min x β) = x := by
  rcases hx with hx | rfl
  · rw [min_eq_left (hx.le.trans hβ), collapseBlock_of_lt hx]
  · rw [min_top_left, collapseBlock_of_le hβ]

namespace CappedDonor

variable {nP J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}

/-! ## The complete inventory: receiving fields and the stored cutoff -/

/-- The complete field inventory of the two-threshold family: the receiving fields and the stored
cutoff. -/
inductive TField {nP J : ℕ} (P : SemScheme (nP + 1)) (C : SemScheme J)
  | field (f : Field P C)
  | cutoff

/-- The complete inventory as a sum type. -/
def TField.equivSum : TField P C ≃ Field P C ⊕ Unit where
  toFun
    | .field f => Sum.inl f
    | .cutoff => Sum.inr ()
  invFun
    | Sum.inl f => .field f
    | Sum.inr _ => .cutoff
  left_inv f := by cases f <;> rfl
  right_inv s := by rcases s with f | ⟨⟩ <;> rfl

instance : Fintype (TField P C) := Fintype.ofEquiv _ TField.equivSum.symm

namespace Ref

variable {I : Type*} [Fintype I] {N : ℕ} {R : Ref I nP N J P C}

/-- The complete source vector of a two-threshold state. -/
noncomputable def TState.profile {j : ℕ} (S : R.TState j) : TField P C → ExtOrd
  | .field f => S.st.sourceProfile f
  | .cutoff => S.b

/-- Apply a scalar map to every field, including the stored cutoff. -/
def mapT {j : ℕ} (σ : ExtOrd → ExtOrd) (S : R.TState j) : R.TState j :=
  ⟨mapState σ S.st, σ S.b⟩

theorem profile_mapT (σ : ExtOrd → ExtOrd) {j : ℕ} (S : R.TState j) (f : TField P C) :
    (mapT σ S).profile f = σ (S.profile f) := by
  cases f with
  | field f => exact sourceProfile_map σ S.st f
  | cutoff => rfl

/-! ## Closure under current-grade maps -/

section Map

variable {Kσ : ℕ} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop Kσ) σ)

include hσ

theorem lt_of_map_lt {x y : ExtOrd} (h : σ x < σ y) : x < y :=
  lt_of_not_ge fun hle => not_le.mpr h (hσ.mono hle)

theorem nonTopMax_map {j : ℕ} (st : R.State j) : (mapState σ st).nonTopMax = σ st.nonTopMax := by
  classical
  unfold State.nonTopMax
  rw [Finset.apply_sup_eq_sup_comp σ (fun _ _ => hσ.mono.map_max) hσ.bot]
  congr 1
  funext d
  exact sourceProfile_map σ st _

omit hσ in
theorem capField_map (σ : ExtOrd → ExtOrd) {j : ℕ} (st : R.State j) :
    (mapState σ st).capField = σ st.capField :=
  sourceProfile_map σ st _

variable {K : ℕ} (L : R.LowRef K)

/-- The frontier commutes with a witness through `K`. -/
theorem LowRef.eC_map (hK : K ≤ Kσ) {j : ℕ} (hj : K ≤ j) (v : C.scheme.below (effC J j) → ExtOrd) :
    L.eC hj (fun d => σ (v d)) = σ (L.eC hj v) := by
  unfold LowRef.eC LowRef.lowD LowRef.e
  rw [hσ.mono.map_min, map_comm hσ hK _ le_rfl]

/-- **Closure under current-grade maps**: a bottom-reflecting normalized witness through the
present grades (and grade one) preserves two-threshold admissibility. -/
theorem LowRef.TAdmissible.map {j : ℕ} (hK : (effC J j).2 ≤ Kσ) (h1 : 1 ≤ Kσ)
    (hbot : ∀ x, σ x = ⊥ → x = ⊥) {S : R.TState j} (hS : L.TAdmissible S) :
    L.TAdmissible (mapT σ S) where
  adm := hS.adm.map hσ hK h1 hbot
  b_vis := selfVis_map hσ h1 hS.b_vis
  b_visK hjK :=
    selfVis_map hσ ((le_min hjK (L.K_lt_N.le.trans R.N_le)).trans hK) (hS.b_visK hjK)
  low hjK hg hm hH t ht := by
    have hKσ : K ≤ Kσ := (le_min hjK (L.K_lt_N.le.trans R.N_le)).trans hK
    change (mapState σ S.st).nonTopMax < σ S.b at hm
    change σ S.b < (mapState σ S.st).capField at hH
    rw [nonTopMax_map hσ] at hm
    rw [capField_map] at hH
    change max (σ S.b) (L.eC hjK (fun d => σ (S.st.v d))) ≤ σ (S.st.u _)
    rw [L.eC_map hσ hKσ, ← hσ.mono.map_max]
    exact hσ.mono (hS.low hjK ((map_ne_bot_iff hσ hbot _).mp hg) (lt_of_map_lt hσ hm)
      (lt_of_map_lt hσ hH) t ht)
  high hj hg := by
    have hN : N ≤ Kσ := (le_min hj R.N_le).trans hK
    change min (σ S.b) (σ (S.st.v (R.capC hj))) = R.cut (fun e => σ (R.lowC hj S.st.v e))
    rw [cut_map hσ hN, ← hσ.mono.map_min, hS.high hj ((map_ne_bot_iff hσ hbot _).mp hg)]

end Map

/-! ## Canonical normalization on the complete inventory -/

/-- The complete inventory of a two-threshold state: the ordinal values of its source vector,
the stored cutoff included. -/
noncomputable def TState.inventory {j : ℕ} (S : R.TState j) : Finset Ordinal.{0} :=
  PairedSlotEncoding.values S.profile

/-- The canonical incoming encoder of a two-threshold state at its cutoff. -/
noncomputable def TState.encoder {j : ℕ} (S : R.TState j) : ExtOrd → ExtOrd :=
  PairedSlotIncoming.encoder j S.inventory

theorem TState.encoder_witness {j : ℕ} (S : R.TState j) : Witness (gTop j) S.encoder :=
  PairedSlotIncoming.encoder_witness j S.inventory

theorem TState.encoder_reflects_bottom {j : ℕ} (S : R.TState j) (x : ExtOrd)
    (h : S.encoder x = ⊥) : x = ⊥ :=
  PairedSlotIncoming.encoder_reflects_bottom j S.inventory x h

/-- **Canonical normalization** of a two-threshold state on its complete inventory. -/
noncomputable def normalizeT {j : ℕ} (S : R.TState j) : R.TState j := mapT S.encoder S

/-- On the complete source vector, normalization is the paired-slot normalization. -/
theorem profile_normalizeT {j : ℕ} (S : R.TState j) (f : TField P C) :
    (normalizeT S).profile f = PairedSlotEncoding.normalize j S.profile f := by
  rw [normalizeT, profile_mapT]
  exact PairedSlotIncoming.encoder_profile j S.profile f

variable {K : ℕ} (L : R.LowRef K)

/-- Normalization preserves two-threshold admissibility, at the current grade. -/
theorem LowRef.normalizeT_tadmissible {j : ℕ} (hj : 1 ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) : L.TAdmissible (normalizeT S) :=
  hS.map S.encoder_witness L (min_le_left j J) hj S.encoder_reflects_bottom

/-- Normalization preserves synchronization of the receiving state. -/
theorem normalizeT_synchronized {j : ℕ} (hj : 1 ≤ j) {S : R.TState j}
    (hs : Synchronized S.st) : Synchronized (normalizeT S).st :=
  hs.map S.encoder_witness hj

/-- Every normalized value other than literal top lies in the coded alphabet with block bound
twice the size of the complete inventory. -/
theorem normalizeT_coded {j : ℕ} (S : R.TState j) (f : TField P C) (hf : S.profile f ≠ ⊤) :
    (normalizeT S).profile f ∈ ExtOrd.codedAlphabet (2 * Fintype.card (TField P C)) j := by
  rw [profile_normalizeT]
  exact PairedSlotEncoding.normalize_mem j S.profile f hf

/-- Every normalized value is `j`-short. -/
theorem normalizeT_short {j : ℕ} (S : R.TState j) (f : TField P C) :
    SharpWitnessComposition.Short j ((normalizeT S).profile f) := by
  rw [profile_normalizeT]
  rcases ExtOrd.cases (S.profile f) with hb | ht | ⟨a, ha⟩
  · exact Or.inl ((PairedSlotEncoding.normalize_bot_iff j _ f).mpr hb)
  · exact Or.inr (Or.inl (by simp only [PairedSlotEncoding.normalize, ht]))
  · refine Or.inr (Or.inr ⟨_, PairedSlotEncoding.normalize_ofOrd ha, ?_⟩)
    rw [finitePart_mul_add]
    exact PairedSlotEncoding.offset_le j _ a

theorem normalizeT_top {j : ℕ} (S : R.TState j) (f : TField P C) (hf : S.profile f = ⊤) :
    (normalizeT S).profile f = ⊤ := by
  rw [profile_normalizeT]
  simp only [PairedSlotEncoding.normalize, hf]

theorem normalizeT_bot_iff {j : ℕ} (S : R.TState j) (f : TField P C) :
    (normalizeT S).profile f = ⊥ ↔ S.profile f = ⊥ := by
  rw [profile_normalizeT]
  exact PairedSlotEncoding.normalize_bot_iff j _ f

/-- **Relative prefix preservation**: states agreeing on every field of the complete inventory
below a `j`-visible cut have the same normalized value at every field below the cut. -/
theorem normalizeT_prefix {j : ℕ} {S S' : R.TState j} {h : Ordinal.{0}} (hh : j ≤ finitePart h)
    (hpq : ∀ f, min (S.profile f) (ofOrd h) = min (S'.profile f) (ofOrd h)) (f : TField P C)
    (hf : S.profile f < ofOrd h) : (normalizeT S).profile f = (normalizeT S').profile f := by
  rw [profile_normalizeT, profile_normalizeT]
  exact PairedSlotEncoding.normalize_prefix hh hpq f hf

/-! ## Normalized repairs stay in the catalogue -/

/-- The private fibre on source profiles, followed by normalization. -/
theorem LowRef.exists_private_lift_normalized {j : ℕ} (hj : 1 ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) (hs : Synchronized S.st) {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (v₁ d) γ = min (S.st.v d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ Synchronized S₁.st ∧ S₁.st.v = v₁ ∧
      (∀ d, min (S₁.st.u d) γ = min (S.st.u d) γ) ∧ R.CapReceipts γ S.st S₁.st ∧
      min S₁.b γ = min S.b γ ∧ L.TAdmissible (normalizeT S₁) ∧
      Synchronized (normalizeT S₁).st ∧
      ∀ f, SharpWitnessComposition.Short j ((normalizeT S₁).profile f) := by
  obtain ⟨S₁, hS₁, hs₁, hv, hu, hrec, hb⟩ := L.exists_private_lift_sync hS hs hv₁ hγ hagree
  exact ⟨S₁, hS₁, hs₁, hv, hu, hrec, hb, L.normalizeT_tadmissible hj hS₁,
    normalizeT_synchronized hj hs₁, normalizeT_short S₁⟩

/-- The request fibre on source profiles, followed by normalization. -/
theorem LowRef.exists_request_lift_normalized {j : ℕ} (hj : 1 ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) (hs : Synchronized S.st) {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (u₁ d) γ = min (S.st.u d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ Synchronized S₁.st ∧ S₁.st.u = u₁ ∧
      (∀ d, min (S₁.st.v d) γ = min (S.st.v d) γ) ∧ R.CapReceipts γ S.st S₁.st ∧
      min S₁.b γ = min S.b γ ∧ L.TAdmissible (normalizeT S₁) ∧
      Synchronized (normalizeT S₁).st ∧
      ∀ f, SharpWitnessComposition.Short j ((normalizeT S₁).profile f) := by
  obtain ⟨S₁, hS₁, hs₁, hu, hv, hrec, hb⟩ := L.exists_request_lift_sync hS hs hu₁ hγ hagree
  exact ⟨S₁, hS₁, hs₁, hu, hv, hrec, hb, L.normalizeT_tadmissible hj hS₁,
    normalizeT_synchronized hj hs₁, normalizeT_short S₁⟩

/-! ## The supported decoding contract with terminal-block top -/

/-- A fresh limit block floor above every proper value of the source vector and above a given
ordinal. -/
noncomputable def TState.freshFloor {j : ℕ} (S : R.TState j) (h : Ordinal.{0}) : Ordinal.{0} :=
  Ordinal.omega0 * ((insert h (PairedSlotEncoding.values S.profile)).sup id + 1)

theorem TState.freshFloor_limit {j : ℕ} (S : R.TState j) (h : Ordinal.{0}) :
    limitPart (S.freshFloor h) = S.freshFloor h :=
  limitPart_omega0_mul _

theorem TState.lt_freshFloor {j : ℕ} (S : R.TState j) (h : Ordinal.{0}) {a : Ordinal.{0}}
    (ha : a ∈ insert h (PairedSlotEncoding.values S.profile)) : a < S.freshFloor h := by
  unfold TState.freshFloor
  set m : Ordinal.{0} := (insert h (PairedSlotEncoding.values S.profile)).sup id with hm
  have h1 : a ≤ m := Finset.le_sup (f := id) ha
  have h2 : m + 1 ≤ Ordinal.omega0 * (m + 1) := Ordinal.le_mul_right _ Ordinal.omega0_pos
  have h3 : a < m + 1 := Order.lt_add_one_iff.mpr h1
  exact h3.trans_le h2

theorem TState.profile_lt_freshFloor {j : ℕ} (S : R.TState j) (h : Ordinal.{0}) (f : TField P C) :
    S.profile f < ofOrd (S.freshFloor h) ∨ S.profile f = ⊤ := by
  rcases ExtOrd.cases (S.profile f) with hb | ht | ⟨a, ha⟩
  · exact Or.inl (hb ▸ bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _))
  · exact Or.inr ht
  · refine Or.inl ?_
    rw [ha, ofOrd_lt_ofOrd]
    exact S.lt_freshFloor h (Finset.mem_insert_of_mem
      (PairedSlotEncoding.mem_values.mpr ⟨f, ha⟩))

theorem TState.h_lt_freshFloor {j : ℕ} (S : R.TState j) (h : Ordinal.{0}) :
    h < S.freshFloor h :=
  S.lt_freshFloor h (Finset.mem_insert_self _ _)

/-- **The supported decoding contract with terminal-block top**: capping an admissible state at
`β = λ + j` for the fresh limit floor `λ` gives an admissible proper state with the same prefix
below any prescribed cut `h < λ`; the right-filled decoder of the capped inventory reads its
canonical normalization back exactly, and whole-block collapse recovers the original vector,
literal tops included; the composite is one normalized witness through `j`. -/
theorem LowRef.exists_terminal_decoding {j : ℕ} (hj : 1 ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) (h : Ordinal.{0}) :
    ∃ (l : Ordinal.{0}) (β : ExtOrd), limitPart l = l ∧ β = ofOrd (l + j) ∧ SelfVis j β ∧
      L.TAdmissible (mapT (fun x => min x β) S) ∧
      (∀ f, (mapT (fun x => min x β) S).profile f ≠ ⊤) ∧
      (∀ f, min ((mapT (fun x => min x β) S).profile f) (ofOrd h) = min (S.profile f) (ofOrd h)) ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧
        ∀ f, δ ((normalizeT (mapT (fun x => min x β) S)).profile f) = S.profile f := by
  set l := S.freshFloor h with hl
  have hlim : limitPart l = l := S.freshFloor_limit h
  set β : ExtOrd := ofOrd (l + j) with hβdef
  have hβvis : SelfVis j β := by
    rw [hβdef, selfVis_ofOrd_iff]
    have := finitePart_limitPart_add_nat l j
    rw [hlim] at this
    rw [this]
  have hβbot : β ≠ ⊥ := ofOrd_ne_bot _
  have hlβ : ofOrd l ≤ β := ofOrd_le_ofOrd.mpr le_self_add
  have hcap : L.TAdmissible (mapT (fun x => min x β) S) :=
    hS.map (capWitness hβvis hβbot) L (min_le_left j J) hj (capWitness_reflects_bottom hβbot)
  have hproper : ∀ f, (mapT (fun x => min x β) S).profile f ≠ ⊤ := by
    intro f
    rw [profile_mapT]
    exact fun ht => ofOrd_ne_top _ ((min_eq_top.mp ht).2)
  have hprefix : ∀ f, min ((mapT (fun x => min x β) S).profile f) (ofOrd h) =
      min (S.profile f) (ofOrd h) := by
    intro f
    rw [profile_mapT, min_assoc, min_eq_right
      ((ofOrd_le_ofOrd.mpr (S.h_lt_freshFloor h).le).trans hlβ)]
  refine ⟨l, β, hlim, rfl, hβvis, hcap, hproper, hprefix, ?_⟩
  -- the outgoing map: the right-filled decoder followed by whole-block collapse
  have hG : ∀ z ∈ (∅ : Finset ExtOrd), SelfVis j z := fun z hz => absurd hz (Finset.notMem_empty z)
  refine ⟨collapseBlock l ∘ PairedSlotDecoder.decode j
    (PairedSlotEncoding.values (mapT (fun x => min x β) S).profile) ∅ β,
    Witness.comp_of_bottom_reflecting (PairedSlotDecoder.decode_witness hG hβvis)
      (collapseBlock_witness j hlim) le_rfl (collapseBlock_reflects_bottom l), ?_⟩
  intro f
  rw [Function.comp_apply, profile_normalizeT,
    PairedSlotDecoder.decode_normalize hG hβvis hproper f, profile_mapT]
  exact collapseBlock_min hlβ (S.profile_lt_freshFloor h f)

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CappedDonorAdmission
section _Consolidated_004

/-! # Concrete source admission: complete-vector restriction and downward admission

The recursive physical construction (newapproach8/9) consumes a *scalar source family*
`S_j ⊆ (TField P C → ExtOrd)` with six closure properties.  This file instantiates that family
by the repository's actual two-threshold predicate — not by an unspecified family whose closure is
postulated — and banks the closure results that follow from the existing normalization theorems
(new19 §§1.1–1.3):

* `SourceAdmitted j a`: some two-threshold state at cutoff `j` is `TAdmissible` for the low
  reference, synchronized, and has complete source vector `a`.
* `sourceProfile_eq_persistent`: in an admissible synchronized state every persistent value *is*
  the source value — present numerical values are already `1`-visible (positive grade), future
  values are persistent by definition.  No equality between distinct future root channels is
  imposed.
* **Complete-vector restriction** (`sourceProfile_restrict_of_sync`, `profile_restrictT`):
  restricting a synchronized admissible state to a lower cutoff keeps the *entire* source vector,
  including the fields that cross from numerical to future status.  Synchronization is what
  justifies this; restriction of an arbitrary state can change a crossing field's source read.
* **Downward admission** (`SourceAdmitted.restrict`): `Adm_j a → Adm_i a` for `i ≤ j`.  Any LOW or
  HIGH obligation active at `i` was active at `j` with the same readings (the low frontier, the
  cap and the request tops are present at both cutoffs).
* **Closure under bottom-reflecting normalized maps, permissible positive caps and canonical
  normalization** (`SourceAdmitted.map`, `.positive_cap`, `.normalize`), from
  `LowRef.TAdmissible.map`, `capWitness` and `normalizeT_*`; at cap `⊥` the zero state is used
  instead (`SourceAdmitted.zero`), never a false bottom-reflection hypothesis.
* `SourceAdmitted.restrict_normalize`: the predecessor call `Norm_i a ∈ Q_i` for `i ≤ j`.

**Upward admission is deliberately absent**: `Adm_{K-1} a` does not imply `Adm_K a`, nor
`Adm_{N-1} a` implies `Adm_N a` (new19 §1.5 retains explicit failures); activation adds new
admitted layers and never re-admits old profiles at a higher grade.  Nothing here asserts that an
arbitrary lawful physical output is admitted or synchronized.  Grade-one positive monotone
interpolation (new19 §1.4) is not banked here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.CappedDonor.Ref

open Transform Value ExtOrd AmalgamationPlan
noncomputable section

variable {I : Type*} [Fintype I] {nP N J K : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C} (L : R.LowRef K)

/-- **Concrete source admission** at cutoff `j`: the complete source vectors of the two-threshold
states that are admissible for the low reference and synchronized. -/
def LowRef.SourceAdmitted (j : ℕ) (a : TField P C → ExtOrd) : Prop :=
  ∃ S : R.TState j, L.TAdmissible S ∧ Synchronized S.st ∧ S.profile = a

omit [Fintype I] in
/-- Every field has positive grade. -/
theorem field_grade_pos (f : Field P C) : 1 ≤ f.grade := by
  cases f with
  | req d => exact P.scheme.grade_pos d
  | priv d => exact C.scheme.grade_pos d
  | gate => exact le_rfl

/-! ## Synchronization identifies the persistent and source vectors -/

/-- In an admissible synchronized state every persistent value is the source value: present
numerical values are `1`-visible, future values are persistent by definition. -/
theorem sourceProfile_eq_persistent {j : ℕ} {st : R.State j} (ha : R.Admissible st)
    (hs : Synchronized st) : st.sourceProfile = st.persistent := by
  funext f
  by_cases hf : f.grade ≤ j
  · have hv : SelfVis 1 (st.numeric f hf) :=
      selfVis_mono (ha.numeric_selfVis f hf) (field_grade_pos f)
    have hh := hs f
    rw [st.sourceProfile_of_present hf, hv] at hh
    exact (st.sourceProfile_of_present hf).trans hh.symm
  · exact st.sourceProfile_of_future hf

/-! ## Complete-vector restriction -/

/-- **Restriction keeps the complete source vector**, the fields crossing from numerical to
future status included; synchronization supplies the crossing case. -/
theorem sourceProfile_restrict_of_sync {i j : ℕ} (hij : i ≤ j) {st : R.State j}
    (ha : R.Admissible st) (hs : Synchronized st) :
    (restrict hij st).sourceProfile = st.sourceProfile := by
  funext f
  by_cases hf : f.grade ≤ i
  · rw [State.sourceProfile_of_present _ hf, restrict_numeric,
      State.sourceProfile_of_present _ (hf.trans hij)]
  · rw [State.sourceProfile_of_future _ hf]
    change st.persistent f = st.sourceProfile f
    exact (congrFun (sourceProfile_eq_persistent ha hs) f).symm

/-- Restriction preserves synchronization. -/
theorem synchronized_restrict {i j : ℕ} (hij : i ≤ j) {st : R.State j} (ha : R.Admissible st)
    (hs : Synchronized st) : Synchronized (restrict hij st) := by
  intro f
  rw [sourceProfile_restrict_of_sync hij ha hs]
  change st.persistent f = extVisibilityReplace (st.sourceProfile f) 1 1
  exact hs f

/-- Restrict a two-threshold state to a lower cutoff, keeping the stored cutoff. -/
def restrictT {i j : ℕ} (hij : i ≤ j) (S : R.TState j) : R.TState i :=
  ⟨restrict hij S.st, S.b⟩

theorem profile_restrictT {i j : ℕ} (hij : i ≤ j) {S : R.TState j} (ha : R.Admissible S.st)
    (hs : Synchronized S.st) : (restrictT hij S).profile = S.profile := by
  funext f
  cases f with
  | field f => exact congrFun (sourceProfile_restrict_of_sync hij ha hs) f
  | cutoff => rfl

/-- The low frontier of a restricted section is the frontier of the section: the owner's lower
domain is present at both cutoffs. -/
theorem eC_restrict {i j : ℕ} (hij : i ≤ j) (hKi : K ≤ i) (st : R.State j) :
    L.eC hKi (restrict hij st).v = L.eC (hKi.trans hij) st.v := rfl

/-- **Downward admission of the two-threshold state**: LOW and HIGH obligations active at the
lower cutoff were active at the higher one, with the same readings. -/
theorem tadmissible_restrictT {i j : ℕ} (hij : i ≤ j) {S : R.TState j} (hS : L.TAdmissible S)
    (hs : Synchronized S.st) : L.TAdmissible (restrictT hij S) := by
  have hM : (restrict hij S.st).nonTopMax = S.st.nonTopMax := by
    unfold State.nonTopMax
    rw [sourceProfile_restrict_of_sync hij hS.adm hs]
  have hH : (restrict hij S.st).capField = S.st.capField := by
    unfold State.capField
    rw [sourceProfile_restrict_of_sync hij hS.adm hs]
  refine ⟨hS.adm.restrict hij, hS.b_vis, fun hKi => hS.b_visK (hKi.trans hij), ?_, ?_⟩
  · intro hKi hg hm hHlt t ht
    have hm' : S.st.nonTopMax < S.b := by
      change (restrict hij S.st).nonTopMax < S.b at hm
      rwa [hM] at hm
    have hH' : S.b < S.st.capField := by
      change S.b < (restrict hij S.st).capField at hHlt
      rwa [hH] at hHlt
    exact hS.low (hKi.trans hij) hg hm' hH' t ht
  · intro hNi hg
    exact hS.high (hNi.trans hij) hg

/-- **Downward admission** (`Adm_j a → Adm_i a`, `i ≤ j`).  One-way: upward admission is not
asserted. -/
theorem LowRef.SourceAdmitted.restrict {i j : ℕ} (hij : i ≤ j) {a : TField P C → ExtOrd}
    (ha : L.SourceAdmitted j a) : L.SourceAdmitted i a := by
  obtain ⟨S, hS, hs, hprof⟩ := ha
  exact ⟨restrictT hij S, tadmissible_restrictT L hij hS hs,
    synchronized_restrict hij hS.adm hs, (profile_restrictT hij hS.adm hs).trans hprof⟩

/-! ## Closure under maps, permissible caps and normalization -/

/-- Closure under a bottom-reflecting normalized witness through the present grades and grade
one. -/
theorem LowRef.SourceAdmitted.map {j M : ℕ} {a : TField P C → ExtOrd} (ha : L.SourceAdmitted j a)
    {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop M) σ) (hgrades : (effC J j).2 ≤ M) (h1 : 1 ≤ M)
    (hbot : ∀ x, σ x = ⊥ → x = ⊥) : L.SourceAdmitted j (fun f => σ (a f)) := by
  obtain ⟨S, hS, hs, hprof⟩ := ha
  refine ⟨mapT σ S, hS.map hσ L hgrades h1 hbot, hs.map hσ h1, ?_⟩
  funext f
  rw [profile_mapT, hprof]

/-- **Permissible positive caps** preserve admission (`Adm_j a → Adm_j (a ∧ β)` for a positive
`j`-visible `β`); the cap `⊥` is the zero state (`SourceAdmitted.zero`). -/
theorem LowRef.SourceAdmitted.positive_cap {j : ℕ} (hj : 1 ≤ j) {a : TField P C → ExtOrd}
    (ha : L.SourceAdmitted j a) {β : ExtOrd} (hβ : SelfVis j β) (hβbot : β ≠ ⊥) :
    L.SourceAdmitted j (fun f => min (a f) β) :=
  ha.map L (capWitness hβ hβbot) (min_le_left _ _) hj (capWitness_reflects_bottom hβbot)

/-- **Canonical normalization** preserves admission (`Adm_j a → Adm_j (Norm_j a)`). -/
theorem LowRef.SourceAdmitted.normalize {j : ℕ} (hj : 1 ≤ j) {a : TField P C → ExtOrd}
    (ha : L.SourceAdmitted j a) : L.SourceAdmitted j (PairedSlotEncoding.normalize j a) := by
  obtain ⟨S, hS, hs, hprof⟩ := ha
  refine ⟨normalizeT S, L.normalizeT_tadmissible hj hS, normalizeT_synchronized hj hs, ?_⟩
  funext f
  rw [profile_normalizeT, hprof]

/-- **The predecessor call**: an admitted `j`-profile normalizes to an admitted `i`-profile at
every lower positive cutoff (`Norm_i a ∈ Q_i`, new19 §1.5) — by downward admission, not by any
re-admission of old profiles at higher grades. -/
theorem LowRef.SourceAdmitted.restrict_normalize {i j : ℕ} (hi : 1 ≤ i) (hij : i ≤ j)
    {a : TField P C → ExtOrd} (ha : L.SourceAdmitted j a) :
    L.SourceAdmitted i (PairedSlotEncoding.normalize i a) :=
  (ha.restrict L hij).normalize L hi

/-! ## The zero state is admitted at every cutoff -/

/-- The all-bottom section of any lower set is lawful: the zero witness at every owner and the
target cell itself for availability. -/
theorem respectsBelow_bot {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    (sem : Semantics D) (BJ : Finset ι × ℕ) :
    RespectsSemanticsBelow sem BJ (fun _ => (⊥ : ExtOrd)) :=
  RespectsSemanticsBelow.bot sem BJ

/-- The all-bottom receiving state. -/
def zeroState (R : Ref I nP N J P C) (j : ℕ) : R.State j where
  u _ := ⊥
  v _ := ⊥
  gate := ⊥
  shadowP _ := ⊥
  shadowC _ := ⊥

theorem zeroState_admissible (j : ℕ) : R.Admissible (zeroState R j) where
  u_respects := respectsBelow_bot _ _
  v_respects := respectsBelow_bot _ _
  face _ _ := rfl
  gate_vis := extVisibilityReplace_bot _ _
  shadowP_vis _ := extVisibilityReplace_bot _ _
  shadowC_vis _ := extVisibilityReplace_bot _ _
  shadowP_iff _ := Iff.rfl
  shadowC_iff _ := Iff.rfl
  support hg := absurd rfl hg
  relation _ hg := absurd rfl hg

theorem zeroState_sourceProfile (j : ℕ) (f : Field P C) :
    (zeroState R j).sourceProfile f = ⊥ := by
  by_cases hf : f.grade ≤ j
  · rw [State.sourceProfile_of_present _ hf]
    cases f <;> rfl
  · rw [State.sourceProfile_of_future _ hf]
    cases f <;> rfl

theorem zeroState_synchronized (j : ℕ) : Synchronized (zeroState R j) := by
  intro f
  rw [zeroState_sourceProfile, extVisibilityReplace_bot]
  cases f <;> rfl

/-- **Zero is admitted at every cutoff.**  (A scalar statement: the selected physical master of
the zero profile may still have positive spare rungs.) -/
theorem LowRef.SourceAdmitted.zero (j : ℕ) : L.SourceAdmitted j (fun _ => ⊥) := by
  refine ⟨⟨zeroState R j, ⊥⟩, ⟨zeroState_admissible j, extVisibilityReplace_bot _ _,
    fun _ => extVisibilityReplace_bot _ _, fun _ hg => absurd rfl hg, fun _ hg => absurd rfl hg⟩,
    zeroState_synchronized j, ?_⟩
  funext f
  cases f with
  | field f => exact zeroState_sourceProfile j f
  | cutoff => rfl

end
end VaughtConjecture.Knight.CappedDonor.Ref

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.CappedDonorCatalogue
section _Consolidated_005

/-! # The ordinary final catalogue at the threshold cutoff

The final weighted layer of the upper-only receiver (newapproach16 new31 §4) indexes its
controllers by **ordinary** admitted sources at cutoff `N`: complete `Field` vectors that are
source profiles of synchronized `R.Admissible` states with an `N`-visible gate.  This is not the
two-threshold (`LowRef`) catalogue: no stored cutoff and no LOW clause appear, and gate-off states
are included.  This file defines that family and banks its closure properties from the existing
normalization and fibre results, with complete-field receipts:

* `Admitted`: the predicate; `one_le_N`.
* `Admitted.normalize`, `Admitted.cap` (positive `N`-visible caps), `Admitted.zero`.
* `Admitted.private_repair`: the ordinary private fibre at a positive `N`-visible cap keeps the
  gate literally (hence `N`-visible), installs the prescription exactly, and retains every
  complete-field `γ`-cap — present fields numerically, future fields persistently.
* `Admitted.exists_terminal`: **terminal insertion** — cap the literal tops into a fresh proper
  terminal block above every proper value and above a prescribed cut, so the capped source is
  admitted, proper, prefix-preserving below the cut and literal on every proper field; its
  canonical normalization is an admitted
  member of the finite canonical inventory, and one witness through `N` (the right-filled decoder
  followed by whole-block collapse) reads every original field back exactly, literal tops
  included.
* `Catalogue`, `catalogue_finite`: the canonical admitted family is finite.

Nothing here asserts admission of an arbitrary physical section or any upward admission.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.CappedDonor.Ref

open Transform Value ExtOrd
noncomputable section

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C}

variable (R) in
/-- **Ordinary admission at the threshold cutoff**: the complete source vectors of synchronized
admissible states at cutoff `N` whose gate is `N`-visible. -/
def Admitted (a : Field P C → ExtOrd) : Prop :=
  ∃ st : R.State N, R.Admissible st ∧ Synchronized st ∧ SelfVis N st.gate ∧ st.sourceProfile = a

theorem one_le_N (R : Ref I nP N J P C) : 1 ≤ N := by
  have := R.arity_lt
  omega

/-! ## Closure -/

/-- Canonical normalization preserves admission. -/
theorem Admitted.normalize {a : Field P C → ExtOrd} (h : R.Admitted a) :
    R.Admitted (PairedSlotEncoding.normalize N a) := by
  obtain ⟨st, hst, hs, hg, rfl⟩ := h
  exact ⟨normalizeState st, normalizeState_admissible R.one_le_N hst,
    normalizeState_synchronized R.one_le_N hs, selfVis_map st.encoder_witness le_rfl hg,
    funext fun f => sourceProfile_normalizeState st f⟩

/-- Positive `N`-visible caps preserve admission. -/
theorem Admitted.cap {a : Field P C → ExtOrd} (h : R.Admitted a) {β : ExtOrd}
    (hβ : SelfVis N β) (hβbot : β ≠ ⊥) : R.Admitted (fun f => min (a f) β) := by
  obtain ⟨st, hst, hs, hg, rfl⟩ := h
  exact ⟨mapState (fun x => min x β) st,
    hst.map (capWitness hβ hβbot) (min_le_left _ _) R.one_le_N (capWitness_reflects_bottom hβbot),
    hs.map (capWitness hβ hβbot) R.one_le_N, selfVis_map (capWitness hβ hβbot) le_rfl hg,
    funext fun f => sourceProfile_map _ st f⟩

variable (R) in
/-- The zero vector is admitted (the all-bottom state, gate off). -/
theorem Admitted.zero : R.Admitted (fun _ => ⊥) :=
  ⟨zeroState R N, zeroState_admissible N, zeroState_synchronized N,
    extVisibilityReplace_bot _ _, funext (zeroState_sourceProfile N)⟩

/-- **Private-repair closure with complete-field receipts.**  A lawful private prescription
agreeing with an admitted source below a positive `N`-visible cap is installed exactly in an
admitted source that keeps every complete-field `γ`-cap: present fields numerically, future
fields persistently, the gate literally. -/
theorem Admitted.private_repair {a : Field P C → ExtOrd} (h : R.Admitted a)
    {v₁ : C.scheme.below (effC J N) → ExtOrd} (hv₁ : RespectsSemanticsBelow C.rows (effC J N) v₁)
    {γ : ExtOrd} (hγ : SelfVis N γ) (hγbot : γ ≠ ⊥)
    (hagree : ∀ d, min (v₁ d) γ = min (a (.priv d.1)) γ) :
    ∃ b : Field P C → ExtOrd, R.Admitted b ∧
      (∀ d : C.scheme.below (effC J N), b (.priv d.1) = v₁ d) ∧
      ∀ f, min (b f) γ = min (a f) γ := by
  obtain ⟨st, hst, hs, hg, rfl⟩ := h
  have hγ' : SelfVis (effC J N).2 γ := selfVis_mono hγ (min_le_left _ _)
  have hagree' : ∀ d, min (v₁ d) γ = min (st.v d) γ := fun d => by
    rw [hagree d, st.sourceProfile_of_present (f := .priv d.1) ((present_priv_iff N d.1).mp d.2)]
    rfl
  obtain ⟨st₁, hst₁, hv, hu, hrec, hlit⟩ := R.exists_private_lift hst hv₁ hγ' hagree'
  obtain ⟨hgate, -, -⟩ := hlit hγbot
  have hrec' := resync_capReceipts (R := R) hs hγ' hu (fun d => by rw [hv]; exact hagree' d) hrec
  refine ⟨(resync st₁).sourceProfile,
    ⟨resync st₁, hst₁.resync, resync_synchronized hst₁, ?_, rfl⟩, ?_, ?_⟩
  · change SelfVis N st₁.gate
    rw [hgate]
    exact hg
  · intro d
    rw [State.sourceProfile_of_present _ ((present_priv_iff N d.1).mp d.2)]
    change st₁.v ⟨d.1, _⟩ = v₁ d
    rw [hv]
    exact congrArg v₁ (Subtype.ext rfl)
  · intro f
    by_cases hf : f.grade ≤ N
    · rw [State.sourceProfile_of_present _ hf, State.sourceProfile_of_present _ hf]
      cases f with
      | req d => exact hu _
      | priv d =>
          change min (st₁.v _) γ = min (st.v _) γ
          rw [hv]
          exact hagree' _
      | gate =>
          change min st₁.gate γ = min st.gate γ
          rw [hgate]
    · rw [State.sourceProfile_of_future _ hf, State.sourceProfile_of_future _ hf]
      exact (capReceipts_iff γ st (resync st₁)).mp hrec' f

/-! ## Switching the gate off -/

/-- The state with its gate switched off. -/
def gateOff {j : ℕ} (st : R.State j) : R.State j := { st with gate := ⊥ }

/-- Switching the gate off preserves admissibility: the support guard and the relation have a
positive-gate antecedent, and nothing else reads the gate. -/
theorem Admissible.gateOff {j : ℕ} {st : R.State j} (hst : R.Admissible st) :
    R.Admissible (Ref.gateOff st) where
  u_respects := hst.u_respects
  v_respects := hst.v_respects
  face := hst.face
  gate_vis := extVisibilityReplace_bot _ _
  shadowP_vis := hst.shadowP_vis
  shadowC_vis := hst.shadowC_vis
  shadowP_iff := hst.shadowP_iff
  shadowC_iff := hst.shadowC_iff
  support hg := absurd rfl hg
  relation _ hg := absurd rfl hg

/-- Switching the gate off preserves synchronization. -/
theorem Synchronized.gateOff {j : ℕ} (hj : 1 ≤ j) {st : R.State j} (hs : Synchronized st) :
    Synchronized (Ref.gateOff st) := by
  intro f
  cases f with
  | gate =>
      change (⊥ : ExtOrd) = extVisibilityReplace ((Ref.gateOff st).sourceProfile .gate) 1 1
      rw [State.sourceProfile_of_present _ (by exact hj)]
      rfl
  | req d =>
      change st.shadowP d = _
      have h := hs (.req d)
      change st.shadowP d = _ at h
      rw [h]
      congr 1
  | priv d =>
      change st.shadowC d = _
      have h := hs (.priv d)
      change st.shadowC d = _ at h
      rw [h]
      congr 1

/-! ## Terminal insertion -/

/-- A fresh limit block floor above every proper value of the source vector and above a given
ordinal. -/
noncomputable def State.freshFloor {j : ℕ} (st : R.State j) (h : Ordinal.{0}) : Ordinal.{0} :=
  Ordinal.omega0 * ((insert h st.inventory).sup id + 1)

theorem State.freshFloor_limit {j : ℕ} (st : R.State j) (h : Ordinal.{0}) :
    limitPart (st.freshFloor h) = st.freshFloor h :=
  limitPart_omega0_mul _

theorem State.lt_freshFloor {j : ℕ} (st : R.State j) (h : Ordinal.{0}) {a : Ordinal.{0}}
    (ha : a ∈ insert h st.inventory) : a < st.freshFloor h := by
  unfold State.freshFloor
  set m : Ordinal.{0} := (insert h st.inventory).sup id with hm
  have h1 : a ≤ m := Finset.le_sup (f := id) ha
  have h2 : m + 1 ≤ Ordinal.omega0 * (m + 1) := Ordinal.le_mul_right _ Ordinal.omega0_pos
  have h3 : a < m + 1 := Order.lt_add_one_iff.mpr h1
  exact h3.trans_le h2

theorem State.profile_lt_freshFloor {j : ℕ} (st : R.State j) (h : Ordinal.{0}) (f : Field P C) :
    st.sourceProfile f < ofOrd (st.freshFloor h) ∨ st.sourceProfile f = ⊤ := by
  rcases ExtOrd.cases (st.sourceProfile f) with hb | ht | ⟨a, ha⟩
  · exact Or.inl (hb ▸ bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _))
  · exact Or.inr ht
  · refine Or.inl ?_
    rw [ha, ofOrd_lt_ofOrd]
    exact st.lt_freshFloor h (Finset.mem_insert_of_mem
      (PairedSlotEncoding.mem_values.mpr ⟨f, ha⟩))

theorem State.h_lt_freshFloor {j : ℕ} (st : R.State j) (h : Ordinal.{0}) :
    h < st.freshFloor h :=
  st.lt_freshFloor h (Finset.mem_insert_self _ _)

/-- **Terminal insertion, with a supported decoder.**  Capping an admitted source at `β = λ + N`
for the fresh limit floor `λ` above every proper value and above a prescribed cut `h` gives an
admitted **proper** source `b₀` with the same prefix below `h` and literal on every proper field;
its canonical normalization `b` is an admitted member of the finite canonical inventory, and one
normalized witness through `N` (the right-filled decoder over the grid `{β}`, then whole-block
collapse) reads every original field back exactly, literal tops included, and sends **every**
value — represented or not, unused grid points and the terminal region included — to a value
supported by the original field vector `a`, with bottom and top allowed. -/
theorem Admitted.exists_terminal' {a : Field P C → ExtOrd} (h : R.Admitted a)
    (hh : Ordinal.{0}) :
    ∃ b₀ : Field P C → ExtOrd, R.Admitted b₀ ∧ (∀ f, b₀ f ≠ ⊤) ∧
      (∀ f, min (b₀ f) (ofOrd hh) = min (a f) (ofOrd hh)) ∧ (∀ f, a f ≠ ⊤ → b₀ f = a f) ∧
      R.Admitted (PairedSlotEncoding.normalize N b₀) ∧
      PairedSlotEncoding.normalize N b₀ ∈ CanonicalPairedProfiles.inventory (Field P C) N ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop N) δ ∧
        (∀ f, δ (PairedSlotEncoding.normalize N b₀ f) = a f) ∧
        ∀ x, OrbitPrefixSupport.Supported N ({⊤} : Set ExtOrd) a (δ x) := by
  obtain ⟨st, hst, hs, hg, rfl⟩ := h
  set l := st.freshFloor hh with hl
  have hlim : limitPart l = l := st.freshFloor_limit hh
  set β : ExtOrd := ofOrd (l + N) with hβdef
  have hβfp : finitePart (l + N) = N := by
    have := finitePart_limitPart_add_nat l N
    rwa [hlim] at this
  have hβvis : SelfVis N β := by
    rw [hβdef, selfVis_ofOrd_iff, hβfp]
  have hβbot : β ≠ ⊥ := ofOrd_ne_bot _
  have hlβ : ofOrd l ≤ β := ofOrd_le_ofOrd.mpr le_self_add
  have hcap : R.Admitted (fun f => min (st.sourceProfile f) β) :=
    Admitted.cap ⟨st, hst, hs, hg, rfl⟩ hβvis hβbot
  have hproper : ∀ f, min (st.sourceProfile f) β ≠ ⊤ := fun f ht =>
    ofOrd_ne_top _ ((min_eq_top.mp ht).2)
  refine ⟨fun f => min (st.sourceProfile f) β, hcap, hproper, ?_, ?_, hcap.normalize,
    CanonicalPairedProfiles.normalize_mem_inventory _ _ hproper, ?_⟩
  · intro f
    rw [min_assoc, min_eq_right ((ofOrd_le_ofOrd.mpr (st.h_lt_freshFloor hh).le).trans hlβ)]
  · intro f hf
    rcases st.profile_lt_freshFloor hh f with hlt | ht
    · exact min_eq_left (hlt.le.trans hlβ)
    · exact absurd ht hf
  · have hG : ∀ z ∈ ({β} : Finset ExtOrd), SelfVis N z := fun z hz => by
      rw [Finset.mem_singleton.mp hz]; exact hβvis
    have hC : β ∈ ({β} : Finset ExtOrd) := Finset.mem_singleton_self β
    refine ⟨collapseBlock l ∘ PairedSlotDecoder.decode N
      (PairedSlotEncoding.values (fun f => min (st.sourceProfile f) β)) {β} β,
      Witness.comp_of_bottom_reflecting (PairedSlotDecoder.decode_witness hG hβvis)
        (collapseBlock_witness N hlim) le_rfl (collapseBlock_reflects_bottom l), ?_, ?_⟩
    · intro f
      rw [Function.comp_apply, PairedSlotDecoder.decode_normalize hG hβvis hproper f]
      exact collapseBlock_min hlβ (st.profile_lt_freshFloor hh f)
    · intro x
      rw [Function.comp_apply]
      rcases PairedSlotDecoder.decode_supported (j := N) (K := N)
        (p := fun f => min (st.sourceProfile f) β) le_rfl hC x with hz | hβ' | ⟨f, i, hi, he⟩
      · rw [hz]
        exact Or.inl (collapseBlock_witness N hlim).bot
      · rw [Finset.mem_singleton.mp (Finset.mem_coe.mp hβ'), collapseBlock_of_le hlβ]
        exact Or.inr (Or.inl (Set.mem_singleton _))
      · rw [he]
        change OrbitPrefixSupport.Supported N ({⊤} : Set ExtOrd) st.sourceProfile
          (collapseBlock l (extVisibilityReplace (min (st.sourceProfile f) β) N i))
        rcases st.profile_lt_freshFloor hh f with hlt | ht
        · rw [min_eq_left (hlt.le.trans hlβ),
            collapseBlock_of_lt (evr_lt_of_lt_limit hlim hlt N i)]
          exact Or.inr (Or.inr ⟨f, i, hi, rfl⟩)
        · rw [ht, min_top_left, evr_eq_self_of_selfVis hβvis i, collapseBlock_of_le hlβ]
          exact Or.inr (Or.inl (Set.mem_singleton _))

/-- **Terminal insertion** (the decoder's support conjunct dropped). -/
theorem Admitted.exists_terminal {a : Field P C → ExtOrd} (h : R.Admitted a) (hh : Ordinal.{0}) :
    ∃ b₀ : Field P C → ExtOrd, R.Admitted b₀ ∧ (∀ f, b₀ f ≠ ⊤) ∧
      (∀ f, min (b₀ f) (ofOrd hh) = min (a f) (ofOrd hh)) ∧ (∀ f, a f ≠ ⊤ → b₀ f = a f) ∧
      R.Admitted (PairedSlotEncoding.normalize N b₀) ∧
      PairedSlotEncoding.normalize N b₀ ∈ CanonicalPairedProfiles.inventory (Field P C) N ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop N) δ ∧
        ∀ f, δ (PairedSlotEncoding.normalize N b₀ f) = a f := by
  obtain ⟨b₀, h1, h2, h3, h4, h5, h6, δ, hδ, hread, -⟩ := h.exists_terminal' hh
  exact ⟨b₀, h1, h2, h3, h4, h5, h6, δ, hδ, hread⟩

/-! ## The finite canonical catalogue -/

variable (R) in
/-- The canonical admitted catalogue: proper canonical fixed points that are admitted. -/
def Catalogue : Set (Field P C → ExtOrd) :=
  {a | a ∈ CanonicalPairedProfiles.inventory (Field P C) N ∧ R.Admitted a}

variable (R) in
theorem catalogue_finite : (R.Catalogue).Finite :=
  (CanonicalPairedProfiles.inventory_finite (Field P C) N).subset fun _ h => h.1

/-- The normalization of a proper admitted source is in the catalogue. -/
theorem Admitted.normalize_mem_catalogue {a : Field P C → ExtOrd} (h : R.Admitted a)
    (hproper : ∀ f, a f ≠ ⊤) : PairedSlotEncoding.normalize N a ∈ R.Catalogue :=
  ⟨CanonicalPairedProfiles.normalize_mem_inventory _ _ hproper, h.normalize⟩

end
end VaughtConjecture.Knight.CappedDonor.Ref

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.CappedDonorReadback
section _Consolidated_006

/-! # The HIGH/LOW readback consumer from explicit chart receipts (newapproach2 §7 of new4)

The **semantic half** of the probe readback of the reviewer's new4 §7: what an admissible
two-threshold state reads back once the physical charts have supplied their receipts.  Nothing
here constructs a state or a physical probe; the receipts are explicit hypotheses.

* **The high chart** (`LowRef.high_readback`, new4 §7.1): at a cutoff where the cap is present,
  with a positive gate and the **actual cap and reference values** (the receipts of a bounded
  grade-`N` chart), HIGH pins the stored cutoff to the actual cut (`cut_actual_lt_cap`: the actual
  cut lies strictly below the actual cap by the endpoint margin, so `b ∧ H = B` cancels), the
  receiving relation reads every donor non-top request field back literally (`nonTop_readback`),
  hence the non-top maximum is strictly below the stored cutoff as soon as the actual cut is
  positive (the block-zero comparison reference of audit18 §5 supplies that), and the stored
  cutoff is strictly below the cap field.  That is exactly LOW's antecedent, obtained from
  numerical receipts — not from the donor's non-top tags.
* **The low chart makes LOW exact** (`LowRef.readback`, new4 §7.2): with, in addition, the low
  frontier **top** (`LowRef.eC_top`: the owner and the low source read top, the receipt of a
  grade-`K` controller with value top), LOW forces every donor-top request field to be top.
  Together, the current request section **is** the donor labelling (`readback_eq`).

**The probe contract** (`LowRef.readback_of_actualFace`): every receipt except the rendered
state's admissibility and the gate is the value of the **actual private labelling at an actual
occurrence**, so a probe section that retains the actual private face literally supplies them
all at once.  Receipt by receipt:

* `hcap` (the cap value): supplied by the full-scope grade-`N` controller `F.cell` of the
  reference context (`Ref.cap`, `cap_cell`); its chart is the cap's own row `E_cap` on `Low`
  through the exact bounded witness `Ref.exists_witness` — the grade-`N` chart, clipped at `H`.
* `href i` (the reference values): supplied by the block representatives `C.repBase i`
  (`Ref.ref`, `vact_ref`), block `0` included; read through the same grade-`N` chart
  (`read_ref_rep`).
* `hcut` (the positive actual cut): supplied by the block-zero comparison representative
  (audit18 §5, `exists_ref_zero`); no chart, an order fact (`cut_actual`).
* `hc`, `hr` (the owner and the low source top): supplied by the surviving full-scope grade-`K`
  owner `c` and the lost top `r` of the protected-flexibility alternative — both **actual tops**
  (`LowRef.exists_of_protectedFlex_top`); their chart is the owner's own row `E_c` through the
  exact bounded witness `LowRef.exists_witness` — the grade-`K` chart, uncapped since
  `vact c = ⊤`.
* `hg` (the positive gate): a grade-one node of the probe kept non-bottom by bottom-pattern
  realization (new4 §8); no chart.
* `hS` (`TAdmissible` at `j ≥ N`): the rendered two-threshold state of the probe section; built
  from the guarded source rows of the probe (new4 §§3–6), HIGH through the cap's row and LOW
  through `c`'s row.
The last two items are the physical obligations proper: rendering an arbitrary lawful probe
section as an admissible two-threshold state (with its charts the witnesses of the two installed
rows above), and bottom-pattern realization keeping the gate node positive.  Nothing here asserts
either; `readback_of_actualFace` states exactly what they must deliver.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd AmalgamationPlan

namespace CappedDonor

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C}

/-- The actual cut lies strictly below the actual cap (the endpoint margin). -/
theorem cut_actual_lt_cap : R.cut R.vactL < R.vact R.cap := by
  rw [R.cut_actual]
  exact (Finset.sup_lt_iff R.cap_pos).mpr fun i _ => R.margin i

variable {K : ℕ} (L : R.LowRef K)

/-- The low frontier is top when the owner and the low source read top. -/
theorem LowRef.eC_top {j : ℕ} (hj : K ≤ j) {v : C.scheme.below (effC J j) → ExtOrd}
    (hc : v (L.cC hj) = ⊤) (hr : v (L.rC hj) = ⊤) : L.eC hj v = ⊤ := by
  unfold LowRef.eC LowRef.e
  rw [L.lowD_cL, L.lowD_r, hc, hr, extVisibilityReplace_top, min_self]

/-- **The high chart** (new4 §7.1): with the cap present, a positive gate and the actual cap and
reference values, the stored cutoff is the actual cut, every donor non-top request field reads
the donor label literally, the non-top maximum lies strictly below the stored cutoff whenever the
actual cut is positive, and the stored cutoff lies strictly below the cap field. -/
theorem LowRef.high_readback {j : ℕ} (hj : N ≤ j) {S : R.TState j} (hS : L.TAdmissible S)
    (hg : S.st.gate ≠ ⊥) (hcap : S.st.v (R.capC hj) = R.vact R.cap)
    (href : ∀ i, S.st.v (CellScheme.below.mono (R.capLe hj) (R.lowRef i)) = R.vact (R.ref i)) :
    S.b = R.cut R.vactL ∧
      (∀ d : P.scheme.below (effP nP j), R.p d.1 ≠ ⊤ → S.st.u d = R.p d.1) ∧
      (⊥ < R.cut R.vactL → S.st.nonTopMax < S.b) ∧ S.b < S.st.capField := by
  have hcut : R.cut (R.lowC hj S.st.v) = R.cut R.vactL := cut_congr hcap href
  have hhigh := hS.high hj hg
  rw [hcut, hcap] at hhigh
  have hlt := cut_actual_lt_cap (R := R)
  have hb : S.b = R.cut R.vactL := by
    have h1 : min (R.cut R.vactL) (R.vact R.cap) = min S.b (R.vact R.cap) := by
      rw [min_eq_left hlt.le, hhigh]
    exact eq_of_capAgree_of_lt h1 hlt
  obtain ⟨hnon, -⟩ := R.nonTop_readback hj hS.adm hg hcap href
  refine ⟨hb, hnon, fun hpos => ?_, ?_⟩
  · rw [hb, S.st.nonTopMax_lt_iff hpos]
    intro d hd
    have h2 : S.st.u (reqCell d ((R.gradeP_lt_N d).le.trans hj)) = R.p d :=
      hnon (reqCell d ((R.gradeP_lt_N d).le.trans hj)) hd
    rw [S.st.sourceProfile_req_of_present d ((R.gradeP_lt_N d).le.trans hj), h2]
    by_cases hbot : R.p d = ⊥
    · rw [hbot]; exact hpos
    · exact R.p_lt_cut_actual ⟨hbot, hd⟩
  · rw [S.st.capField_of_present hj, hcap, hb]
    exact hlt

/-- **The low chart makes LOW exact** (new4 §7.2): with the receipts of the high chart, a
positive actual cut and the low frontier top, every request field reads the donor label
literally — the donor tops as top. -/
theorem LowRef.readback {j : ℕ} (hj : N ≤ j) (hcut : ⊥ < R.cut R.vactL) {S : R.TState j}
    (hS : L.TAdmissible S) (hg : S.st.gate ≠ ⊥) (hcap : S.st.v (R.capC hj) = R.vact R.cap)
    (href : ∀ i, S.st.v (CellScheme.below.mono (R.capLe hj) (R.lowRef i)) = R.vact (R.ref i))
    (he : L.eC (L.K_lt_N.le.trans hj) S.st.v = ⊤) :
    S.b = R.cut R.vactL ∧ ∀ d : P.scheme.below (effP nP j), S.st.u d = R.p d.1 := by
  obtain ⟨hb, hnon, hm, hH⟩ := L.high_readback hj hS hg hcap href
  refine ⟨hb, fun d => ?_⟩
  by_cases hd : R.p d.1 = ⊤
  · have hlow := hS.low (L.K_lt_N.le.trans hj) hg (hm hcut) hH d.1 hd
    rw [he, max_eq_right le_top] at hlow
    rw [hd]
    exact top_le_iff.mp hlow
  · exact hnon d hd

/-- The readback in section form, with the low receipt as the owner and the low source reading
top. -/
theorem LowRef.readback_eq {j : ℕ} (hj : N ≤ j) (hcut : ⊥ < R.cut R.vactL) {S : R.TState j}
    (hS : L.TAdmissible S) (hg : S.st.gate ≠ ⊥) (hcap : S.st.v (R.capC hj) = R.vact R.cap)
    (href : ∀ i, S.st.v (CellScheme.below.mono (R.capLe hj) (R.lowRef i)) = R.vact (R.ref i))
    (hc : S.st.v (L.cC (L.K_lt_N.le.trans hj)) = ⊤)
    (hr : S.st.v (L.rC (L.K_lt_N.le.trans hj)) = ⊤) :
    S.b = R.cut R.vactL ∧ S.st.u = fun d => R.p d.1 := by
  obtain ⟨hb, hu⟩ := L.readback hj hcut hS hg hcap href (L.eC_top _ hc hr)
  exact ⟨hb, funext hu⟩

/-- **The probe contract**: a rendered admissible two-threshold state at a cutoff with the cap
present, whose private section is the **actual private labelling** (the probe retains the actual
private face literally), with a positive gate, a positive actual cut, and a low reference whose
owner and low source are actual tops, reads the donor labelling back literally.  Every chart
receipt of `readback_eq` is discharged by the retained actual face. -/
theorem LowRef.readback_of_actualFace {j : ℕ} (hj : N ≤ j) (hcut : ⊥ < R.cut R.vactL)
    {S : R.TState j} (hS : L.TAdmissible S) (hg : S.st.gate ≠ ⊥)
    (hv : ∀ d, S.st.v d = R.vact d.1) (hc : R.vact L.c = ⊤) (hr : R.vact L.r.1 = ⊤) :
    S.b = R.cut R.vactL ∧ S.st.u = fun d => R.p d.1 :=
  L.readback_eq hj hcut hS hg (hv _) (fun _ => hv _) ((hv _).trans hc) ((hv _).trans hr)

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.CappedDonorCappedReadback
section _Consolidated_007

/-! # One-chart capped readback

The readback calculation of the upper-only route (newapproach16 new29 §3, new31 §5): from the
**ordinary** numerical relation of an admissible source at a cutoff `j ≥ N`, one normalized
witness `σ` through `N` that reads the source's donor section as a section `u` capped at a height
`m ≥ H`, the actual cap and reference labels literally, and a positive gate, conclude the
**capped** donor equality

  `u d ∧ β = p d ∧ β`,  `β = R.cut R.vactL`.

No LOW clause, no low reference, no extracted two-threshold state, no synchronization and no
bottom reflection of `σ` are used, and the source's anchor is arbitrary.  For a donor top this
gives `u d ≥ β`, not literal top — exactly the distinction that lets LOW be omitted; literal
donor tops remain `LowRef.readback_of_actualFace`'s business.

* `gate_of_trigger`: one actual row inequality `x ≤ st.gate` with `σ x ≠ ⊥` activates the source.
* `capC_ne_bot_of_read`: the source cap is positive because its image is the actual cap.
* `capped_readback`: the calculation, through `cut_map`/`sel_map`, `cut_congr`/`sel_congr` and
  `sel_actual`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.CappedDonor.Ref

open Transform Value ExtOrd
noncomputable section

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C}

/-- One positive trigger activates the source: a row entry below the source gate with nonbottom
image forces the source gate nonbottom (monotonicity and `σ ⊥ = ⊥`). -/
theorem gate_of_trigger {j : ℕ} {st : R.State j} {σ : ExtOrd → ExtOrd} (hmono : Monotone σ)
    (hbot : σ ⊥ = ⊥) {x : ExtOrd} (hle : x ≤ st.gate) (hx : σ x ≠ ⊥) : st.gate ≠ ⊥ := by
  intro hz
  apply hx
  rw [hz] at hle
  exact le_bot_iff.mp ((hmono hle).trans_eq hbot)

/-- The source cap is positive once its image is the actual cap. -/
theorem capC_ne_bot_of_read {j : ℕ} (hj : N ≤ j) {st : R.State j} {σ : ExtOrd → ExtOrd}
    (hbot : σ ⊥ = ⊥) (hcap : σ (st.v (R.capC hj)) = R.vact R.cap) : st.v (R.capC hj) ≠ ⊥ := by
  intro hz
  rw [hz, hbot] at hcap
  exact (ne_bot_of_gt R.cap_pos) hcap.symm

/-- **One-chart capped readback.**  For an admissible source `st` at cutoff `j ≥ N` with positive
gate, a witness `σ` through `N` reading its donor section as `u` capped at `m ≥ vact cap`, and
the actual cap and reference labels literally:
`min (u d) (cut vactL) = min (p d) (cut vactL)` at every present donor cell. -/
theorem capped_readback {j : ℕ} (hj : N ≤ j) {st : R.State j} (hst : R.Admissible st)
    {Kσ : ℕ} (hK : N ≤ Kσ) {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop Kσ) σ)
    {m : ExtOrd} (hm : R.vact R.cap ≤ m) {u : P.scheme.below (effP nP j) → ExtOrd}
    (hu : ∀ d, σ (st.u d) = min (u d) m)
    (hcap : σ (st.v (R.capC hj)) = R.vact R.cap)
    (href : ∀ i, σ (st.v (CellScheme.below.mono (R.capLe hj) (R.lowRef i))) = R.vact (R.ref i))
    (hg : st.gate ≠ ⊥) (d : P.scheme.below (effP nP j)) :
    min (u d) (R.cut R.vactL) = min (R.p d.1) (R.cut R.vactL) := by
  have hvcap : st.v (R.capC hj) ≠ ⊥ := capC_ne_bot_of_read hj hσ.bot hcap
  have hrel := hst.relation hj hg hvcap d
  -- the cut and the selector of the source's image are the actual ones: they depend only on the
  -- cap and the references, which are read literally
  have hcut : σ (R.cut (R.lowC hj st.v)) = R.cut R.vactL := by
    rw [← cut_map hσ hK]
    exact cut_congr hcap href
  have hsel : σ (R.sel (R.lowC hj st.v) d.1) = min (R.p d.1) (R.cut R.vactL) := by
    rw [← sel_map hσ hK,
      sel_congr (v₁ := fun e => σ (R.lowC hj st.v e)) (v₂ := R.vactL) hcap href, sel_actual]
  have h := congrArg σ hrel
  rw [hσ.mono.map_min, hu, hcut, hsel] at h
  have hβm : R.cut R.vactL ≤ m := (cut_actual_lt_cap (R := R)).le.trans hm
  rwa [min_assoc, min_eq_right hβm] at h

end
end VaughtConjecture.Knight.CappedDonor.Ref

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.CappedDonorComparisonRequest
section _Consolidated_008

/-! # Reference acquisition above a requested cutoff

The ordinary `Ref` side of the upper-only receiver (newapproach16 new29 §4): reference data
acquired in the model with the actual cut above a requested comparison cutoff `δ = ofOrd ν`, and
with the geometric receipts of the construction exported.  No characteristic-arity, anchor,
flexibility, low-reference or LOW hypothesis is used.

`exists_ref_above_cut_min`: add the comparison-only request `(limitPart ν, finitePart ν)` to the
donor's requests.  The reference context is acquired with the threshold above the observed and
requested offsets (`exists_referenceContext_margin'`), so `finitePart ν < N` and the comparison
block's endpoint `limitPart ν + N` exceeds `ν`; the actual cut is the maximum of the endpoints
(`cut_actual`) with the block map the block itself (`μ = Subtype.val`, retained by
`ref_of_referenceContext'`), hence `δ < β`; the endpoint margin gives `β < H`
(`cut_actual_lt_cap`).  The context arity equals the threshold (`J = N`: the construction pads
to arity `N - 1` and takes one coface step carrying the cap), and the literal root/face
identifications are exported (`A`, `A'`, `KA = n`, the common face).  The threshold is acquired
above a requested floor `Nmin` as well as above the donor arity (`exists_referenceContext_margin'`
at `max (n + 1) Nmin`), so a small-cutoff restriction of a consumer never limits receiving;
`exists_ref_above_cut'` and `exists_ref_above_cut` are the corollaries without the floor.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe w

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan

namespace CappedDonor

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}

/-- **Reference acquisition above a requested cutoff and a requested threshold floor**: the
threshold exceeds both `Nmin` and the donor arity, with `J = N`, the block map, the faces, the
representatives and offsets, the **literal common-face identification** (`HEq Rf.face
(commonFace …)`), and `δ < β < H`. -/
theorem exists_ref_above_cut_min (hM : R.IsModel) (p : S α.1 n) (hp : R.eval t = some p)
    (q : S α.1 (n + 1)) (hq : IsCoface p q) (ν : Ordinal.{0}) (hν : ν < α.1) (Nmin : ℕ) :
    ∃ (C : ReferenceContext R t (⟨limitPart ν, finitePart ν⟩ :: donorRequests q))
      (F : C.FullController)
      (Rf : Ref ↥(blocksOf (⟨limitPart ν, finitePart ν⟩ :: donorRequests q)) n C.N C.m
        q.scheme C.p₀.scheme),
      Rf.p = q.label ∧ Rf.vact = C.p₀.label ∧ Rf.cap = F.cell ∧ Rf.KA = n ∧
      Rf.A' = Finset.univ.image C.proj ∧ Rf.A = Finset.univ.image Fin.castSuccEmb ∧
      Rf.μ = Subtype.val ∧ Rf.C₀ = Finset.univ ∧ Rf.ref = (fun i => C.repBase i.1) ∧
      Rf.off = (fun i => C.repOff i.1) ∧
      (∃ (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
        (hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme)
        (hvC : Finset.univ.image C.proj ∈ C.p₀.scheme.scheme.plan)
        (hC : C.p₀.scheme.restrictFace C.proj hvC = p.scheme),
        HEq Rf.face (commonFace Fin.castSuccEmb hvP hP C.proj hvC hC n)) ∧
      C.m = C.N ∧ Nmin < C.N ∧ n + 1 < C.N ∧
      ofOrd ν < Rf.cut Rf.vactL ∧ Rf.cut Rf.vactL < Rf.vact Rf.cap := by
  set reqs : List BlockRequest := ⟨limitPart ν, finitePart ν⟩ :: donorRequests q with hreqs_def
  have hreqs : ∀ r ∈ reqs, Value.IsNonSuccessor r.block ∧ r.block < α.1 := by
    intro r hr
    rcases List.mem_cons.mp hr with rfl | hr
    · exact ⟨isNonSuccessor_limitPart ν, (limitPart_le ν).trans_lt hν⟩
    · exact donorRequests_ok q r hr
  obtain ⟨C, hmax, hcap_pos, hmargin, hm⟩ :=
    exists_referenceContext_margin' hM p hp reqs hreqs (max (n + 1) Nmin)
  have hNmin : n + 1 < C.N := (le_max_left _ _).trans_lt hmax
  obtain ⟨F, Rf, h1, h2, h3, h4, h5, h6, hμ, h7, h8, h9, hface⟩ :=
    ref_of_referenceContext' hM p hp q hq hreqs (fun r hr => List.mem_cons_of_mem _ hr) C hNmin
      hcap_pos hmargin
  refine ⟨C, F, Rf, h1, h2, h3, h4, h5, h6, hμ, h7, h8, h9, hface, hm,
    (le_max_right _ _).trans_lt hmax, hNmin, ?_, Ref.cut_actual_lt_cap (R := Rf)⟩
  have hmem : limitPart ν ∈ blocksOf reqs := mem_blocksOf.mpr ⟨_, List.mem_cons_self, rfl⟩
  have hoff : finitePart ν < C.N := C.offset_lt _ List.mem_cons_self
  rw [Rf.cut_actual]
  refine lt_of_lt_of_le ?_ (Finset.le_sup (f := fun i : ↥(blocksOf reqs) =>
    ofOrd (Rf.μ i + C.N)) (Finset.mem_univ ⟨limitPart ν, hmem⟩))
  rw [hμ]
  change ofOrd ν < ofOrd (limitPart ν + C.N)
  rw [ofOrd_lt_ofOrd]
  calc ν = limitPart ν + finitePart ν := (decomposition ν).symm
    _ < limitPart ν + C.N := (add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr hoff)

/-- **Reference acquisition above a requested cutoff**, with `J = N`, the block map, the faces,
the representatives and offsets, the **literal common-face identification** (`HEq Rf.face
(commonFace …)`), and `δ < β < H` (the threshold floor of `exists_ref_above_cut_min` dropped). -/
theorem exists_ref_above_cut' (hM : R.IsModel) (p : S α.1 n) (hp : R.eval t = some p)
    (q : S α.1 (n + 1)) (hq : IsCoface p q) (ν : Ordinal.{0}) (hν : ν < α.1) :
    ∃ (C : ReferenceContext R t (⟨limitPart ν, finitePart ν⟩ :: donorRequests q))
      (F : C.FullController)
      (Rf : Ref ↥(blocksOf (⟨limitPart ν, finitePart ν⟩ :: donorRequests q)) n C.N C.m
        q.scheme C.p₀.scheme),
      Rf.p = q.label ∧ Rf.vact = C.p₀.label ∧ Rf.cap = F.cell ∧ Rf.KA = n ∧
      Rf.A' = Finset.univ.image C.proj ∧ Rf.A = Finset.univ.image Fin.castSuccEmb ∧
      Rf.μ = Subtype.val ∧ Rf.C₀ = Finset.univ ∧ Rf.ref = (fun i => C.repBase i.1) ∧
      Rf.off = (fun i => C.repOff i.1) ∧
      (∃ (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
        (hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme)
        (hvC : Finset.univ.image C.proj ∈ C.p₀.scheme.scheme.plan)
        (hC : C.p₀.scheme.restrictFace C.proj hvC = p.scheme),
        HEq Rf.face (commonFace Fin.castSuccEmb hvP hP C.proj hvC hC n)) ∧
      C.m = C.N ∧ n + 1 < C.N ∧
      ofOrd ν < Rf.cut Rf.vactL ∧ Rf.cut Rf.vactL < Rf.vact Rf.cap := by
  obtain ⟨C, F, Rf, h1, h2, h3, h4, h5, h6, hμ, h7, h8, h9, hface, hm, -, hNmin, hlt, hH⟩ :=
    exists_ref_above_cut_min hM p hp q hq ν hν 0
  exact ⟨C, F, Rf, h1, h2, h3, h4, h5, h6, hμ, h7, h8, h9, hface, hm, hNmin, hlt, hH⟩

/-- **Reference acquisition above a requested cutoff** (the face receipts of
`exists_ref_above_cut'` dropped). -/
theorem exists_ref_above_cut (hM : R.IsModel) (p : S α.1 n) (hp : R.eval t = some p)
    (q : S α.1 (n + 1)) (hq : IsCoface p q) (ν : Ordinal.{0}) (hν : ν < α.1) :
    ∃ (C : ReferenceContext R t (⟨limitPart ν, finitePart ν⟩ :: donorRequests q))
      (F : C.FullController)
      (Rf : Ref ↥(blocksOf (⟨limitPart ν, finitePart ν⟩ :: donorRequests q)) n C.N C.m
        q.scheme C.p₀.scheme),
      Rf.p = q.label ∧ Rf.vact = C.p₀.label ∧ Rf.cap = F.cell ∧ Rf.KA = n ∧
      Rf.A' = Finset.univ.image C.proj ∧ Rf.A = Finset.univ.image Fin.castSuccEmb ∧
      Rf.μ = Subtype.val ∧ C.m = C.N ∧ n + 1 < C.N ∧
      ofOrd ν < Rf.cut Rf.vactL ∧ Rf.cut Rf.vactL < Rf.vact Rf.cap := by
  obtain ⟨C, F, Rf, h1, h2, h3, h4, h5, h6, hμ, -, -, -, -, hm, hNmin, hlt, hH⟩ :=
    exists_ref_above_cut' hM p hp q hq ν hν
  exact ⟨C, F, Rf, h1, h2, h3, h4, h5, h6, hμ, hm, hNmin, hlt, hH⟩

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.CappedDonorRepairPackage
section _Consolidated_009

/-! # The scalar repair package of the ordinary final catalogue

The two scalar producers consumed by the physical final-grade layer's decoding
(`FinalGateDecoding.decode_source_prefix` on the integration branch, and its selected-display
decoder), composed from the existing private fibre, normalization, terminal insertion and the
supported inverse — none of whose machinery is re-proved here.

* **`positive_cap_repair`**: from a canonical admitted source `a` (a member of the fixed
  `Catalogue`) and a lawful **proper** private prescription agreeing with `a`'s private part at a
  source-grid endpoint `grid N B`: an admitted proper complete vector `b₀` retaining the
  prescription literally, with complete-field prefix agreement at the endpoint; its canonical
  normalization, a member of the **same** catalogue, with the same capped prefix agreement; and
  the actual supported inverse `κ` — a witness through `N` decoding `b₀` exactly from its
  normalization, fixing every unused grid endpoint below the cut (`fix_sourceGrid` gives the
  `sourceGrid` form) and every supported orbit of `a` below the cut, and reaching the cut.
* **`bottom_supply`**: independent bottom-cap private supply — from the zero admitted state,
  install an arbitrary lawful private prescription, **literal top included**, with the gate off;
  terminal insertion then gives a member of the catalogue with an exact decoder reading the
  installed prescription back.

Nothing here asserts a physical section, a display, admission of an arbitrary section or any
upward admission.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.CappedDonor.Ref

open Transform Value ExtOrd
noncomputable section

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C}

/-- A witness fixing every grid endpoint below `B` fixes every source-grid value below the cut
`grid N B` (bottom included). -/
theorem fix_sourceGrid {κ : ExtOrd → ExtOrd} (hbot : κ ⊥ = ⊥) {B : ℕ}
    (hfix : ∀ b < B, κ (CanonicalPairedInverse.grid N b) = CanonicalPairedInverse.grid N b)
    (n : ℕ) : ∀ z ∈ PairedSlotComparison.sourceGrid N n, z < CanonicalPairedInverse.grid N B →
      κ z = z := by
  classical
  intro z hz hlt
  rcases Finset.mem_insert.mp hz with rfl | hz
  · exact hbot
  · obtain ⟨b, -, rfl⟩ := Finset.mem_image.mp hz
    refine hfix b ?_
    by_contra hle
    apply not_le.mpr hlt
    change ofOrd (Ordinal.omega0 * B + N) ≤ ofOrd (Ordinal.omega0 * b + N)
    exact ofOrd_le_ofOrd.mpr (add_le_add_left (omul_le_omul (not_lt.mp hle)) _)

/-- **Positive-cap repair through normalization and the supported inverse.** -/
theorem positive_cap_repair {a : Field P C → ExtOrd} (ha : a ∈ R.Catalogue)
    {v₁ : C.scheme.below (effC J N) → ExtOrd} (hv₁ : RespectsSemanticsBelow C.rows (effC J N) v₁)
    (hv₁p : ∀ d, v₁ d ≠ ⊤) {B : ℕ}
    (hagree : ∀ d, min (v₁ d) (CanonicalPairedInverse.grid N B) =
      min (a (.priv d.1)) (CanonicalPairedInverse.grid N B)) :
    ∃ b₀ : Field P C → ExtOrd, R.Admitted b₀ ∧ (∀ f, b₀ f ≠ ⊤) ∧
      (∀ d : C.scheme.below (effC J N), b₀ (.priv d.1) = v₁ d) ∧
      (∀ f, min (b₀ f) (CanonicalPairedInverse.grid N B) =
        min (a f) (CanonicalPairedInverse.grid N B)) ∧
      PairedSlotEncoding.normalize N b₀ ∈ R.Catalogue ∧
      (∀ f, min (PairedSlotEncoding.normalize N b₀ f) (CanonicalPairedInverse.grid N B) =
        min (a f) (CanonicalPairedInverse.grid N B)) ∧
      ∃ κ : ExtOrd → ExtOrd, Witness (gTop N) κ ∧
        (∀ f, κ (PairedSlotEncoding.normalize N b₀ f) = b₀ f) ∧
        (∀ b < B, κ (CanonicalPairedInverse.grid N b) = CanonicalPairedInverse.grid N b) ∧
        CanonicalPairedInverse.grid N B ≤ κ (CanonicalPairedInverse.grid N B) ∧
        ∀ f, a f < CanonicalPairedInverse.grid N B → ∀ k ≤ N, ∀ i ≤ k,
          κ (extVisibilityReplace (a f) k i) = extVisibilityReplace (a f) k i := by
  obtain ⟨hinv, hadm⟩ := ha
  have hgrid : SelfVis N (CanonicalPairedInverse.grid N B) :=
    CanonicalPairedInverse.grid_visible N B
  have hne : CanonicalPairedInverse.grid N B ≠ ⊥ := ofOrd_ne_bot _
  obtain ⟨b₁, hb₁, hpriv₁, hrec₁⟩ := hadm.private_repair hv₁ hgrid hne hagree
  obtain ⟨b₀, hb₀, hprop, hpre, hlit, -, -, -⟩ :=
    hb₁.exists_terminal (Ordinal.omega0 * B + N)
  have hpre' : ∀ f, min (b₀ f) (CanonicalPairedInverse.grid N B) =
      min (a f) (CanonicalPairedInverse.grid N B) := fun f => (hpre f).trans (hrec₁ f)
  have hag : ∀ f, min (a f) (CanonicalPairedInverse.grid N B) =
      min (b₀ f) (CanonicalPairedInverse.grid N B) := fun f => (hpre' f).symm
  refine ⟨b₀, hb₀, hprop, fun d => ?_, hpre', hb₀.normalize_mem_catalogue hprop, fun f => ?_, ?_⟩
  · rw [hlit _ (by rw [hpriv₁ d]; exact hv₁p d), hpriv₁ d]
  · exact CanonicalPairedProfiles.normalize_cap (Field P C) N hinv hag f
  · exact CanonicalPairedInverse.exists_supported_inverse hinv hprop hag

/-- **Independent bottom-cap private supply, with a supported decoder.**  From the zero
admitted state, an arbitrary lawful private prescription — literal top included — is installed
with the gate off; terminal insertion gives a member of the catalogue with an exact decoder
reading it back, every output of which is supported by the installed vector (bottom and top
allowed). -/
theorem bottom_supply' {v₁ : C.scheme.below (effC J N) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J N) v₁) :
    ∃ a : Field P C → ExtOrd, R.Admitted a ∧
      (∀ d : C.scheme.below (effC J N), a (.priv d.1) = v₁ d) ∧ a .gate = ⊥ ∧
      ∃ b₀ : Field P C → ExtOrd, R.Admitted b₀ ∧ (∀ f, b₀ f ≠ ⊤) ∧
        PairedSlotEncoding.normalize N b₀ ∈ R.Catalogue ∧
        ∃ δ : ExtOrd → ExtOrd, Witness (gTop N) δ ∧
          (∀ f, δ (PairedSlotEncoding.normalize N b₀ f) = a f) ∧
          ∀ x, OrbitPrefixSupport.Supported N ({⊤} : Set ExtOrd) a (δ x) := by
  obtain ⟨st₁, hst₁, hv, -, -, -⟩ := R.exists_private_lift (zeroState_admissible N) hv₁
    (selfVis_bot _) (fun d => by simp only [min_bot_right])
  let st₂ : R.State N := Ref.gateOff (resync st₁)
  have hadm : R.Admitted st₂.sourceProfile :=
    ⟨st₂, hst₁.resync.gateOff, (resync_synchronized hst₁).gateOff R.one_le_N,
      extVisibilityReplace_bot _ _, rfl⟩
  obtain ⟨b₀, hb₀, hprop, -, -, hnorm, hmem, δ, hδ, hread, hsupp⟩ := hadm.exists_terminal' 0
  refine ⟨st₂.sourceProfile, hadm, fun d => ?_, ?_, b₀, hb₀, hprop, ⟨hmem, hnorm⟩, δ, hδ, hread,
    hsupp⟩
  · rw [State.sourceProfile_of_present _ ((present_priv_iff N d.1).mp d.2)]
    change st₁.v ⟨d.1, _⟩ = v₁ d
    rw [hv]
    exact congrArg v₁ (Subtype.ext rfl)
  · rw [State.sourceProfile_of_present _ (show (Field.gate : Field P C).grade ≤ N from R.one_le_N)]
    rfl

/-- **Independent bottom-cap private supply** (the decoder's support conjunct dropped). -/
theorem bottom_supply {v₁ : C.scheme.below (effC J N) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J N) v₁) :
    ∃ a : Field P C → ExtOrd, R.Admitted a ∧
      (∀ d : C.scheme.below (effC J N), a (.priv d.1) = v₁ d) ∧ a .gate = ⊥ ∧
      ∃ b₀ : Field P C → ExtOrd, R.Admitted b₀ ∧ (∀ f, b₀ f ≠ ⊤) ∧
        PairedSlotEncoding.normalize N b₀ ∈ R.Catalogue ∧
        ∃ δ : ExtOrd → ExtOrd, Witness (gTop N) δ ∧
          ∀ f, δ (PairedSlotEncoding.normalize N b₀ f) = a f := by
  obtain ⟨a, h1, h2, h3, b₀, h4, h5, h6, δ, hδ, hread, -⟩ := bottom_supply' (R := R) hv₁
  exact ⟨a, h1, h2, h3, b₀, h4, h5, h6, δ, hδ, hread⟩

end
end VaughtConjecture.Knight.CappedDonor.Ref

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.ReceivingSupportedRepair
section _Consolidated_010

/-! # LOW/HIGH catalogue insertion with a protected-grid terminal inverse

The repaired receiving state may contain literal top. Retarget its terminal
block above the protected source cut, normalize the complete field inventory,
then compose the supported inverse with whole-block collapse. The resulting
catalogue member is admissible, and the decoder fixes retained grid endpoints
and supported low orbits. No identity on unhosted invisible points is asserted.
This is a source-family producer, not a physical guarded-carrier construction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingSupportedRepair
open Transform Value ExtOrd CappedDonor CappedDonor.Ref
open CanonicalPairedInverse
noncomputable section

variable {I : Type*} [Fintype I] {nP N J K j B : ℕ}
  {P : SemScheme (nP + 1)} {C : SemScheme J} {R : Ref I nP N J P C}
  (L : R.LowRef K)

/-- The receiving catalogue uses the entire field vector, cutoff included. -/
def Catalogue : Set (TField P C → ExtOrd) :=
  {a | a ∈ CanonicalPairedProfiles.inventory (TField P C) j ∧
    ∃ S : R.TState j, L.TAdmissible S ∧ Synchronized S.st ∧ S.profile = a}

theorem catalogue_finite : (Catalogue (j := j) L).Finite :=
  (CanonicalPairedProfiles.inventory_finite (TField P C) j).subset (fun _ h => h.1)

/-- Future fields are counted even before their numerical owners appear. -/
theorem field_count : Fintype.card (TField P C) =
    Fintype.card (Cell P.scheme) + Fintype.card (Cell C.scheme) + 2 := by
  rw [Fintype.card_congr TField.equivSum, Fintype.card_sum,
    Fintype.card_congr Field.equivSum, Fintype.card_sum, Fintype.card_sum]
  simp only [Fintype.card_unit]
  omega

/-- Constructed insertion data; this record is an output, not a completion premise. -/
structure Repair (a : TField P C → ExtOrd) (S : R.TState j) (B : ℕ) where
  encoded : R.TState j
  admissible : L.TAdmissible encoded
  synchronized : Synchronized encoded.st
  canonical : encoded.profile ∈ CanonicalPairedProfiles.inventory (TField P C) j
  prefix_eq : ∀ d, min (encoded.profile d) (grid j B) = min (a d) (grid j B)
  decoder : ExtOrd → ExtOrd
  witness : Witness (gTop j) decoder
  readback : ∀ d, decoder (encoded.profile d) = S.profile d
  grid_fixed : ∀ b < B, decoder (grid j b) = grid j b
  reaches : grid j B ≤ decoder (grid j B)
  boundary_fixed : ∀ d, a d < grid j B → decoder (a d) = a d

variable {L}

/-- Construct the missing terminal inverse at the original source-grid cut.
The protected points include unused endpoints, not just represented fields. -/
theorem exists_repair (hj : 1 ≤ j) {a : TField P C → ExtOrd}
    (ha : a ∈ CanonicalPairedProfiles.inventory (TField P C) j)
    {S : R.TState j} (hS : L.TAdmissible S) (hs : Synchronized S.st)
    (hag : ∀ d, min (a d) (grid j B) = min (S.profile d) (grid j B)) :
    Nonempty (Repair L a S B) := by
  let h : Ordinal.{0} := Ordinal.omega0 * B + j
  let l := S.freshFloor h
  let β : ExtOrd := ofOrd (l + j)
  have hlim : limitPart l = l := S.freshFloor_limit h
  have hh : grid j B < ofOrd l := ofOrd_lt_ofOrd.mpr (S.h_lt_freshFloor h)
  have hβ : SelfVis j β := by
    apply selfVis_ofOrd_iff.mpr
    have he := finitePart_limitPart_add_nat l j
    rw [hlim] at he
    exact he.ge
  have hlβ : ofOrd l ≤ β := ofOrd_le_ofOrd.mpr le_self_add
  have hcutβ : grid j B ≤ β := hh.le.trans hlβ
  let V := mapT (fun x => min x β) S
  have hV : L.TAdmissible V :=
    hS.map (capWitness hβ (ofOrd_ne_bot _)) L (min_le_left j J) hj
      (capWitness_reflects_bottom (ofOrd_ne_bot _))
  have hsV : Synchronized V.st := hs.map (capWitness hβ (ofOrd_ne_bot _)) hj
  have hproper : ∀ d, V.profile d ≠ ⊤ := by
    intro d
    rw [profile_mapT]
    exact fun ht => ofOrd_ne_top _ (min_eq_top.mp ht).2
  have hagV : ∀ d, min (a d) (grid j B) = min (V.profile d) (grid j B) := by
    intro d
    rw [profile_mapT, min_assoc, min_eq_right hcutβ]
    exact hag d
  obtain ⟨κ, hw, hread, hfix, hreach, _⟩ :=
    exists_supported_inverse ha hproper hagV
  let Q := normalizeT V
  have hQ : Q.profile ∈ CanonicalPairedProfiles.inventory (TField P C) j := by
    have he : Q.profile = PairedSlotEncoding.normalize j V.profile :=
      funext (profile_normalizeT V)
    rw [he]
    exact CanonicalPairedProfiles.normalize_mem_inventory (TField P C) j hproper
  have hprefix : ∀ d, min (Q.profile d) (grid j B) = min (a d) (grid j B) := by
    intro d
    rw [profile_normalizeT]
    exact CanonicalPairedProfiles.normalize_cap (TField P C) j ha hagV d
  let δ := collapseBlock l ∘ κ
  have hδ : Witness (gTop j) δ :=
    Witness.comp_of_bottom_reflecting hw (collapseBlock_witness j hlim) le_rfl
      (collapseBlock_reflects_bottom l)
  have hδread (d) : δ (Q.profile d) = S.profile d := by
    dsimp only [δ, Function.comp_apply]
    rw [profile_normalizeT, hread, profile_mapT]
    exact collapseBlock_min hlβ (S.profile_lt_freshFloor h d)
  have hδfix (b : ℕ) (hb : b < B) : δ (grid j b) = grid j b := by
    dsimp only [δ, Function.comp_apply]
    rw [hfix b hb]
    apply collapseBlock_of_lt
    apply lt_of_le_of_lt _ hh
    exact ofOrd_le_ofOrd.mpr (add_le_add (by gcongr) le_rfl)
  have hδreach : grid j B ≤ δ (grid j B) := by
    calc
      grid j B = collapseBlock l (grid j B) := (collapseBlock_of_lt hh).symm
      _ ≤ collapseBlock l (κ (grid j B)) := (collapseBlock_witness j hlim).mono hreach
  refine ⟨{
    encoded := Q
    admissible := L.normalizeT_tadmissible hj hV
    synchronized := normalizeT_synchronized hj hsV
    canonical := hQ
    prefix_eq := hprefix
    decoder := δ
    witness := hδ
    readback := hδread
    grid_fixed := hδfix
    reaches := hδreach
    boundary_fixed := ?_
  }⟩
  intro d hd
  have hqa : a d = Q.profile d := PairedSlotEncoding.eq_of_cap_eq_lt (hprefix d).symm hd
  have hpa : a d = S.profile d := PairedSlotEncoding.eq_of_cap_eq_lt (hag d) hd
  calc
    δ (a d) = δ (Q.profile d) := congrArg δ hqa
    _ = S.profile d := hδread d
    _ = a d := hpa.symm

namespace Repair
variable {a : TField P C → ExtOrd} {S : R.TState j} (r : Repair L a S B)

theorem catalogue : r.encoded.profile ∈ Catalogue (j := j) L :=
  ⟨r.canonical, r.encoded, r.admissible, r.synchronized, rfl⟩

/-- Numerical decoding also recovers the persistent shadows literally, via
clause 5 and the source-state synchronization, not by identifying shadows with
arbitrary physical numerical labels. -/
theorem persistent_readback (hj : 1 ≤ j) (hs : Synchronized S.st) (f : Field P C) :
    r.decoder (r.encoded.st.persistent f) = S.st.persistent f := by
  rw [r.synchronized f, hs f]
  rw [r.witness.clause5 _ 1 (by rw [gTop_of_le hj]; exact le_top) 1 le_rfl]
  exact congrArg (fun x => extVisibilityReplace x 1 1) (r.readback (.field f))

/-- Every supported invisible orbit below the cut is fixed, at each lower
grade. Unhosted invisible values are deliberately absent from this statement. -/
theorem orbit_fixed (d : TField P C) (hd : a d < grid j B)
    {k i : ℕ} (hk : k ≤ j) (hi : i ≤ k) :
    r.decoder (extVisibilityReplace (a d) k i) = extVisibilityReplace (a d) k i := by
  rw [r.witness.clause5 _ k (by rw [gTop_of_le hk]; exact le_top) i hi,
    r.boundary_fixed d hd]

/-- Whole-coordinate prefix transport, on any coordinate type. The physical
constructor still has to produce the source agreement and orbit support. -/
theorem auxiliary_caps {Y : Type*} {u v : Y → ExtOrd}
    (hs : ∀ y, OrbitPrefixSupport.Supported j
      (PairedSlotComparison.sourceGrid j (Fintype.card (TField P C)) : Set ExtOrd) a (u y))
    (hag : ∀ y, min (v y) (grid j B) = min (u y) (grid j B)) :
    ∀ y, min (r.decoder (v y)) (grid j B) = min (u y) (grid j B) := by
  apply OrbitPrefixSupport.decode_agree r.witness (grid_visible j B)
    (by rw [gTop_of_le le_rfl]; exact le_top) r.reaches _ r.boundary_fixed hs hag
  intro z hz hzh
  rcases Finset.mem_insert.mp hz with rfl | hz
  · exact r.witness.bot
  · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hz
    apply r.grid_fixed
    by_contra hn
    have hb : B ≤ b := Nat.le_of_not_gt hn
    exact (not_le_of_gt hzh) (ofOrd_le_ofOrd.mpr (add_le_add (by gcongr) le_rfl))

end Repair
end
end VaughtConjecture.Knight.ReceivingSupportedRepair

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.ReceivingCatalogueFibres
section _Consolidated_011

/-! # Constructed LOW/HIGH fibre repairs with supported inverse receipts

Consume the existing normalized same-grade fibres. Their numerical and
persistent receipts imply agreement on the complete canonical field inventory,
including future fields, gate and stored cutoff. The terminal repair producer
then constructs a proper catalogue member and a protected-grid inverse reading
the repaired prescription literally, even when it contains top.

These are the field-level repairs at a source-grid cut. They do not identify
an arbitrary physical ambient with a synchronized source state, or construct
the physical node and guard rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingCatalogueFibres
open Transform Value ExtOrd CappedDonor CappedDonor.Ref CanonicalPairedInverse
open ReceivingSupportedRepair
noncomputable section
variable {I : Type*} [Fintype I] {nP N J K j B : ℕ}
  {P : SemScheme (nP + 1)} {C : SemScheme J} {R : Ref I nP N J P C}
  {L : R.LowRef K}

/-- Present numerical fields and future persistent fields use different
receipts. Neither support flags nor capped maxima substitute for this vector. -/
theorem profile_cap {S T : R.TState j} {γ : ExtOrd}
    (hu : ∀ d, min (T.st.u d) γ = min (S.st.u d) γ)
    (hv : ∀ d, min (T.st.v d) γ = min (S.st.v d) γ)
    (hrec : R.CapReceipts γ S.st T.st) (hb : min T.b γ = min S.b γ) :
    ∀ f, min (T.profile f) γ = min (S.profile f) γ := by
  intro f
  cases f with
  | cutoff => exact hb
  | field f =>
    change min (T.st.sourceProfile f) γ = min (S.st.sourceProfile f) γ
    by_cases hf : f.grade ≤ j
    · rw [State.sourceProfile_of_present _ hf, State.sourceProfile_of_present _ hf]
      cases f with
      | req d => exact hu _
      | priv d => exact hv _
      | gate => exact hrec.1
    · rw [State.sourceProfile_of_future _ hf, State.sourceProfile_of_future _ hf]
      exact (capReceipts_iff γ S.st T.st).mp hrec f

/-- The private fibre's repair, canonical insertion and prefix-fixing decoder
are all constructed from the actual lawful private prescription. -/
theorem exists_private_repair (hj : 1 ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) (hs : Synchronized S.st)
    (hcanonical : S.profile ∈ CanonicalPairedProfiles.inventory (TField P C) j)
    {v : C.scheme.below (effC J j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC J j) v)
    (hag : ∀ d, min (v d) (grid j B) = min (S.st.v d) (grid j B)) :
    ∃ T : R.TState j, L.TAdmissible T ∧ Synchronized T.st ∧ T.st.v = v ∧
      (∀ f, min (T.profile f) (grid j B) = min (S.profile f) (grid j B)) ∧
      Nonempty (Repair L S.profile T B) := by
  have hγ : SelfVis (effC J j).2 (grid j B) :=
    selfVis_mono (grid_visible j B) (min_le_left j J)
  obtain ⟨T, hT, hsT, hvT, huT, hrec, hb, _⟩ :=
    L.exists_private_lift_normalized hj hS hs hv hγ hag
  have hcap := profile_cap huT (fun d => by rw [hvT]; exact hag d) hrec hb
  exact ⟨T, hT, hsT, hvT, hcap,
    exists_repair hj hcanonical hT hsT (fun d => (hcap d).symm)⟩

/-- The request fibre has the same complete-inventory and supported-prefix
receipt, without imposing owner domination or excluding literal top. -/
theorem exists_request_repair (hj : 1 ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) (hs : Synchronized S.st)
    (hcanonical : S.profile ∈ CanonicalPairedProfiles.inventory (TField P C) j)
    {u : P.scheme.below (effP nP j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effP nP j) u)
    (hag : ∀ d, min (u d) (grid j B) = min (S.st.u d) (grid j B)) :
    ∃ T : R.TState j, L.TAdmissible T ∧ Synchronized T.st ∧ T.st.u = u ∧
      (∀ f, min (T.profile f) (grid j B) = min (S.profile f) (grid j B)) ∧
      Nonempty (Repair L S.profile T B) := by
  have hγ : SelfVis (effC J j).2 (grid j B) :=
    selfVis_mono (grid_visible j B) (min_le_left j J)
  obtain ⟨T, hT, hsT, huT, hvT, hrec, hb, _⟩ :=
    L.exists_request_lift_normalized hj hS hs hu hγ hag
  have hcap := profile_cap (fun d => by rw [huT]; exact hag d) hvT hrec hb
  exact ⟨T, hT, hsT, huT, hcap,
    exists_repair hj hcanonical hT hsT (fun d => (hcap d).symm)⟩

end
end VaughtConjecture.Knight.ReceivingCatalogueFibres

end

end _Consolidated_011
