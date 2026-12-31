/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointwiseCountableType
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# Compact subgroups of countable outer character

In a group of pointwise countable type,
shrink a sequence of identity neighbourhoods towards a compact set. Closed
symmetric shrinkings ensure that their intersection is a subgroup and that
they form an outer base at that subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


public section

open Set Filter Topology
open scoped Pointwise

namespace TopologyByExample.Alpha.CompactGroup

variable {G : Type*} [TopologicalSpace G] [Group G]

private theorem compact_target (h : PointwiseCountableType G) :
    ∃ C : Set G, IsCompact C ∧ ∃ U : ℕ → Set G, (∀ n, U n ∈ 𝓝 (1 : G)) ∧
      ∀ V, IsOpen V → C ⊆ V → ∃ n, U n ⊆ V := by
  obtain ⟨C, hx, hc, hb⟩ := h 1
  obtain ⟨U, hu⟩ := (𝓝ˢ C).exists_antitone_basis
  refine ⟨C, hc, U, fun n ↦ mem_nhdsSet_iff_forall.mp (hu.mem n) 1 hx, ?_⟩
  intro V hv hcv
  exact hu.mem_iff.mp (hv.mem_nhdsSet.mpr hcv)

variable [IsTopologicalGroup G]

private theorem shrink (U : ℕ → Set G) (hu : ∀ n, U n ∈ 𝓝 (1 : G)) :
    ∃ V : ℕ → Set G, (∀ n, V n ∈ 𝓝 1) ∧ (∀ n, IsClosed (V n)) ∧
      (∀ n, (V n)⁻¹ = V n) ∧ (∀ n, V (n + 1) * V (n + 1) ⊆ V n) ∧
      (∀ n, V (n + 1) ⊆ U n) ∧ Antitone V := by
  let N := {W : Set G // W ∈ 𝓝 (1 : G) ∧ IsClosed W ∧ W⁻¹ = W}
  have step (n : ℕ) (W : N) : ∃ Z : N, Z.val * Z.val ⊆ W.val ∩ U n := by
    obtain ⟨Z, hz, hc, hi, hs⟩ :=
      exists_closed_nhds_one_inv_eq_mul_subset (inter_mem W.property.1 (hu n))
    exact ⟨⟨Z, hz, hc, hi⟩, hs⟩
  choose next hn using step
  let T : ℕ → N := Nat.rec ⟨univ, univ_mem, isClosed_univ, by simp⟩ next
  let V (n : ℕ) := (T n).val
  have hs (n) : V (n + 1) * V (n + 1) ⊆ V n ∩ U n := hn n (T n)
  have he (n) : V (n + 1) ⊆ V n ∩ U n :=
    (subset_mul_left _ (mem_of_mem_nhds (T (n + 1)).property.1)).trans (hs n)
  exact ⟨V, fun n ↦ (T n).property.1, fun n ↦ (T n).property.2.1,
    fun n ↦ (T n).property.2.2, fun n ↦ (hs n).trans inter_subset_left,
    fun n ↦ (he n).trans inter_subset_right,
    antitone_nat_of_succ_le fun n ↦ (he n).trans inter_subset_left⟩

/-- A group of pointwise countable type
has a compact subgroup with countable outer character. -/
theorem compact_subgroup (h : PointwiseCountableType G) :
    ∃ K : Subgroup G, IsCompact (K : Set G) ∧ (𝓝ˢ (K : Set G)).IsCountablyGenerated := by
  obtain ⟨C, hc, U, hu, hC⟩ := compact_target h
  obtain ⟨V, hv, hcl, hi, hm, hs, ha⟩ := shrink U hu
  let K : Subgroup G :=
    { carrier := ⋂ n, V n
      one_mem' := mem_iInter.mpr fun n ↦ mem_of_mem_nhds (hv n)
      mul_mem' := fun hx hy ↦ mem_iInter.mpr fun n ↦ hm n
        (mul_mem_mul (mem_iInter.mp hx _) (mem_iInter.mp hy _))
      inv_mem' := fun hx ↦ mem_iInter.mpr fun n ↦
        show _ ∈ (V n)⁻¹ from (hi n).symm ▸ mem_iInter.mp hx n }
  have hk (n : ℕ) : (K : Set G) ⊆ V n := iInter_subset V n
  have hkc : (K : Set G) ⊆ closure C := by
    rw [hc.closure_eq_nhdsKer, subset_nhdsKer_iff]
    intro W hw hcw
    obtain ⟨n, hn⟩ := hC W hw hcw
    exact (hk _).trans ((hs n).trans hn)
  refine ⟨K, hc.closure.of_isClosed_subset (isClosed_iInter hcl) hkc, ?_⟩
  suffices (𝓝ˢ (K : Set G)).HasBasis (fun _ ↦ True) V from this.isCountablyGenerated
  rw [hasBasis_iff]
  intro W
  constructor
  · intro hw
    obtain ⟨O, ho, hko, how⟩ := mem_nhdsSet_iff_exists.mp hw
    let B (n) := O ∪ (V n)ᶜ
    have hb (n) : IsOpen (B n) := ho.union (hcl n).isOpen_compl
    have hcb : C ⊆ ⋃ n, B n := by
      intro x _
      by_cases hx : x ∈ O
      · exact mem_iUnion.mpr ⟨0, .inl hx⟩
      have hx' : x ∉ ⋂ n, V n := fun hn ↦ hx (hko hn)
      obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hx')
      exact mem_iUnion.mpr ⟨n, .inr hn⟩
    have hmono : Monotone B :=
      fun _ _ h ↦ union_subset_union_right _ (compl_subset_compl.mpr (ha h))
    obtain ⟨m, hm⟩ := hc.elim_directed_cover B hb hcb hmono.directed_le
    obtain ⟨n, hn⟩ := hC _ (hb m) hm
    refine ⟨max m (n + 1), trivial, fun x hx ↦ how ?_⟩
    exact (hn (hs n (ha (le_max_right _ _) hx))).resolve_right
      (fun h ↦ h (ha (le_max_left _ _) hx))
  · rintro ⟨n, -, hn⟩
    have hkn : (K : Set G) ⊆ interior (V n) := by
      intro x hx
      apply mem_interior_iff_mem_nhds.mpr
      have hmem : (fun y : G ↦ x * y) '' V (n + 1) ∈ 𝓝 x := by
        simpa using (Homeomorph.mulLeft x).isOpenMap.image_mem_nhds (hv (n + 1))
      apply mem_of_superset hmem
      rintro _ ⟨y, hy, rfl⟩
      exact hm n (mul_mem_mul (hk _ hx) hy)
    exact mem_of_superset (isOpen_interior.mem_nhdsSet.mpr hkn) (interior_subset.trans hn)

end TopologyByExample.Alpha.CompactGroup
