/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer114

/-!
# `VaughtConjecture.Layer117`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.LowOnlyPrivateFibre
section _Consolidated_001

/-! # The gate-free private-prescribed LOW fibre

Root installation and retargeting are constructed on the original legal donor.
The complete non-top maximum includes future fields. No repaired state,
alignment, or output bountifulness is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly.Family

open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open CappedDonor.Ref.LowRef

noncomputable section

variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)

include F in
theorem cap_visible {j : ℕ} (hj : K ≤ j) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ) : SelfVis K γ := hγ.mono (le_min hj F.gap.K_le)

theorem top_present {j : ℕ} (hj : K ≤ j) {d : Cell P.scheme} (hd : F.p d = ⊤) :
    GradedLe (P.scheme.cell d) (effC n j) :=
  ⟨Finset.subset_univ _, le_min ((F.top_grade d hd).trans hj) (gradeC_le d)⟩

/-- The active-grade private fibre, including top comparison cap. -/
theorem private_active {j : ℕ} (hj : K ≤ j) {S : State P C}
    (hS : F.Admissible j S) {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (v d) γ = min (S.lowerC j d) γ) :
    ∃ S', F.Admissible j S' ∧ S'.lowerC j = v ∧ S.CapEq γ S' ∧ S.FutureEq j S' := by
  obtain ⟨u, hQ, hucap⟩ := hS.toSource.install_private F hv hγ hag
  have hface0 : ∀ a : P.scheme.below (faceIndex F.root.A j),
      u (CellScheme.below.mono (faceIndex_le F.root.A j) a) =
        v (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a)) := by
    intro a
    have h := F.root.shared_at hQ.shared a
    change (S.replace u v _).lowerP j (CellScheme.below.mono (faceIndex_le F.root.A j) a) =
      (S.replace u v _).lowerC j
        (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a)) at h
    simpa only [State.replace_lowerP, State.replace_lowerC] using h
  let Q := S.replace u v (min S.b γ)
  have hcap : S.CapEq γ Q := S.replace_caps hucap hag (clipped_cutoff_cap _ _)
  have hbvis : SelfVis K (min S.b γ) :=
    selfVis_min (by simpa only [min_eq_right hj] using hS.cutoff) (F.cap_visible hj hγ)
  have hfloor : min (max (min S.b γ) (F.gap.eC hj v)) γ =
      min (max S.b (F.gap.eC hj (S.lowerC j))) γ :=
    floor_min (clipped_cutoff_cap _ _) (F.frontier_cap hj (F.cap_visible hj hγ) hag)
  by_cases hact : F.maximum Q < min S.b γ ∧ γ < max (min S.b γ) (F.gap.eC hj v)
  · obtain ⟨hm, hη⟩ := hact
    obtain ⟨-, -, hmold⟩ := clipped_activation hcap.1 hm
    have hlow := hS.low hj hmold
    have hγfloor : γ ≤ max S.b (F.gap.eC hj (S.lowerC j)) := by
      rw [min_eq_right hη.le] at hfloor
      exact min_eq_right_iff.mp hfloor.symm
    have htopγ : ∀ d : P.scheme.below (effC n j), F.p d.1 = ⊤ → γ ≤ u d := by
      intro d hd
      exact le_of_capAgree_of_le (hucap d).symm (hγfloor.trans (hlow d.1 hd))
    have hRD : RetargetData (p := F.p) (K := K) u (min S.b γ)
        (max (min S.b γ) (F.gap.eC hj v)) :=
      ⟨by simpa only [State.replace_lowerP] using hQ.lawfulP,
        hbvis, bot_lt_iff_ne_bot.mpr (fun h => not_lt_bot (h ▸ hm)),
        (fun d hd => by
          have h := (le_nonTopMax Q.u hd).trans_lt hm
          simpa only [Q, State.replace, completeAt_present] using h),
        (fun d hd => (min_le_right _ _).trans (htopγ d hd)),
        TopSupport.selfVis_max_of hbvis (F.gap.e_selfVis (F.gap.lowD_respects hj hv)),
        le_max_left _ _⟩
    obtain ⟨u', hu', hnon, htop, hface⟩ := hRD.exists_retarget_restore
      F.p_lawful F.gap.K_pos (F.gap.K_pos.trans_le F.gap.K_le) hj F.top_grade
      F.root.A_mem ((F.root.respects_iff _).mp (hv.mono (faceIndex_le F.root.B j)))
      (fun a _ => (hface0 a).symm)
      (fun a ha => max_le
        ((min_le_right _ _).trans
          ((htopγ (CellScheme.below.mono (faceIndex_le F.root.A j) a) ha).trans_eq (hface0 a)))
        (F.frontier_le_root hj hv a ha))
    have hcap' : ∀ d, min (u' d) γ = min (S.lowerP j d) γ := by
      intro d
      by_cases hd : F.p d.1 = ⊤
      · change min (u' d) γ = min (S.u d.1) γ
        rw [min_eq_right (hη.le.trans (htop d hd)),
          min_eq_right (hγfloor.trans (hlow d.1 hd))]
      · rw [hnon d hd, hucap d]
    refine ⟨S.replace u' v (min S.b γ),
      ⟨hS.toSource.replace F hu' hv _ hface, ?_, ?_⟩,
      S.replace_lowerC _ _ _, S.replace_caps hcap' hag (clipped_cutoff_cap _ _),
      S.replace_future _ _ _⟩
    · change SelfVis (min j K) (min S.b γ)
      simpa only [min_eq_right hj] using hbvis
    · intro _ _ d hd
      change max (min S.b γ) (F.gap.eC _ ((S.replace u' v _).lowerC j)) ≤
        completeAt S.u u' d
      rw [State.replace_lowerC, completeAt_present S.u u' ⟨d, F.top_present hj hd⟩]
      exact htop _ hd
  · refine ⟨Q, ⟨hQ, ?_, ?_⟩, S.replace_lowerC _ _ _, hcap, S.replace_future _ _ _⟩
    · change SelfVis (min j K) (min S.b γ)
      simpa only [min_eq_right hj] using hbvis
    · intro _ hm d hd
      have hm' : F.maximum Q < min S.b γ := hm
      obtain ⟨-, -, hmold⟩ := clipped_activation hcap.1 hm'
      have hη : max (min S.b γ) (F.gap.eC hj v) ≤ γ :=
        not_lt.mp (fun h => hact ⟨hm', h⟩)
      change max (min S.b γ) (F.gap.eC _ (Q.lowerC j)) ≤ Q.u d
      rw [show Q.lowerC j = v from S.replace_lowerC _ _ _]
      calc
        max (min S.b γ) (F.gap.eC hj v)
            = min (max (min S.b γ) (F.gap.eC hj v)) γ := (min_eq_left hη).symm
        _ = min (max S.b (F.gap.eC hj (S.lowerC j))) γ := hfloor
        _ ≤ min (S.u d) γ := min_le_min_right _ (hS.low hj hmold d hd)
        _ = min (Q.u d) γ := (hcap.1 d).symm
        _ ≤ Q.u d := min_le_left _ _

end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.LowOnlyDonorFibre
section _Consolidated_002

/-! # The gate-free donor-prescribed LOW fibre

After original-root installation, an excessive private frontier is released at
the comparison cap. The shielding inequality is derived from the complete
donor maximum, not assumed as a repair input.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly.Family

open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open CappedDonor.Ref.LowRef

noncomputable section

variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)

/-- Release specialized to the actual common-root occurrences. -/
theorem release_root {j : ℕ} (hj : K ≤ j)
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ) (hbot : γ ≠ ⊥) (he : γ < F.gap.eC hj v)
    (hshield : ∀ a : P.scheme.below (faceIndex F.root.A j), F.p a.1 ≠ ⊤ →
      v (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a)) < γ) :
    ∃ v', RespectsSemanticsBelow C.rows (effC n j) v' ∧
      (∀ d, min (v' d) γ = min (v d) γ) ∧
      (∀ a : P.scheme.below (faceIndex F.root.A j),
        v' (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a)) =
          v (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a))) ∧
      F.gap.eC hj v' = γ := by
  let T (d : Cell C.scheme) : Prop :=
    ∃ a : P.scheme.below (F.root.A, F.root.A.card), (F.root.face a).1 = d ∧ F.p a.1 = ⊤
  have ht : ∀ a : C.scheme.below (faceIndex F.root.B j), T a.1 → C.scheme.grade a.1 ≤ K := by
    rintro a ⟨b, hb, ht⟩
    rw [← hb, ← F.root.grade]
    exact F.top_grade b.1 ht
  have hgap : ∀ (a : C.scheme.below (faceIndex F.root.B K))
      (ha : GradedLe (C.scheme.cell a.1) (C.scheme.cell F.gap.c)),
      T a.1 → F.gap.h < C.rows.E F.gap.c ⟨a.1, ha⟩ := by
    rintro a ha ⟨b, hb, ht⟩
    have heq : (⟨a.1, ha⟩ : F.gap.Dom) = ⟨(F.root.face b).1,
        ⟨(F.root.face b).2.1.trans F.root_sub,
          (F.root.grade b).symm.trans_le
            ((F.top_grade b.1 ht).trans_eq F.gap.c_grade.symm)⟩⟩ := Subtype.ext hb.symm
    rw [heq]
    exact F.root_gap b ht
  have hs : ∀ a : C.scheme.below (faceIndex F.root.B j), ¬ T a.1 →
      v (CellScheme.below.mono (faceIndex_le F.root.B j) a) < γ := by
    intro a ha
    have hn : F.p ((F.root.faceAt j).symm a).1 ≠ ⊤ := by
      intro ht
      apply ha
      refine ⟨F.root.fullP ((F.root.faceAt j).symm a), ?_, ht⟩
      exact congrArg Subtype.val ((F.root.faceAt j).apply_symm_apply a)
    simpa only [Equiv.apply_symm_apply] using hshield ((F.root.faceAt j).symm a) hn
  obtain ⟨v', hv', hface, hcap, -, -, he'⟩ := F.gap.exists_release hj hv hγ hbot he
    F.root.B_mem F.root_sub T ht hgap hs
  exact ⟨v', hv', hcap, fun a => hface (F.root.faceAt j a), he'⟩

/-- The active-grade donor fibre constructs the released private vector. -/
theorem donor_active {j : ℕ} (hj : K ≤ j) {S : State P C}
    (hS : F.Admissible j S) {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (u d) γ = min (S.lowerP j d) γ) :
    ∃ S', F.Admissible j S' ∧ S'.lowerP j = u ∧ S.CapEq γ S' ∧ S.FutureEq j S' := by
  obtain ⟨v, hQ, hvcap⟩ := hS.toSource.install_donor F hu hγ hag
  have hface0 : ∀ a : P.scheme.below (faceIndex F.root.A j),
      u (CellScheme.below.mono (faceIndex_le F.root.A j) a) =
        v (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a)) := by
    intro a
    have h := F.root.shared_at hQ.shared a
    change (S.replace u v _).lowerP j (CellScheme.below.mono (faceIndex_le F.root.A j) a) =
      (S.replace u v _).lowerC j
        (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a)) at h
    simpa only [State.replace_lowerP, State.replace_lowerC] using h
  let Q := S.replace u v (min S.b γ)
  have hcap : S.CapEq γ Q := S.replace_caps hag hvcap (clipped_cutoff_cap _ _)
  have hbvis : SelfVis K (min S.b γ) :=
    selfVis_min (by simpa only [min_eq_right hj] using hS.cutoff) (F.cap_visible hj hγ)
  have hfloor : min (max (min S.b γ) (F.gap.eC hj v)) γ =
      min (max S.b (F.gap.eC hj (S.lowerC j))) γ :=
    floor_min (clipped_cutoff_cap _ _) (F.frontier_cap hj (F.cap_visible hj hγ) hvcap)
  by_cases hact : F.maximum Q < min S.b γ ∧ γ < F.gap.eC hj v
  · obtain ⟨hm, he⟩ := hact
    obtain ⟨-, -, hmold⟩ := clipped_activation hcap.1 hm
    have hγfloor : γ ≤ max S.b (F.gap.eC hj (S.lowerC j)) := by
      rw [min_eq_right (he.le.trans (le_max_right _ _))] at hfloor
      exact min_eq_right_iff.mp hfloor.symm
    have hbot : γ ≠ ⊥ := ne_bot_of_gt ((bot_le.trans_lt hm).trans_le (min_le_right _ _))
    obtain ⟨v', hv', hv'cap, hface', he'⟩ := F.release_root hj
      (by simpa only [State.replace_lowerC] using hQ.lawfulC) hγ hbot he (fun a ha => by
        rw [← hface0]
        have h := ((le_nonTopMax Q.u ha).trans_lt hm).trans_le (min_le_right _ _)
        change Q.lowerP j (CellScheme.below.mono (faceIndex_le F.root.A j) a) < γ at h
        simpa only [Q, State.replace_lowerP] using h)
    have hcap' : ∀ d, min (v' d) γ = min (S.lowerC j d) γ :=
      fun d => (hv'cap d).trans (hvcap d)
    refine ⟨S.replace u v' (min S.b γ),
      ⟨hS.toSource.replace F hu hv' _ (fun a => (hface0 a).trans (hface' a).symm), ?_, ?_⟩,
      S.replace_lowerP _ _ _, S.replace_caps hag hcap' (clipped_cutoff_cap _ _),
      S.replace_future _ _ _⟩
    · change SelfVis (min j K) (min S.b γ)
      simpa only [min_eq_right hj] using hbvis
    · intro _ _ d hd
      change max (min S.b γ) (F.gap.eC _ ((S.replace u v' _).lowerC j)) ≤
        completeAt S.u u d
      rw [State.replace_lowerC, he', max_eq_right (min_le_right _ _),
        completeAt_present S.u u ⟨d, F.top_present hj hd⟩]
      exact le_of_capAgree_of_le (hag _).symm (hγfloor.trans (hS.low hj hmold d hd))
  · refine ⟨Q, ⟨hQ, ?_, ?_⟩, S.replace_lowerP _ _ _, hcap, S.replace_future _ _ _⟩
    · change SelfVis (min j K) (min S.b γ)
      simpa only [min_eq_right hj] using hbvis
    · intro _ hm d hd
      have hm' : F.maximum Q < min S.b γ := hm
      obtain ⟨-, -, hmold⟩ := clipped_activation hcap.1 hm'
      have hη : max (min S.b γ) (F.gap.eC hj v) ≤ γ :=
        max_le (min_le_right _ _) (not_lt.mp (fun h => hact ⟨hm', h⟩))
      change max (min S.b γ) (F.gap.eC _ (Q.lowerC j)) ≤ Q.u d
      rw [show Q.lowerC j = v from S.replace_lowerC _ _ _]
      calc
        max (min S.b γ) (F.gap.eC hj v)
            = min (max (min S.b γ) (F.gap.eC hj v)) γ := (min_eq_left hη).symm
        _ = min (max S.b (F.gap.eC hj (S.lowerC j))) γ := hfloor
        _ ≤ min (S.u d) γ := min_le_min_right _ (hS.low hj hmold d hd)
        _ = min (Q.u d) γ := (hcap.1 d).symm
        _ ≤ Q.u d := min_le_left _ _

end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.LowOnlyFibres
section _Consolidated_003

/-! # Both all-cap gate-free fibres and independent bottom supply

All current grades, empty roots, bottom and literal top are allowed. Bottom
supply starts from a constructed zero source, not positive-cap transport.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly.Family

open Transform Value ExtOrd AmalgamationPlan CappedDonor

noncomputable section

variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)

/-- Private-prescribed repair on the complete inventory at every permitted cap. -/
theorem private_lift {j : ℕ} {S : State P C} (hS : F.Admissible j S)
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (v d) γ = min (S.lowerC j d) γ) :
    ∃ S', F.Admissible j S' ∧ S'.lowerC j = v ∧ S.CapEq γ S' ∧ S.FutureEq j S' := by
  by_cases hj : K ≤ j
  · exact F.private_active hj hS hv hγ hag
  obtain ⟨u, hQ, hucap⟩ := hS.toSource.install_private F hv hγ hag
  refine ⟨S.replace u v (min S.b γ), ⟨hQ, ?_, fun h => (hj h).elim⟩,
    S.replace_lowerC _ _ _, S.replace_caps hucap hag (clipped_cutoff_cap _ _),
    S.replace_future _ _ _⟩
  exact selfVis_min hS.cutoff (hγ.mono
    (le_min (min_le_left _ _) ((min_le_right _ _).trans F.gap.K_le)))

/-- Donor-prescribed repair; no exchange-symmetry of LOW is used. -/
theorem donor_lift {j : ℕ} {S : State P C} (hS : F.Admissible j S)
    {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (u d) γ = min (S.lowerP j d) γ) :
    ∃ S', F.Admissible j S' ∧ S'.lowerP j = u ∧ S.CapEq γ S' ∧ S.FutureEq j S' := by
  by_cases hj : K ≤ j
  · exact F.donor_active hj hS hu hγ hag
  obtain ⟨v, hQ, hvcap⟩ := hS.toSource.install_donor F hu hγ hag
  refine ⟨S.replace u v (min S.b γ), ⟨hQ, ?_, fun h => (hj h).elim⟩,
    S.replace_lowerP _ _ _, S.replace_caps hag hvcap (clipped_cutoff_cap _ _),
    S.replace_future _ _ _⟩
  exact selfVis_min hS.cutoff (hγ.mono
    (le_min (min_le_left _ _) ((min_le_right _ _).trans F.gap.K_le)))

def zero : State P C := ⟨fun _ => ⊥, fun _ => ⊥, ⊥⟩

theorem zero_admissible (j : ℕ) : F.Admissible j (zero : State P C) where
  lawfulP := RespectsSemanticsBelow.bot _ _
  lawfulC := RespectsSemanticsBelow.bot _ _
  shared _ := rfl
  futureP _ _ := selfVis_bot _
  futureC _ _ := selfVis_bot _
  cutoff := selfVis_bot _
  low _ h := (not_lt_bot h).elim

/-- Independent private section supply, including literal-top prescriptions.
The opposite old face is extended at bottom using its own bountifulness. -/
theorem private_bottom_supply {j : ℕ} {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) :
    ∃ S : State P C, F.Admissible j S ∧ S.lowerC j = v ∧ S.b = ⊥ ∧
      (zero : State P C).FutureEq j S := by
  obtain ⟨u, hQ, -⟩ := (F.zero_admissible j).toSource.install_private F hv
    (selfVis_bot _) (fun _ => by simp only [min_bot_right])
  refine ⟨(zero : State P C).replace u v ⊥, ⟨?_, selfVis_bot _, ?_⟩,
    State.replace_lowerC _ _ _ _, rfl, State.replace_future _ _ _ _⟩
  · exact hQ
  · intro _ hm
    exact (not_lt_bot hm).elim

/-- Independent donor section supply with the free cutoff switched off. -/
theorem donor_bottom_supply {j : ℕ} {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u) :
    ∃ S : State P C, F.Admissible j S ∧ S.lowerP j = u ∧ S.b = ⊥ ∧
      (zero : State P C).FutureEq j S := by
  obtain ⟨v, hQ, -⟩ := (F.zero_admissible j).toSource.install_donor F hu
    (selfVis_bot _) (fun _ => by simp only [min_bot_right])
  refine ⟨(zero : State P C).replace u v ⊥, ⟨?_, selfVis_bot _, ?_⟩,
    State.replace_lowerP _ _ _ _, rfl, State.replace_future _ _ _ _⟩
  · exact hQ
  · intro _ hm
    exact (not_lt_bot hm).elim

/-- At top cap the complete-field receipt is literal state equality. -/
theorem state_eq_of_top_caps {S S' : State P C} (h : S.CapEq ⊤ S') : S' = S := by
  obtain ⟨u, v, b⟩ := S
  obtain ⟨u', v', b'⟩ := S'
  obtain ⟨hu, hv, hb⟩ := h
  have hu' : u' = u := funext (fun d => by simpa only [min_top_right] using hu d)
  have hv' : v' = v := funext (fun d => by simpa only [min_top_right] using hv d)
  have hb' : b' = b := by simpa only [min_top_right] using hb
  cases hu'; cases hv'; cases hb'; rfl

end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_003
