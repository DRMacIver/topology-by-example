/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.GDelta.Basic

/-!
# Closed intersections in countably compact spaces

An open neighbourhood of a countable filtered intersection contains a member.
This gives outer bases and a countably compact form of the intersection theorem
for connected closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CountableIntersections

open Set Filter Topology

variable {X : Type*} [TopologicalSpace X] [CountablyCompactSpace X]
  {ι : Type*} [Countable ι] [Nonempty ι] {K : ι → Set X}

/-- An open neighbourhood of a countable downward directed intersection of closed sets
in a countably compact space already contains a member of the family. -/
theorem exists_subset (hd : Directed (· ⊇ ·) K) (hc : ∀ i, IsClosed (K i))
    {W : Set X} (hW : W ∈ 𝓝ˢ (⋂ i, K i)) : ∃ i, K i ⊆ W := by
  obtain ⟨U, ho, hU, hu⟩ := mem_nhdsSet_iff_exists.mp hW
  have hcov : Uᶜ ⊆ ⋃ i, (K i)ᶜ := by
    rw [← compl_iInter]
    exact compl_subset_compl.mpr hU
  have hdir : Directed (· ⊆ ·) fun i ↦ (K i)ᶜ := by
    intro i j
    obtain ⟨k, hi, hj⟩ := hd i j
    exact ⟨k, compl_subset_compl.mpr hi, compl_subset_compl.mpr hj⟩
  obtain ⟨i, hi⟩ := ho.isClosed_compl.isCountablyCompact.elim_directed_cover _
    (fun i ↦ (hc i).isOpen_compl) hcov hdir
  exact ⟨i, (compl_subset_compl.mp hi).trans hu⟩

/-- Open sets whose closures shrink successively form an outer base at their intersection. -/
theorem nhdsSet_basis {U : ℕ → Set X} (ho : ∀ n, IsOpen (U n))
    (hs : ∀ n, closure (U (n + 1)) ⊆ U n) :
    (𝓝ˢ (⋂ n, U n)).HasBasis (fun _ ↦ True) U := by
  have hm : Antitone (fun n ↦ closure (U n)) :=
    antitone_nat_of_succ_le (fun n ↦ (hs n).trans subset_closure)
  have hsub : (⋂ n, closure (U n)) ⊆ ⋂ n, U n := by
    exact subset_iInter fun n ↦ (iInter_subset _ (n + 1)).trans (hs n)
  refine ⟨fun W ↦ ⟨fun h ↦ ?_, ?_⟩⟩
  · obtain ⟨i, hi⟩ := exists_subset hm.directed_ge (fun _ ↦ isClosed_closure)
      (nhdsSet_mono hsub h)
    exact ⟨i, trivial, subset_closure.trans hi⟩
  · rintro ⟨i, -, hi⟩
    exact mem_of_superset ((ho i).mem_nhdsSet.mpr (iInter_subset _ i)) hi

variable [NormalSpace X]

/-- A closed Gδ subset of a countably compact normal space has a countable outer base. -/
theorem countable_outer_basis {F : Set X} (hc : IsClosed F) (hg : IsGδ F) :
    (𝓝ˢ F).IsCountablyGenerated := by
  obtain ⟨U, ho, heq⟩ := hg.eq_iInter_nat
  have hU (n : ℕ) : U n ∈ 𝓝ˢ F :=
    (ho n).mem_nhdsSet.mpr (heq.subset.trans (iInter_subset _ n))
  choose L hL hl hs using fun n ↦ exists_mem_nhdsSet_isClosed_subset (hU n) hc
  let B (n : ℕ) := ⋂ i ≤ n, L i
  have hd : Antitone B :=
    fun _ _ h ↦ biInter_mono (Iic_subset_Iic.mpr h) fun _ _ ↦ Subset.rfl
  have hsub : (⋂ n, B n) ⊆ F := by
    rw [heq]
    intro x hx
    exact mem_iInter.mpr fun n ↦ hs n (mem_iInter₂.mp (mem_iInter.mp hx n) n le_rfl)
  have hb : (𝓝ˢ F).HasBasis (fun _ ↦ True) B := by
    refine ⟨fun W ↦ ⟨fun hw ↦ ?_, ?_⟩⟩
    · obtain ⟨i, hi⟩ := exists_subset hd.directed_ge
        (fun _ ↦ isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ hl i) (nhdsSet_mono hsub hw)
      exact ⟨i, trivial, hi⟩
    · rintro ⟨i, -, hi⟩
      exact mem_of_superset ((biInter_mem (finite_le_nat _)).mpr fun j _ ↦ hL j) hi
  exact hb.isCountablyGenerated

/-- A countable downward directed intersection of closed preconnected sets in a normal
countably compact space is preconnected. -/
theorem preconnected (hd : Directed (· ⊇ ·) K) (hc : ∀ i, IsClosed (K i))
    (hp : ∀ i, IsPreconnected (K i)) : IsPreconnected (⋂ i, K i) := by
  apply (isPreconnected_iff_subset_of_fully_disjoint_closed (isClosed_iInter hc)).mpr
  intro A B hA hB hcov hdis
  obtain ⟨U, V, hU, hV, ha, hb, huv⟩ := normal_separation hA hB hdis
  obtain ⟨i, hi⟩ := exists_subset hd hc
    ((hU.union hV).mem_nhdsSet.mpr (hcov.trans (union_subset_union ha hb)))
  rcases isPreconnected_iff_subset_of_disjoint.mp (hp i) U V hU hV hi
    (by rw [huv.inter_eq, inter_empty]) with hu | hv
  · exact Or.inl fun _ hx ↦ (hcov hx).resolve_right fun h ↦
      huv.notMem_of_mem_left (hu (mem_iInter.mp hx i)) (hb h)
  · exact Or.inr fun _ hx ↦ (hcov hx).resolve_left fun h ↦
      huv.notMem_of_mem_left (ha h) (hv (mem_iInter.mp hx i))

/-- A countable downward directed intersection of closed connected sets in a normal
countably compact space is connected. -/
theorem connected (hd : Directed (· ⊇ ·) K) (hc : ∀ i, IsClosed (K i))
    (hp : ∀ i, IsConnected (K i)) : IsConnected (⋂ i, K i) := by
  refine ⟨?_, preconnected hd hc (fun i ↦ (hp i).isPreconnected)⟩
  by_contra hn
  obtain ⟨i, hi⟩ := exists_subset hd hc (isOpen_empty.mem_nhdsSet.mpr
    (Set.not_nonempty_iff_eq_empty.mp hn).subset)
  exact (hp i).nonempty.ne_empty (subset_empty_iff.mp hi)

end TopologyByExample.CountableIntersections
