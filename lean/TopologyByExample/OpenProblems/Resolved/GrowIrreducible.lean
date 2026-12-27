/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GrowBasic
import Mathlib.Tactic

/-!
# Irreducible maps

A continuous map of a compact set onto another set has a restriction to a compact subset which is
still onto and for which images of nonempty open sets have interior points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter Function Order

namespace TopologyByExample.OpenProblems.Resolved.CpGrow

/-- A restriction for which images of open sets have interior points. -/
theorem exists_semi {Z Z' : Type*} [TopologicalSpace Z] [T2Space Z] [TopologicalSpace Z']
    [T2Space Z'] {K : Set Z'} (hK : IsCompact K) {T : Set Z} {f : Z' → Z} (hf : Continuous f)
    (hKT : f '' K = T) : ∃ K' ⊆ K, IsCompact K' ∧ Semi K' T f := by
  let P : Set (Set Z') := {C | IsClosed C ∧ C ⊆ K ∧ f '' C = T}
  obtain ⟨K', hK'K, hK'⟩ := zorn_superset_nonempty P (fun c hcP hc hne ↦ by
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun C hC ↦ (hcP hC).1,
      (sInter_subset_of_mem hne.some_mem).trans (hcP hne.some_mem).2.1, ?_⟩,
      fun C hC ↦ sInter_subset_of_mem hC⟩
    refine Subset.antisymm ?_ fun u hu ↦ ?_
    · rintro _ ⟨y, hy, rfl⟩
      rw [← hKT]
      exact ⟨y, (hcP hne.some_mem).2.1 (hy _ hne.some_mem), rfl⟩
    · have := hne.to_subtype
      obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        (fun C : c ↦ C.val ∩ f ⁻¹' {u})
        (fun C D ↦ by
          rcases hc.total C.property D.property with h | h
          · exact ⟨C, Subset.rfl, inter_subset_inter_left _ h⟩
          · exact ⟨D, inter_subset_inter_left _ h, Subset.rfl⟩)
        (fun C ↦ by
          obtain ⟨y, hy, hyu⟩ := (hcP C.property).2.2.symm ▸ hu
          exact ⟨y, hy, hyu⟩)
        (fun C ↦ (hK.of_isClosed_subset (hcP C.property).1 (hcP C.property).2.1).inter_right
          (isClosed_singleton.preimage hf))
        (fun C ↦ (hcP C.property).1.inter (isClosed_singleton.preimage hf))
      have h1 := mem_iInter.1 hy
      exact ⟨y, fun C hC ↦ (h1 ⟨C, hC⟩).1, (h1 ⟨_, hne.some_mem⟩).2⟩) K
    ⟨hK.isClosed, Subset.rfl, hKT⟩
  have hc : IsCompact K' := hK.of_isClosed_subset hK'.prop.1 hK'K
  refine ⟨K', hK'K, hc, fun y hy ↦ hK'.prop.2.2 ▸ mem_image_of_mem f hy,
    fun u hu ↦ (hK'.prop.2.2.symm ▸ hu : u ∈ f '' K'), fun O hO hne ↦ ?_⟩
  have h2 : IsCompact (f '' (K' \ O)) := (hc.diff hO).image hf
  refine ⟨(f '' (K' \ O))ᶜ, h2.isClosed.isOpen_compl, ?_, fun u hu ↦ ?_⟩
  · by_contra hcon
    have h3 : f '' (K' \ O) = T := by
      refine Subset.antisymm ?_ fun u hu ↦ ?_
      · rw [← hK'.prop.2.2]; exact image_mono sdiff_subset
      · by_contra h
        exact hcon ⟨u, hu, h⟩
    obtain ⟨y, hy, hyO⟩ := hne
    exact (hK'.le_of_le ⟨hK'.prop.1.sdiff hO, sdiff_subset.trans hK'K, h3⟩ sdiff_subset hy).2 hyO
  · obtain ⟨y, hy, rfl⟩ := hK'.prop.2.2.symm ▸ hu.1
    refine ⟨y, ⟨hy, ?_⟩, rfl⟩
    by_contra h
    exact hu.2 ⟨y, ⟨hy, h⟩, rfl⟩

/-- Finitely many nonempty relatively open subsets of a set without isolated points contain disjoint
ones. -/
theorem exists_disjoint {Z : Type*} [TopologicalSpace Z] [T2Space Z] {T : Set Z} (hT : Perf T)
    {k : ℕ} {V : Fin k → Set Z} (hV : ∀ j, IsOpen (V j) ∧ (T ∩ V j).Nonempty) :
    ∃ W : Fin k → Set Z, (∀ j, IsOpen (W j) ∧ W j ⊆ V j ∧ (T ∩ W j).Nonempty) ∧
      ∀ i j, i ≠ j → Disjoint (W i) (W j) := by
  classical
  have h1 : ∀ J : Finset (Fin k), ∃ x : Fin k → Z, (∀ j ∈ J, x j ∈ T ∩ V j) ∧
      Set.InjOn x (J : Set (Fin k)) := by
    intro J
    induction J using Finset.induction_on with
    | empty =>
      rcases isEmpty_or_nonempty (Fin k) with h | ⟨⟨j⟩⟩
      · exact ⟨fun j ↦ (h.false j).elim, by simp, by simp⟩
      · exact ⟨fun _ ↦ (hV j).2.some, by simp, by simp⟩
    | insert j J hj ih =>
      obtain ⟨x, h1, h2⟩ := ih
      obtain ⟨y, hy, hyx⟩ := hT _ (hV j).1 (hV j).2 (x '' J) (J.finite_toSet.image x)
      have hu (i) (hi : i ∈ J) : update x j y i = x i :=
        update_of_ne (by rintro rfl; exact hj hi) _ _
      refine ⟨update x j y, fun i hi ↦ ?_, ?_⟩
      · rcases Finset.mem_insert.1 hi with rfl | hi
        · rwa [update_self]
        · rw [hu i hi]; exact h1 i hi
      · rw [Finset.coe_insert, injOn_insert (by simpa using hj)]
        refine ⟨fun a ha b hb hab ↦ h2 ha hb ?_, ?_⟩
        · rwa [hu a ha, hu b hb] at hab
        · rintro ⟨i, hi, hiy⟩
          rw [update_self, hu i hi] at hiy
          exact hyx ⟨i, hi, hiy⟩
  obtain ⟨x, hx, hinj⟩ := h1 Finset.univ
  have hinj' : Injective x := fun a b hab ↦ hinj (by simp) (by simp) hab
  obtain ⟨U, hU, hd⟩ := (finite_range x).t2_separation
  exact ⟨fun j ↦ V j ∩ U (x j), fun j ↦ ⟨(hV j).1.inter (hU _).2, inter_subset_left, x j,
    (hx j (Finset.mem_univ j)).1, (hx j (Finset.mem_univ j)).2, (hU _).1⟩,
    fun i j hij ↦ (hd (mem_range_self i) (mem_range_self j) (hinj'.ne hij)).mono
      inter_subset_right inter_subset_right⟩

end TopologyByExample.OpenProblems.Resolved.CpGrow
