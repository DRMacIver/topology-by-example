/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointOrthogonal

/-!
# The double orthogonal criterion for the Fréchet property

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.IdealPoint

namespace System

variable {D : Type} (I : System D)

/-- Membership in the second orthogonal. -/
def Second (A : Set D) : Prop := ∀ B, I.Orthogonal B → (A ∩ B).Finite

theorem small_second {A : Set D} (ha : I.Small A) : I.Second A :=
  fun B hb ↦ inter_comm B A ▸ hb A ha

/-- The Fréchet property is exactly equality with the second orthogonal. -/
theorem frechet_iff : FrechetUrysohnSpace I.Domain ↔ ∀ A, I.Small A ↔ I.Second A := by
  constructor
  · intro h A
    refine ⟨I.small_second, fun ht ↦ ?_⟩
    by_contra ha
    obtain ⟨u, hu, hl⟩ := mem_closure_iff_seq_limit.mp (I.accumulates.mpr ha)
    choose x hx he using fun n ↦ hu n
    rw [show u = I.point ∘ x from (funext he).symm] at hl
    obtain ⟨hi, ho⟩ := I.orthogonal_range hl
    exact hi ((ht _ ho).subset (subset_inter (range_subset_iff.mpr hx) Subset.rfl))
  intro h
  refine ⟨fun A p hp ↦ ?_⟩
  by_cases ha : p ∈ A
  · exact ⟨fun _ ↦ p, fun _ ↦ ha, tendsto_const_nhds⟩
  cases p with
  | some d =>
    obtain ⟨y, (rfl : y = I.point d), hy⟩ :=
      mem_closure_iff.mp hp _ (I.isOpen_point d) rfl
    exact (ha hy).elim
  | none =>
    let S := I.point ⁻¹' A
    have he : A ⊆ I.point '' S := by
      rintro (_ | d) hd
      · exact (ha hd).elim
      exact ⟨d, hd, rfl⟩
    have hn : ¬I.Second S := fun hs ↦
      I.accumulates.mp (closure_mono he hp) ((h S).mpr hs)
    unfold Second at hn
    push Not at hn
    obtain ⟨B, hb, hi⟩ := hn
    let u := (show (S ∩ B).Infinite from hi).natEmbedding
    let x (n : ℕ) : D := u n
    refine ⟨I.point ∘ x, fun n ↦ (u n).property.1,
      (I.tendsto_iff (Subtype.val_injective.comp u.injective)).mpr ?_⟩
    intro T ht
    exact (hb T ht).subset (inter_subset_inter_left _ (range_subset_iff.mpr
      fun n ↦ (u n).property.2))

end System

end TopologyByExample.IdealPoint
