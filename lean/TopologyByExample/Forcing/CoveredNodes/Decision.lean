/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.Precaliber.Toolkit
import Mathlib.Data.Finset.Max

/-!
# Decisions along a centred family

Let `C` be a family of conditions such that any finitely many of them have a common lower bound.
Suppose that each question in a set `Z` is answered by a dense set of conditions. Then there are
answers to all questions such that any finitely many of them are given by one common lower bound of
any finitely many members of `C`. The answers can be chosen in each transitive model which contains
the data, by recursion along an enumeration of the questions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel CanjarIteration

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- **Decisions.** Let `A` and `B` be the sets of pairs `(p, z)` such that `p` answers the question
`z` positively or negatively. If any finitely many members of `C` have a common lower bound, then
all questions can be answered in the model such that finitely many answers are always given by a
common lower bound of finitely many members of `C`. -/
theorem exists_decision {P le Z A B C : ZFSet.{u}} (hP : P ∈ N) (hle : le ∈ N) (hZ : Z ∈ N)
    (hA : A ∈ N) (hB : B ∈ N) (hC : C ∈ N)
    (htr : ∀ p q r, ZFSet.pair p q ∈ le → ZFSet.pair q r ∈ le → ZFSet.pair p r ∈ le)
    (hAm : ∀ p q z, ZFSet.pair q p ∈ le → ZFSet.pair p z ∈ A → ZFSet.pair q z ∈ A)
    (hBm : ∀ p q z, ZFSet.pair q p ∈ le → ZFSet.pair p z ∈ B → ZFSet.pair q z ∈ B)
    (hd : ∀ p ∈ P, ∀ z ∈ Z, ∃ q ∈ P, ZFSet.pair q p ∈ le ∧
      (ZFSet.pair q z ∈ A ∨ ZFSet.pair q z ∈ B))
    (hc : ∀ F : Finset ZFSet.{u}, (∀ c ∈ F, c ∈ C) → ∃ p ∈ P, ∀ c ∈ F, ZFSet.pair p c ∈ le) :
    ∃ R ∈ N, R ⊆ Z ∧ ∀ F : Finset ZFSet.{u}, (∀ c ∈ F, c ∈ C) →
      ∀ E : Finset ZFSet.{u}, (∀ z ∈ E, z ∈ Z) → ∃ p ∈ P, (∀ c ∈ F, ZFSet.pair p c ∈ le) ∧
        ∀ z ∈ E, (z ∈ R → ZFSet.pair p z ∈ A) ∧ (z ∉ R → ZFSet.pair p z ∈ B) := by
  classical
  have h2 : zfNat.{u} 2 ∈ N := trans omega_mem (zfNat_mem_omega 2)
  have h1 : zfNat.{u} 1 ∈ N := trans omega_mem (zfNat_mem_omega 1)
  have h02 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h ↦ by simpa using zfNat_injective h
  obtain ⟨θ, hθ, hθo, e, he, hef, hes⟩ := TransitiveModel.choice hZ
  have hei := isFunction_of_isFunc hef
  have hT₀ := b3FinSubsetsIn_mem hθ
  have hC₀ := b3FinSubsetsIn_mem hC
  -- the answer `yes` at `α` is consistent with the answers `r` given before
  let G (α r : ZFSet.{u}) : Prop := ∀ s ∈ b3FinSubsetsIn N θ, (∀ β ∈ s, β = α ∨ β ∈ α) →
    ∀ c ∈ b3FinSubsetsIn N C, ∃ p ∈ P, (∀ k ∈ c, ZFSet.pair p k ∈ le) ∧ ∀ β ∈ s, ∀ z ∈ Z,
      ZFSet.pair β z ∈ e → ((β = α ∨ ZFSet.pair β (zfNat 1) ∈ r) → ZFSet.pair p z ∈ A) ∧
        (¬ (β = α ∨ ZFSet.pair β (zfNat 1) ∈ r) → ZFSet.pair p z ∈ B)
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable (M := N)
    (R := fun α r y ↦ (G α r → y = zfNat.{u} 1) ∧ (y = zfNat.{u} 1 → G α r)) hθ hθo h2 h02 (by
      unfold Definable3 G
      definable_terms)
  have hTi := isFunction_of_isFunc hTf
  have hTG {α : ZFSet.{u}} (hα : α ∈ θ) : ZFSet.pair α (zfNat 1) ∈ T ↔ G α (restrict T α) := by
    have hp := pair_apply_mem hTi ((dom_eq_of_isFunc hTf).symm ▸ hα)
    have h := hTs α hα (by
      by_cases h : G α (restrict T α)
      · exact ⟨_, h12, fun _ ↦ rfl, fun _ ↦ h⟩
      · exact ⟨_, h02, fun h' ↦ (h h').elim, fun h' ↦ (h01 h').elim⟩)
    exact ⟨fun h' ↦ h.2 (apply_eq_of_mem hTi h'), fun h' ↦ h.1 h' ▸ hp⟩
  -- the condition `p` gives the answers with indices in `s`
  let Ans (p : ZFSet.{u}) (s : Finset ZFSet.{u}) : Prop := ∀ β ∈ s, ∀ z ∈ Z, ZFSet.pair β z ∈ e →
    (ZFSet.pair β (zfNat 1) ∈ T → ZFSet.pair p z ∈ A) ∧
      (ZFSet.pair β (zfNat 1) ∉ T → ZFSet.pair p z ∈ B)
  have hAns {p q s} (hq : ZFSet.pair q p ∈ le) (h : Ans p s) : Ans q s := fun β hβ z hz hβz ↦
    ⟨fun h' ↦ hAm p q z hq ((h β hβ z hz hβz).1 h'),
      fun h' ↦ hBm p q z hq ((h β hβ z hz hβz).2 h')⟩
  have key (α : ZFSet.{u}) : α ∈ θ → ∀ s : Finset ZFSet.{u}, (∀ β ∈ s, β = α ∨ β ∈ α) →
      ∀ F : Finset ZFSet.{u}, (∀ c ∈ F, c ∈ C) →
        ∃ p ∈ P, (∀ c ∈ F, ZFSet.pair p c ∈ le) ∧ Ans p s := by
    induction α using ZFSet.inductionOn with
    | h α ih =>
      intro hα s hs F hF
      -- answers with smaller indices
      have hlow (s : Finset ZFSet.{u}) (hs : ∀ β ∈ s, β ∈ α) (F : Finset ZFSet.{u})
          (hF : ∀ c ∈ F, c ∈ C) : ∃ p ∈ P, (∀ c ∈ F, ZFSet.pair p c ∈ le) ∧ Ans p s := by
        rcases s.eq_empty_or_nonempty with rfl | hne
        · obtain ⟨p, hp, h⟩ := hc F hF
          exact ⟨p, hp, h, by simp [Ans]⟩
        · obtain ⟨β, hβ, hmax⟩ := s.exists_max_image ZFSet.rank hne
          have hβθ := hθo.isTransitive.mem_trans (hs β hβ) hα
          refine ih β (hs β hβ) hβθ s (fun γ hγ ↦ ?_) F hF
          have hγθ := hθo.isTransitive.mem_trans (hs γ hγ) hα
          rcases (hθo.mem hγθ).mem_trichotomous (hθo.mem hβθ) with h | h | h
          · exact .inr h
          · exact .inl h
          · exact ((hmax γ hγ).not_gt (ZFSet.rank_lt_of_mem h)).elim
      by_cases hG : ZFSet.pair α (zfNat 1) ∈ T
      · obtain ⟨s', hs', hms⟩ := CccPrecaliber.exists_finite_mem hθ s fun β hβ ↦
          (hs β hβ).elim (· ▸ hα) fun h ↦ hθo.isTransitive.mem_trans h hα
        obtain ⟨F', hF', hmF⟩ := CccPrecaliber.exists_finite_mem hC F hF
        obtain ⟨p, hp, h1, h2⟩ := (hTG hα).mp hG s' hs' (fun β hβ ↦ hs β ((hms β).mp hβ)) F' hF'
        refine ⟨p, hp, fun c hc ↦ h1 c ((hmF c).mpr hc), fun β hβ z hz hβz ↦ ?_⟩
        have h3 : (β = α ∨ ZFSet.pair β (zfNat 1) ∈ restrict T α) ↔
            ZFSet.pair β (zfNat 1) ∈ T := by
          rw [pair_mem_restrict]
          refine ⟨fun h ↦ h.elim (· ▸ hG) And.left, fun h ↦ (hs β hβ).imp_right fun h' ↦ ⟨h, h'⟩⟩
        have h4 := h2 β ((hms β).mpr hβ) z hz hβz
        rwa [h3] at h4
      · -- the positive answer is inconsistent, so that all lower bounds allow the negative one
        obtain ⟨s', hs', hsα, F', hF', hno⟩ : ∃ s' ∈ b3FinSubsetsIn N θ,
            (∀ β ∈ s', β = α ∨ β ∈ α) ∧ ∃ c ∈ b3FinSubsetsIn N C, ¬ ∃ p ∈ P,
              (∀ k ∈ c, ZFSet.pair p k ∈ le) ∧ ∀ β ∈ s', ∀ z ∈ Z, ZFSet.pair β z ∈ e →
                ((β = α ∨ ZFSet.pair β (zfNat 1) ∈ restrict T α) → ZFSet.pair p z ∈ A) ∧
                  (¬ (β = α ∨ ZFSet.pair β (zfNat 1) ∈ restrict T α) → ZFSet.pair p z ∈ B) := by
          have h := mt (hTG hα).mpr hG
          simp only [G, not_forall] at h
          obtain ⟨s', hs', h1, c, hc, h⟩ := h
          exact ⟨s', hs', h1, c, hc, h⟩
        have hsf := CohenSymmetry.finite_out ((mem_b3FinSubsetsIn hθ).mp hs').2.2
        have hFf := CohenSymmetry.finite_out ((mem_b3FinSubsetsIn hC).mp hF').2.2
        obtain ⟨p, hp, hpF, hpA⟩ := hlow ((s ∪ hsf.toFinset).filter (· ∈ α))
          (fun β hβ ↦ (Finset.mem_filter.mp hβ).2) (F ∪ hFf.toFinset) fun c hc ↦ by
            rcases Finset.mem_union.mp hc with h | h
            · exact hF c h
            · exact ((mem_b3FinSubsetsIn hC).mp hF').2.1 (hFf.mem_toFinset.mp h)
        obtain ⟨z, hz, hαz⟩ : ∃ z ∈ Z, ZFSet.pair α z ∈ e :=
          ⟨_, apply_mem_codomain hef hα, pair_apply_mem hei ((dom_eq_of_isFunc hef).symm ▸ hα)⟩
        obtain ⟨q, hq, hqp, h⟩ := hd p hp z hz
        have hqF (c) (hc : c ∈ F ∪ hFf.toFinset) : ZFSet.pair q c ∈ le := htr q p c hqp (hpF c hc)
        have hqA := hAns hqp hpA
        have hαuniq {z'} (h' : ZFSet.pair α z' ∈ e) : z' = z := hei.2 _ _ _ h' hαz
        rcases h with h | h
        · refine (hno ⟨q, hq, fun k hk ↦ hqF k (Finset.mem_union_right _
            (hFf.mem_toFinset.mpr hk)), fun β hβ z' hz' hβz ↦ ?_⟩).elim
          rcases hsα β hβ with rfl | hβα
          · exact ⟨fun _ ↦ hαuniq hβz ▸ h, fun h' ↦ (h' (.inl rfl)).elim⟩
          · have h3 : (β = α ∨ ZFSet.pair β (zfNat 1) ∈ restrict T α) ↔
                ZFSet.pair β (zfNat 1) ∈ T := by
              rw [pair_mem_restrict]
              exact ⟨fun h ↦ h.elim (fun h ↦ (ZFSet.mem_irrefl _ (h ▸ hβα)).elim) And.left,
                fun h ↦ .inr ⟨h, hβα⟩⟩
            rw [h3]
            exact hqA β (Finset.mem_filter.mpr ⟨Finset.mem_union_right _
              (hsf.mem_toFinset.mpr hβ), hβα⟩) z' hz' hβz
        · refine ⟨q, hq, fun c hc ↦ hqF c (Finset.mem_union_left _ hc), fun β hβ z' hz' hβz ↦ ?_⟩
          rcases hs β hβ with rfl | hβα
          · exact ⟨fun h' ↦ (hG h').elim, fun _ ↦ hαuniq hβz ▸ h⟩
          · exact hqA β (Finset.mem_filter.mpr ⟨Finset.mem_union_left _ hβ, hβα⟩) z' hz' hβz
  -- one index for each question
  let R := ZFSet.sep (fun z ↦ ∃ α ∈ θ, ZFSet.pair α z ∈ e ∧ ZFSet.pair α (zfNat.{u} 1) ∈ T ∧
    ∀ β ∈ α, ZFSet.pair β z ∉ e) Z
  have hR : R ∈ N := sep_mem' hZ (by definable_terms)
  -- the first index of a question
  have hfirst (z : ZFSet.{u}) (hz : z ∈ Z) : ∃ α ∈ θ, ZFSet.pair α z ∈ e ∧
      ∀ β ∈ α, ZFSet.pair β z ∉ e := by
    obtain ⟨α, hα, hαz⟩ := hes z hz
    clear hα
    induction α using ZFSet.inductionOn with
    | h α ih =>
      by_cases h : ∃ β ∈ α, ZFSet.pair β z ∈ e
      · obtain ⟨β, hβ, h⟩ := h
        exact ih β hβ h
      · push Not at h
        exact ⟨α, (ZFSet.pair_mem_prod.mp (hef.1 hαz)).1, hαz, h⟩
  choose! ι hιθ hιe hιm using hfirst
  have hRT {z : ZFSet.{u}} (hz : z ∈ Z) : z ∈ R ↔ ZFSet.pair (ι z) (zfNat 1) ∈ T := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, α, hα, h1, h2, h3⟩ ↦ ?_, fun h ↦ ⟨hz, ι z, hιθ z hz,
      hιe z hz, h, hιm z hz⟩⟩
    rcases (hθo.mem hα).mem_trichotomous (hθo.mem (hιθ z hz)) with h | h | h
    exacts [(hιm z hz α h h1).elim, h ▸ h2, (h3 _ h (hιe z hz)).elim]
  refine ⟨R, hR, ZFSet.sep_subset, fun F hF E hE ↦ ?_⟩
  rcases E.eq_empty_or_nonempty with rfl | hne
  · obtain ⟨p, hp, h⟩ := hc F hF
    exact ⟨p, hp, h, by simp⟩
  obtain ⟨z₀, hz₀, hmax⟩ := E.exists_max_image (fun z ↦ (ι z).rank) hne
  obtain ⟨p, hp, h1, h2⟩ := key (ι z₀) (hιθ z₀ (hE z₀ hz₀)) (E.image ι) (fun β hβ ↦ by
    obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp hβ
    rcases (hθo.mem (hιθ z (hE z hz))).mem_trichotomous (hθo.mem (hιθ z₀ (hE z₀ hz₀)))
      with h | h | h
    exacts [.inr h, .inl h, ((hmax z hz).not_gt (ZFSet.rank_lt_of_mem h)).elim]) F hF
  refine ⟨p, hp, h1, fun z hz ↦ ?_⟩
  rw [hRT (hE z hz)]
  exact h2 (ι z) (Finset.mem_image_of_mem ι hz) z (hE z hz) (hιe z (hE z hz))

end TopologyByExample.Forcing.PnRows
