/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.PPoint.Basic
import TopologyByExample.Forcing.Principles.SparseAgreement
import TopologyByExample.Forcing.Definability.PureNotions

/-!
# A sentence excluding P-points

Use the countable pseudointersection property. Express the two filter operations
by the existence of smaller members, so there is no need to bind a powerset.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.TransitiveModel Forcing.PureDelta0

private abbrev Z := ZFSet.{0}

private def Point (M : Set Z) (w U : Z) : Prop :=
  (∀ A ∈ U, A ⊆ w ∧ ∀ n ∈ w, ∃ k ∈ A, n ∈ k) ∧
  (∀ B ∈ M, B ⊆ w → ∀ A ∈ U, A ⊆ B → B ∈ U) ∧
  (∀ A ∈ U, ∀ B ∈ U, ∃ C ∈ U, C ⊆ A ∧ C ⊆ B) ∧
  (∀ A ∈ M, A ⊆ w → A ∈ U ∨ ∃ B ∈ U, ∀ k ∈ B, k ∉ A) ∧
  ∀ C ∈ M, C ⊆ U → HasInjectionIn M C w →
    ∃ Y ∈ U, ∀ A ∈ C, ∃ n ∈ w, ∀ k ∈ Y, n ∈ k → k ∈ A

private theorem point_def :
    PureFormula fun M (ρ : ℕ → Z) ↦ Point M (ρ 1) (ρ 0) := by
  have h₁ := (ball 0 ((subset 0 2).and (ball 2 (bex 1 (mem 1 0))))).toPureFormula
  have h₂ := PureFormula.all
    ((subset 0 2).imp (ball 1 ((subset 0 1).imp (mem 1 2)))).toPureFormula
  have h₃ := (ball 0 (ball 1 (bex 2 ((subset 0 2).and (subset 0 1))))).toPureFormula
  have h₄ := PureFormula.all
    ((subset 0 2).imp ((mem 0 1).or (bex 1 (ball 0 (mem 0 2).not)))).toPureFormula
  have h₅ := PureFormula.all ((subset 0 1).toPureFormula.imp
    ((PureFormula.hasInjectionIn 0 2).imp
      (bex 1 (ball 1 (bex 4 (ball 2 ((mem 1 0).imp (mem 0 2)))))).toPureFormula))
  exact h₁.and (h₂.and (h₃.and (h₄.and h₅)))

private theorem point_iff {M : Set Z} [TransitiveModel M] {U : Z} (hu : U ∈ M) :
    Point M ZFSet.omega U ↔ IsPPointIn M U := by
  constructor
  · rintro ⟨hi, hs, hc, hd, hp⟩
    refine ⟨hu, fun _ ha ↦ hi _ ha, fun _ _ ha hb hw hab ↦ hs _ hb hw _ ha hab,
      fun A B ha hb ↦ ?_, fun A ha hw ↦ ?_, fun _ hm hsub hct ↦ hp _ hm hsub hct⟩
    · obtain ⟨C, hC, h₁, h₂⟩ := hc A ha B hb
      exact hs _ (inter_mem (trans hu ha) (trans hu hb))
        (fun _ h ↦ (hi _ ha).1 (ZFSet.mem_inter.mp h).1) C hC
        fun _ h ↦ ZFSet.mem_inter.mpr ⟨h₁ h, h₂ h⟩
    · rcases hd A ha hw with h | ⟨B, hb, hd'⟩
      · exact Or.inl h
      exact Or.inr (hs _ (sdiff_mem omega_mem ha) (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1)
        B hb fun _ h ↦ ZFSet.mem_sdiff.mpr ⟨(hi _ hb).1 h, hd' _ h⟩)
  · intro h
    refine ⟨fun _ ha ↦ h.infinite ha, fun _ hb hw _ ha hab ↦ h.upward ha hb hw hab,
      fun A ha B hb ↦ ⟨_, h.inter ha hb, fun _ hx ↦ (ZFSet.mem_inter.mp hx).1,
        fun _ hx ↦ (ZFSet.mem_inter.mp hx).2⟩, fun _ ha hw ↦ ?_,
      fun _ hm hs hc ↦ h.pseudo hm hs hc⟩
    exact (h.dichotomy ha hw).imp_right fun hx ↦
      ⟨_, hx, fun _ hy ↦ (ZFSet.mem_sdiff.mp hy).2⟩

private def HasPoint (M : Set Z) : Prop :=
  ∃ w ∈ M, w = ZFSet.omega ∧ ∃ U ∈ M, Point M w U

/-- Nonexistence of internal P-points is expressible by a single closed sentence. -/
public theorem exists_noPoint_sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M],
      (Satisfies M φ ↔ ¬ ∃ U, IsPPointIn M U) := by
  have hd : PureFormula (fun M _ ↦ ¬ HasPoint M) :=
    (PureFormula.ex ((isOmega 0).toPureFormula.and (PureFormula.ex point_def))).not
  obtain ⟨φ, hφ⟩ := hd.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  refine (realize_closeAll (nonempty (M := M)) φ.freeBound φ (¬ HasPoint M)
    (hφ M trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)).trans (not_congr ?_)
  constructor
  · rintro ⟨_, _, rfl, U, hu, hp⟩
    exact ⟨U, (point_iff hu).mp hp⟩
  · rintro ⟨U, hu⟩
    exact ⟨_, omega_mem, rfl, U, hu.mem, (point_iff hu.mem).mpr hu⟩

end TopologyByExample.OpenProblems.Resolved.Silver
