/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HomologyPairs
public import Mathlib.Topology.Spectral.Prespectral

/-!
# First homology and compact open sets on lines with several origins

Written with Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

namespace TopologyByExample.LineWithOrigins

variable {J : Type*}

/-- Distinct origins give a quotient of order two of the first homology group. -/
theorem not_trivialFirstHomology [Nontrivial J] :
    ¬ TrivialFirstHomologySpace (LineWithOrigins J) := by
  classical
  obtain ⟨i, j, hij⟩ := exists_pair_ne J
  let k : J → ℤˣ := fun x ↦ if x = i then 1 else -1
  have hk : Function.Surjective k := by
    intro u
    obtain rfl | rfl := Int.units_eq_one_or u
    · exact ⟨i, ite_eq_left rfl⟩
    · exact ⟨j, ite_eq_right hij.symm⟩
  obtain ⟨x, f, hf⟩ := quotient_group k hk
  have : Nonempty (LineWithOrigins J) := ⟨x⟩
  have : PathPreconnectedSpace (LineWithOrigins J) := WithOrigins.pathPreconnectedSpace
  have : PathConnectedSpace (LineWithOrigins J) := PathPreconnectedSpace.pathConnectedSpace
  intro h
  have := h.out
  have : Subsingleton (Group.Abelianization (FundamentalGroup (LineWithOrigins J) x)) :=
    (hurewiczH1 x).injective.subsingleton
  obtain ⟨z, hz⟩ := hf (-1)
  have he : (-1 : ℤˣ) = 1 := by
    rw [← hz, ← Group.Abelianization.lift_apply_of f z, Subsingleton.elim
      (Group.Abelianization.of z) 1, map_one]
  exact (by decide : (-1 : ℤˣ) ≠ 1) he

/-- One open chart already rules out a compact open basis. -/
theorem not_prespectral [Nonempty J] : ¬ PrespectralSpace (LineWithOrigins J) := by
  intro h
  obtain ⟨j⟩ := ‹Nonempty J›
  have : PrespectralSpace ℝ :=
    (WithOrigins.isOpenEmbedding_chart (p := (0 : ℝ)) j).prespectralSpace
  obtain ⟨K, ⟨ho, hc⟩, hz, hK⟩ := PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
    (show (0 : ℝ) ∈ Set.Iio 1 from zero_lt_one) isOpen_Iio
  have he := (isClopen_iff.mp (show IsClopen K from ⟨hc.isClosed, ho⟩)).resolve_left
    (Set.ne_empty_iff_nonempty.mpr ⟨0, hz⟩)
  exact (lt_irrefl (1 : ℝ)) (hK (he.symm ▸ Set.mem_univ 1))

end TopologyByExample.LineWithOrigins
