/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointSets
public import TopologyByExample.Spaces.IdealPointDouble

/-!
# Tall ideals and anticompactness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

namespace System

variable {D : Type} (I : System D)

theorem preimage_insert (B : Set D) : I.point ⁻¹' insert I.star (I.point '' B) = B := by
  ext d
  simp only [mem_preimage, mem_insert_iff, I.point_ne, false_or, I.injective.mem_set_image]

theorem anticompact_iff : AnticompactSpace I.Domain ↔ I.Tall := by
  rw [I.tall_iff]
  constructor
  · intro h B hb
    let K := insert I.star (I.point '' B)
    have hk : IsCompact K := (I.compact_at_star (mem_insert _ _)).mpr (by
      rwa [I.preimage_insert])
    rw [← I.preimage_insert B]
    exact (h.finite_of_isCompact K hk).preimage I.injective.injOn
  intro h
  refine ⟨fun K hk ↦ ?_⟩
  have hf := h _ (I.compact_orthogonal hk)
  apply ((hf.image I.point).insert I.star).subset
  rintro (_ | d) hd
  · exact Or.inl rfl
  exact Or.inr ⟨d, hd, rfl⟩

/-- A proper tall ideal cannot be Fréchet. -/
theorem not_frechet_of_tall (h : I.Tall) (hp : ¬I.Small univ) :
    ¬FrechetUrysohnSpace I.Domain := by
  intro hf
  exact hp (((I.frechet_iff.mp hf) univ).mpr fun B hb ↦
    (I.tall_iff.mp h B hb).subset inter_subset_right)

theorem not_compact_of_not_frechet (h : ¬FrechetUrysohnSpace I.Domain) :
    ¬CompactSpace I.Domain := by
  intro hc
  apply h
  apply I.frechet_iff.mpr
  intro A
  refine ⟨I.small_second, fun ha ↦ ?_⟩
  have hf : A.Finite := by
    simpa using ha univ (fun B hb ↦ (I.compact_iff.mp hc B hb).subset inter_subset_right)
  clear ha
  induction A, hf using Set.Finite.induction_on with
  | empty => exact I.empty
  | @insert a A _ _ ih =>
    rw [insert_eq]
    exact I.union (I.single a) ih

end System

end TopologyByExample.IdealPoint
