/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.ContinuousBounds
import Mathlib.Tactic

/-!
# Cofinal sets with uniform control

At a limit of uncountable cofinality, pass to a cofinal set
of predecessors of size less than one coordinate cardinal, with
all of the guessing sets there below that same cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

open Set Filter
open Cardinal hiding univ

namespace ScaleConstruction

/-- The guessing sets indexed by ordinals. -/
structure Guide where
  /-- Sets which control comparison with a predecessor. -/
  F : Ordinal.{0} → Set Ordinal.{0}
  small : ∀ β < lam.ord, #(F β) < lift.{1} μ
  cofinal : ∀ δ < lam.ord, ∃ A : Set Ordinal.{0}, A ⊆ Iio δ ∧
    (∀ γ < δ, ∃ β ∈ A, γ ≤ β) ∧ ∀ β ∈ A, ∀ γ ∈ A, γ < β → γ ∈ F β

theorem guide_of_principle (h : Forcing.Narrow.Principle) : Nonempty Guide := by
  classical
  obtain ⟨_, F, hs, hh⟩ := h
  let code (a : lam.ord.ToType) := (Ordinal.ToType.mk.symm a).val
  have lt (a b : lam.ord.ToType) : code a < code b ↔ a < b :=
    Ordinal.ToType.mk.symm.lt_iff_lt
  let index (α) (ha : α < lam.ord) : lam.ord.ToType := Ordinal.ToType.mk ⟨α, ha⟩
  have he (α) (ha : α < lam.ord) : code (index α ha) = α := by simp [code, index]
  let G (β : Ordinal.{0}) : Set Ordinal.{0} :=
    if hb : β < lam.ord then code '' F (index β hb) else ∅
  refine ⟨G, fun β hb ↦ ?_, fun δ hd ↦ ?_⟩
  · rw [show G β = code '' F (index β hb) from dite_eq_left hb]
    have hle : #(code '' F (index β hb)) ≤ lift.{1} #(F (index β hb)) := by
      simpa using! (mk_image_le_lift (f := code) (s := F (index β hb)))
    exact hle.trans_lt (lift_lt.mpr (hs (index β hb)))
  obtain ⟨A, hA, hc, hF⟩ := hh (index δ hd)
  refine ⟨code '' A, ?_, fun γ hγ ↦ ?_, ?_⟩
  · rintro _ ⟨a, ha, rfl⟩
    exact ((lt _ _).mpr (hA ha)).trans_eq (he δ hd)
  · obtain ⟨b, hb, h⟩ := hc (index γ (hγ.trans hd)) ((lt _ _).mp (by rwa [he, he]))
    refine ⟨_, mem_image_of_mem code hb, ?_⟩
    exact le_of_not_gt fun h' ↦ not_lt.mpr h ((lt _ _).mp (h'.trans_eq (he _ _).symm))
  rintro _ ⟨b, hb, rfl⟩ _ ⟨a, ha, rfl⟩ hab
  have h' := (Ordinal.ToType.mk.symm b).property
  rw [show G (code b) = code '' F (index (code b) h') from dite_eq_left h',
    show index (code b) h' = b by simp [code, index]]
  exact mem_image_of_mem code (hF b hb a ha ((lt _ _).mp hab))

/-- Thin one of the guessed sets to make the cardinal bounds uniform. -/
theorem Guide.thin (G : Guide) {δ : Ordinal.{0}} (hd : δ < lam.ord) (hh : High δ) :
    ∃ (m : ℕ) (B : Set Ordinal.{0}), B ⊆ Iio δ ∧ (∀ γ < δ, ∃ β ∈ B, γ < β) ∧
      #B < lift.{1} (κ m) ∧ ∀ β ∈ B, #(G.F β) < lift.{1} (κ m) ∧
        ∀ γ ∈ B, γ < β → γ ∈ G.F β := by
  obtain ⟨A, hA, hc, hF⟩ := G.cofinal δ hd
  obtain ⟨T, hsize, hT⟩ := layers hd
  let B (n : ℕ) := {β ∈ A | β ∈ Subtype.val '' T n ∧ #(G.F β) < lift.{1} (κ n)}
  have hcof : ∃ n, ∀ γ < δ, ∃ β ∈ B n, γ < β := by
    by_contra! h
    choose γ hγ h' using h
    obtain ⟨a, ha, hβ⟩ := hh.2 γ hγ
    obtain ⟨b, hb, hab⟩ := hc a ha
    obtain ⟨n, hn, hn'⟩ := ((hT ⟨b, hA hb⟩).and
      (eventual_size (G.small b (lt_trans (hA hb) hd)))).exists
    exact (hβ n).not_ge (hab.trans (h' n b ⟨hb, mem_image_of_mem Subtype.val hn, hn'⟩))
  obtain ⟨m, hm⟩ := hcof
  refine ⟨m, B m, fun _ h ↦ hA h.1, hm, ?_, fun β hb ↦
    ⟨hb.2.2, fun γ hγ ↦ hF β hb.1 γ hγ.1⟩⟩
  have hs : B m ⊆ Subtype.val '' T m := fun _ h ↦ h.2.1
  exact ((mk_le_mk_of_subset hs).trans mk_image_le).trans_lt (hsize m)

end ScaleConstruction

end TopologyByExample.OpenProblems.Resolved.NormalRanks
