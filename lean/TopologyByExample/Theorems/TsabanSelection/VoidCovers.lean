/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.LargeCovers
public import TopologyByExample.Theorems.TsabanSelection.BorelFamilies

/-!
# The impossible selection cases

A constant finite open cover cannot give a large output. On any infinite T₁ space
there is a large open cover whose members cannot contain two specified points
simultaneously. This excludes ω-outputs from large covers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.SelectionPrinciples

variable {X : Type} [TopologicalSpace X] [T1Space X]

private theorem finite_open_cover [Nontrivial X] :
    ∃ U ∈ openCovers X, U.Finite := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let U : Set (Set X) := {{a}ᶜ, {b}ᶜ}
  refine ⟨U, ⟨⟨⟨_, mem_insert _ _⟩, ?_, ?_⟩, ?_⟩, (finite_singleton _).insert _⟩
  · intro x
    by_cases h : x = a
    · exact ⟨_, mem_insert_of_mem _ (mem_singleton _), h ▸ hab⟩
    · exact ⟨_, mem_insert _ _, h⟩
  · rintro (h | h)
    · exact (show a ∈ ({a}ᶜ : Set X) from h ▸ mem_univ _) rfl
    · exact (show b ∈ ({b}ᶜ : Set X) from (mem_singleton_iff.mp h) ▸ mem_univ _) rfl
  · rintro _ (rfl | h)
    · exact isClosed_singleton.isOpen_compl
    rw [mem_singleton_iff.mp h]
    exact isClosed_singleton.isOpen_compl

/-- A finite open cover excludes large outputs for both finite and single selections. -/
theorem not_sFinite_open_large [Nontrivial X] :
    ¬SFinite (openCovers X) (largeCovers X) := by
  obtain ⟨U, hu, hf⟩ := finite_open_cover (X := X)
  intro h
  obtain ⟨F, hm, hc⟩ := h (fun _ ↦ U) fun _ ↦ hu
  obtain ⟨x⟩ := (hu.toIsCover.nonempty_type)
  exact hc.2 x ((hf.subset (iUnion_subset hm)).subset fun _ h ↦ h.1)

/-- The same finite cover excludes Borel ω-outputs from ordinary Borel inputs. -/
theorem not_sFinite_borel_omega [Nontrivial X] :
    ¬SFinite (borelCovers X) (borelOmegaCovers X) := by
  obtain ⟨U, hu, hf⟩ := finite_open_cover (X := X)
  intro h
  obtain ⟨F, hm, hc⟩ := h (fun _ ↦ U) fun _ ↦
    CoverKind.to_borels (i := .ordinary) le_rfl hu hf.countable
  exact hc.1.infinite (hf.subset (iUnion_subset hm))

private theorem infinite_omitting [Infinite X] {x c : X} (hxc : x ≠ c) :
    {U : Set X | IsOpen U ∧ c ∉ U ∧ x ∈ U}.Infinite := by
  let f (y : X) : Set X := {c, y}ᶜ
  have hi : InjOn f ({c, x}ᶜ : Set X) := by
    intro y hy z _ he
    have hm : y ∈ ({c, z} : Set X) :=
      (compl_injective he : ({c, y} : Set X) = {c, z}) ▸ mem_insert_of_mem c (mem_singleton _)
    exact mem_singleton_iff.mp ((mem_insert_iff.mp hm).resolve_left
      fun h ↦ hy (mem_insert_iff.mpr (Or.inl h)))
  refine Set.Infinite.mono ?_ (((finite_singleton x).insert c).infinite_compl.image hi)
  rintro _ ⟨y, hy, rfl⟩
  refine ⟨((finite_singleton y).insert c).isClosed.isOpen_compl, fun h ↦ h (mem_insert _ _), ?_⟩
  rintro (h | h)
  · exact hxc h
  · exact hy (mem_insert_of_mem c (mem_singleton_iff.mpr (mem_singleton_iff.mp h).symm))

/-- Large inputs need not admit ω-outputs, even with finite selections. -/
theorem not_sFinite_large_omega [Infinite X] :
    ¬SFinite (largeCovers X) (omegaCovers X) := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let U := {u : Set X | IsOpen u ∧ (a ∉ u ∨ b ∉ u)}
  have hi (x) : {u ∈ U | x ∈ u}.Infinite := by
    by_cases h : x = a
    · refine Set.Infinite.mono ?_ (infinite_omitting (h ▸ hab))
      exact fun _ hv ↦ ⟨⟨hv.1, Or.inr hv.2.1⟩, hv.2.2⟩
    · refine Set.Infinite.mono ?_ (infinite_omitting h)
      exact fun _ hv ↦ ⟨⟨hv.1, Or.inl hv.2.1⟩, hv.2.2⟩
  have hu : U ∈ largeCovers X := by
    obtain ⟨u, h, _⟩ := (hi a).nonempty
    exact ⟨⟨⟨⟨u, h⟩, fun x ↦ (hi x).nonempty, fun h ↦
      h.2.elim (fun hn ↦ hn (mem_univ _)) (fun hn ↦ hn (mem_univ _))⟩,
      fun _ h ↦ h.1⟩, hi⟩
  intro h
  obtain ⟨F, hm, hc⟩ := h (fun _ ↦ U) fun _ ↦ hu
  obtain ⟨u, hf, hs⟩ := hc.2.finite_subset {a, b}
  have hmem : u ∈ U := iUnion_subset hm hf
  exact hmem.2.elim (fun hn ↦ hn (hs (Finset.mem_insert_self ..)))
    (fun hn ↦ hn (hs (Finset.mem_insert_of_mem (Finset.mem_singleton_self _))))

end TopologyByExample.SelectionPrinciples
