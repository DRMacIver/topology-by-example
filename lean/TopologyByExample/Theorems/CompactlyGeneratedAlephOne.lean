/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.Theorems.AlephOneSequences
import all TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Compact generation and pseudoradiality at ℵ₁

Thin a sequence in a compact domain by deciding its image at each point of the
codomain. This gives a common cluster point in the domain whose image is a
subsequential limit. Countable intersections of closed neighbourhoods can then
be used to test radial closedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.SequenceLimits

open CardinalCharacteristics RadialMore

variable {X K : Type*} [TopologicalSpace X] [TopologicalSpace K] [CompactSpace K]

private theorem countable_meet (hsize : Cardinal.mk X = Cardinal.aleph 1)
    {A : Set X} (ha : ChainClosed A) {f : K → X} (hf : Continuous f)
    {t : K} (ht : t ∈ closure (f ⁻¹' A)) (C : ℕ → Set K)
    (hn : ∀ n, C n ∈ 𝓝 t) (hc : ∀ n, IsClosed (C n)) :
    ∃ z : K, f z ∈ A ∧ ∀ n, z ∈ C n := by
  choose u hu huA using fun n : ℕ ↦ mem_closure_iff_nhds.mp ht (⋂ i ∈ Iic n, C i)
    ((biInter_mem (finite_Iic n)).mpr fun i _ ↦ hn i)
  obtain ⟨S, hS, hdec⟩ := decide_points (f ∘ u) hsize
  obtain ⟨z, -, hz⟩ := meet (fun a ↦ omitted_open u (S a))
    (fun _ _ h ↦ omitted_mono _ (hS h)) (compact_wayBelow isCompact_univ)
    (fun a ↦ by
      obtain ⟨y, hy⟩ := omitted_proper u (S a)
      exact ⟨y, mem_univ y, hy⟩)
  obtain ⟨a, hd⟩ := hdec (f z)
  have hno : z ∉ omitted u (S a) := fun h ↦ hz (mem_iUnion.mpr ⟨a, h⟩)
  have hno' : f z ∉ omitted (f ∘ u) (S a) := by
    rintro ⟨U, ho, hx, hs⟩
    exact hno ⟨_, ho.preimage hf, hx, hs⟩
  obtain ⟨φ, -, hφ⟩ := subsequence_at_decided hd hno'
  refine ⟨z, ha.mem (fun n ↦ huA (φ n)) hφ, fun n ↦ ?_⟩
  by_contra h
  refine hno ⟨_, (hc n).isOpen_compl, h, almostSubset_iff.mpr ((finite_Iio n).subset ?_)⟩
  intro m hm
  change m < n
  exact lt_of_not_ge fun hle ↦ hm.2 (fun h' ↦ h' (mem_iInter₂.mp (hu m) n hle))

/-- Compactly generated spaces of cardinality ℵ₁ are pseudoradial. -/
theorem pseudo_of_compactlyGenerated [CompactlyGeneratedSpace X]
    (hsize : Cardinal.mk X = Cardinal.aleph 1) : Pseudo X := by
  classical
  refine ⟨fun A ha ↦ CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦
    isClosed_of_closure_subset fun t ht ↦ ?_⟩
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ X) := Cardinal.lift_mk_eq'.mp (by
    rw [OrdinalCardinalities.omegaOne, hsize, Cardinal.lift_aleph, Cardinal.lift_aleph,
      Ordinal.lift_one, Ordinal.lift_one])
  have test (i : OmegaOne) : ∃ C ∈ 𝓝 t, IsClosed C ∧
      ∀ U : Set X, IsOpen U → f t ∈ U → e i ∉ U → ∀ z ∈ C, f z ≠ e i := by
    by_cases h : ∃ U : Set X, IsOpen U ∧ f t ∈ U ∧ e i ∉ U
    · obtain ⟨U, ho, hx, hy⟩ := h
      obtain ⟨C, hn, hc, hs⟩ := exists_mem_nhds_isClosed_subset ((ho.preimage hf).mem_nhds hx)
      exact ⟨C, hn, hc, fun _ _ _ _ z hz he ↦ hy (he ▸ (hs hz : f z ∈ U))⟩
    exact ⟨univ, univ_mem, isClosed_univ, fun U ho hx hy ↦ (h ⟨U, ho, hx, hy⟩).elim⟩
  choose C hn hc hs using test
  have point (a : OmegaOne) : ∃ z, f z ∈ A ∧ ∀ i ≤ a, z ∈ C i := by
    obtain ⟨g, hg⟩ := (OmegaOne.countable_Iic a).exists_eq_range ⟨a, mem_Iic.mpr le_rfl⟩
    obtain ⟨z, hz, hz'⟩ := countable_meet hsize ha hf ht (C ∘ g)
      (fun n ↦ hn _) (fun n ↦ hc _)
    refine ⟨z, hz, fun i hi ↦ ?_⟩
    obtain ⟨n, rfl⟩ := (show i ∈ range g from hg ▸ (hi : i ∈ Iic a))
    exact hz' n
  choose u hu hu' using point
  refine ha.mem (f := f ∘ u) hu (tendsto_nhds.mpr fun U ho hx ↦ ?_)
  have hcov : (f ⁻¹' U)ᶜ ⊆ ⋃ i, (C i)ᶜ := by
    intro z hz
    obtain ⟨i, hi⟩ := e.surjective (f z)
    exact mem_iUnion.mpr ⟨i, fun h ↦ hs i U ho hx (hi ▸ hz) z h hi.symm⟩
  obtain ⟨F, hF⟩ := (ho.preimage hf).isClosed_compl.isCompact.elim_finite_subcover
    (fun i ↦ (C i)ᶜ) (fun i ↦ (hc i).isOpen_compl) hcov
  obtain ⟨b, hb⟩ := F.finite_toSet.bddAbove
  apply (eventually_ge_atTop b).mono
  intro a hab
  by_contra h
  obtain ⟨i, hi, hmiss⟩ := mem_iUnion₂.mp (hF (show u a ∈ (f ⁻¹' U)ᶜ from h))
  exact hmiss (hu' a i ((hb hi).trans hab))

end TopologyByExample.SequenceLimits
