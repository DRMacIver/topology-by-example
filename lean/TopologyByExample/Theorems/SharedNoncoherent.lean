/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SharedExtension
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Metacompactness

/-!
# Obstructions from the shared hubs

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SharedExtension

variable {X : Type*} [TopologicalSpace X]

/-- Distinct closed base points cannot be separated by open neighbourhoods. -/
theorem not_normal [T1Space X] [Nontrivial X] : ¬ NormalSpace (SharedExtension X) := by
  intro _
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  have closed (a : X) : IsClosed ({base a} : Set (SharedExtension X)) := by
    simpa using embedding.isClosedMap _ (isClosed_singleton (x := a))
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
    normal_separation (closed x) (closed y) (by simp [hxy])
  exact disjoint_left.mp hd ((hu.2 x (hx rfl)).2 0) ((hv.2 y (hy rfl)).2 0)

/-- The common saturation consists of infinitely many isolated hubs. -/
theorem not_coherent [T1Space X] [Nontrivial X] : ¬ CoherentSpace (SharedExtension X) := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  let K (a : X) := saturation ({base a} : Set (SharedExtension X))
  have hk : IsCompact (K x ∩ K y) := h.isCompact_inter _ _
    (isCompact_saturation_singleton _) (isSaturated_saturation _)
    (isCompact_saturation_singleton _) (isSaturated_saturation _)
  have avoid {a b : X} (hne : a ≠ b) : K a ⊆ expand ({b}ᶜ : Set X) :=
    fun _ hz ↦ hz _ ⟨open_expand isOpen_compl_singleton, singleton_subset_iff.mpr hne⟩
  have cover : K x ∩ K y ⊆ ⋃ n : ℕ, {hub n} := by
    rintro (z | z | n) hz
    · by_cases hx : x = z
      · exact (avoid (hx ▸ hxy.symm : y ≠ z) hz.2 rfl).elim
      exact (avoid hx hz.1 rfl).elim
    · by_cases hx : x = z
      · exact (avoid (hx ▸ hxy.symm : y ≠ z) hz.2 rfl).elim
      exact (avoid hx hz.1 rfl).elim
    exact mem_iUnion.mpr ⟨n, rfl⟩
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover _ open_hub cover
  obtain ⟨n, hn⟩ := F.exists_nat_subset_range
  have mem (a : X) : hub n ∈ K a := fun _ hu ↦ (hu.1.2 a (hu.2 rfl)).2 n
  obtain ⟨m, hm, heq⟩ := mem_iUnion₂.mp (hf ⟨mem x, mem y⟩)
  exact (ne_of_lt (Finset.mem_range.mp (hn hm))) (hub.inj heq).symm

/-- At a hub, point finiteness forces a finite subcover of the original space. -/
theorem not_countablyMetacompact [Countable X] (h : ¬ CompactSpace X) :
    ¬ CountablyMetacompactSpace (SharedExtension X) := by
  classical
  intro hm
  apply h
  refine ⟨isCompact_of_finite_subcover fun {ι} U ho hc ↦ ?_⟩
  rcases isEmpty_or_nonempty X with he | ⟨⟨x₀⟩⟩
  · exact ⟨∅, fun x _ ↦ isEmptyElim x⟩
  choose f hf using fun x : X ↦ mem_iUnion.mp (hc (mem_univ x))
  let W (x : X) := expand (U (f x))
  have cover : ⋃₀ range W = univ := by
    refine eq_univ_of_forall ?_
    rintro (x | x | n)
    · exact mem_sUnion.mpr ⟨_, mem_range_self x, hf x⟩
    · exact mem_sUnion.mpr ⟨_, mem_range_self x, hf x⟩
    exact mem_sUnion.mpr ⟨W x₀, mem_range_self x₀, trivial⟩
  obtain ⟨V, hv, hcov, hfin, hr⟩ := hm.pointFinite_refinement _ (countable_range W)
    (forall_mem_range.mpr fun _ ↦ open_expand (ho _)) cover
  have claim (v : V) : ∃ i, base ⁻¹' v.val ⊆ U i := by
    obtain ⟨_, ⟨x, rfl⟩, hs⟩ := hr _ v.property
    exact ⟨f x, fun _ hx ↦ hs hx⟩
  choose g hg using claim
  refine ⟨((hfin (hub 0)).image g).toFinset, fun x _ ↦ ?_⟩
  obtain ⟨v, hv', hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ (base x) : base x ∈ ⋃₀ V)
  exact mem_iUnion₂.mpr ⟨g ⟨v, hv'⟩, (Finite.mem_toFinset _).mpr
    ⟨⟨v, hv'⟩, ((hv v hv').2 x hx).2 0, rfl⟩, hg _ hx⟩

end TopologyByExample.SharedExtension
