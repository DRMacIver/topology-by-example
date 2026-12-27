/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsEdges
public import TopologyByExample.Theorems.FiniteLevelsTrim

/-!
# A common pair defeating countably many refinements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

open Cardinal

/-- Above ℵ₁ a map with countable values misses a pair in both directions. -/
theorem free_two {D : Type} (h : aleph 1 < #D) (B : D → Set D)
    (hc : ∀ i, (B i).Countable) :
    ∃ i j : D, i ≠ j ∧ j ∉ B i ∧ i ∉ B j := by
  obtain ⟨f⟩ : Nonempty (OmegaOne ↪ D) := OrdinalCardinalities.omegaOne.trans_le h.le
  let S := ⋃ i, insert (f i) (B (f i))
  have hs : #S ≤ aleph 1 := by
    apply (mk_iUnion_le _).trans
    exact mul_le_of_le (aleph0_le_aleph _) OrdinalCardinalities.omegaOne.le
      (ciSup_le' fun i ↦ (le_aleph0_iff_set_countable.mpr
        ((hc (f i)).insert _)).trans (aleph0_le_aleph _))
  obtain ⟨j, _, hj⟩ := not_subset.mp fun he ↦
    h.not_ge ((mk_univ.symm.le.trans (mk_le_mk_of_subset he)).trans hs)
  obtain ⟨i, _, hi⟩ := not_subset.mp fun he ↦ not_countable_univ
    (((hc j).preimage f.injective).mono he)
  refine ⟨f i, j, fun e ↦ hj (mem_iUnion.mpr ⟨i, .inl e.symm⟩),
    fun hji ↦ hj (mem_iUnion.mpr ⟨i, .inr hji⟩), hi⟩

namespace Edges

variable {D X : Type} [TopologicalSpace X] (E : Edges D X)

include E in
theorem not_subpara (h : aleph 1 < #D) : ¬SubparacompactSpace X := by
  intro hs
  let U (i : D) := (E.v '' {i}ᶜ)ᶜ
  have ho (i) : IsOpen (U i) := (E.closed _).isOpen_compl
  have hv (i j) : E.v i ∈ U j ↔ i = j := by
    simp [U, E.inj.mem_set_image]
  have hc : ⋃₀ range U = Set.univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ range E.v
    · obtain ⟨i, rfl⟩ := hx
      exact mem_sUnion.mpr ⟨_, mem_range_self i, (hv i i).mpr rfl⟩
    have : Nonempty D := mk_ne_zero_iff.mp (ne_of_gt ((aleph_pos 1).trans h))
    obtain ⟨i⟩ := this
    exact mem_sUnion.mpr ⟨_, mem_range_self i, fun ⟨d, _, hd⟩ ↦ hx ⟨d, hd⟩⟩
  obtain ⟨R, hr, ha⟩ := hs.refineCover (range U) (by rintro _ ⟨i, rfl⟩; exact ho i) hc
  choose W hw ht using fun i n ↦ mem_sUnion.mp
    (show E.v i ∈ ⋃₀ R n by rw [(hr n).cover]; trivial)
  let B (i : D) := ⋃ n, {j | E.pair i j ∉ W i n}
  obtain ⟨i, j, hne, hi, hj⟩ := free_two h B (fun i ↦ countable_iUnion fun n ↦
    (E.near i _ ((hr n).isOpen _ (hw i n)) (ht i n)).countable)
  obtain ⟨n, hn⟩ := ha (E.pair i j)
  have he : W i n = W j n := hn
    ⟨hw i n, of_not_not fun h ↦ hi (mem_iUnion.mpr ⟨n, h⟩)⟩
    ⟨hw j n, by rw [E.symm]; exact of_not_not fun h ↦ hj (mem_iUnion.mpr ⟨n, h⟩)⟩
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := (hr n).refines _ (hw i n)
  exact hne (((hv i k).mp (hk (ht i n))).trans ((hv j k).mp
    (hk (he.symm ▸ ht j n))).symm)

end Edges

end TopologyByExample.FiniteLevels
