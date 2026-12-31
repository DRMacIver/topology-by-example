/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorCubes
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
public import TopologyByExample.Theorems.LocalOrder
import Mathlib.Tactic.TypeStar

/-!
# Cantor sets and metrizable subspaces of compact spaces

In a Fréchet–Urysohn space, the absence of isolated points in a nonempty subspace
can be witnessed on a countable subset. Its closure is a compact metrizable space
when the ambient space is Corson compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open CompactHausdorff

variable {X : Type*} [TopologicalSpace X]

/-- Every uncountable dyadic compactum contains a copy of the Cantor set. -/
theorem ContainsCantorSet.of_dyadic [DyadicSpace X] (h : ¬ Countable X) :
    ContainsCantorSet X := by
  by_cases hm : MetrizableSpace X
  · have : CompactSpace X := dyadic_compact
    exact ContainsCantorSet.of_compact_metrizable h
  obtain ⟨e, he⟩ := dyadic_not_metrizable_contains_cantorCube_omegaOne hm
  exact ContainsCantorSet.boolPower.embedding he

private theorem countable_crowded [FrechetUrysohnSpace X] {S : Set X}
    (hp : Preperfect S) (hs : S.Nonempty) :
    ∃ T : Set X, T.Countable ∧ Preperfect T ∧ T.Nonempty := by
  have step (x : S) : ∃ f : ℕ → S, (∀ n, (f n).val ≠ x.val) ∧
      Tendsto (fun n ↦ (f n).val) atTop (𝓝 x.val) := by
    have hx : x.val ∈ closure (S \ {x.val}) := by
      refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
      obtain ⟨y, ⟨hy, hys⟩, hne⟩ :=
        preperfect_iff_nhds.mp hp x.val x.property U (hu.mem_nhds hxu)
      exact ⟨y, hy, hys, hne⟩
    obtain ⟨g, hg, ht⟩ := mem_closure_iff_seq_limit.mp hx
    exact ⟨fun n ↦ ⟨g n, (hg n).1⟩, fun n ↦ (hg n).2, ht⟩
  choose f hne ht using step
  let a : S := ⟨hs.some, hs.some_mem⟩
  let g (l : List ℕ) : X := (l.foldl f a).val
  refine ⟨range g, countable_range _, preperfect_iff_nhds.mpr ?_, range_nonempty _⟩
  rintro _ ⟨l, rfl⟩ U hu
  have hev : ∀ᶠ n in atTop, (f (l.foldl f a) n).val ∈ U := (ht (l.foldl f a)).eventually hu
  obtain ⟨n, hn⟩ := hev.exists
  refine ⟨(f (l.foldl f a) n).val, ⟨hn, l ++ [n], ?_⟩, hne _ _⟩
  simp only [g, List.foldl_append, List.foldl_cons, List.foldl_nil]

private theorem perfect_subspace {S : Set X} (hp : Preperfect S) : PerfectSpace S := by
  refine ⟨preperfect_iff_nhds.mpr fun x _ U hu ↦ ?_⟩
  obtain ⟨V, hv, hvu⟩ := (mem_nhds_subtype S x U).mp hu
  obtain ⟨y, ⟨hy, hys⟩, hne⟩ := preperfect_iff_nhds.mp hp x.val x.property V hv
  exact ⟨⟨y, hys⟩, ⟨hvu hy, mem_univ _⟩, fun he ↦ hne (congrArg Subtype.val he)⟩

private theorem separable_closure_of_countable {T : Set X} (ht : T.Countable) :
    SeparableSpace (closure T) := by
  have : Countable T := ht.to_subtype
  refine ⟨range (T.inclusion subset_closure), countable_range _, Subtype.dense_iff.mpr ?_⟩
  rw [← range_comp, val_comp_inclusion, Subtype.range_coe]

private theorem corson_subspace [h : CorsonCompactSpace X] {K : Set X} (hk : IsCompact K) :
    CorsonCompactSpace K := by
  obtain ⟨-, ht, Γ, e, he, hs⟩ := h.out
  exact ⟨isCompact_iff_compactSpace.mp hk, inferInstance, Γ, e ∘ (Subtype.val : K → X),
    he.comp IsEmbedding.subtypeVal, fun x ↦ hs x.val⟩

/-- A Corson compact space that is not scattered contains a Cantor set. -/
theorem ContainsCantorSet.of_corsonCompact [CorsonCompactSpace X] (hs : ¬ ScatteredSpace X) :
    ContainsCantorSet X := by
  have : CompactSpace X := corsonCompact_compact
  have : T2Space X := corsonCompact_t2
  have : FrechetUrysohnSpace X := corsonCompact_frechetUrysohn
  obtain ⟨S, hp, hn⟩ : ∃ S : Set X, Preperfect S ∧ S.Nonempty := by
    by_contra he
    exact hs ⟨fun S hS ↦ by
      by_contra hne
      exact he ⟨S, hS, ne_empty_iff_nonempty.mp hne⟩⟩
  obtain ⟨T, ht, hp, hn⟩ := countable_crowded hp hn
  have : CorsonCompactSpace (closure T) := corson_subspace isClosed_closure.isCompact
  have : SeparableSpace (closure T) := separable_closure_of_countable ht
  have : MetrizableSpace (closure T) := corsonCompact_separable_metrizable
  have : CompactSpace (closure T) := corsonCompact_compact
  have hnc : ¬ Countable (closure T) := by
    intro hc
    have : PerfectSpace (closure T) := perfect_subspace hp.perfect_closure.preperfect
    have : Nonempty (closure T) := hn.closure.to_subtype
    have hsc : ScatteredSpace (closure T) := compact_t2_countable_scattered
    exact univ_nonempty.ne_empty (hsc.eq_empty_of_preperfect _ PerfectSpace.univ_preperfect)
  exact (ContainsCantorSet.of_compact_metrizable hnc).embedding IsEmbedding.subtypeVal

/-- Compact neighbourhoods in local order charts are separable in a Corson compact space. -/
theorem CorsonCompactSpace.metrizable_of_locallyOrderable [CorsonCompactSpace X]
    [hl : LocallyOrderableSpace X] : MetrizableSpace X := by
  have : CompactSpace X := corsonCompact_compact
  have : T2Space X := corsonCompact_t2
  have local_sep (x : X) : ∃ K ∈ 𝓝 x, IsSeparable K := by
    obtain ⟨U, hu, o, ho⟩ := hl.out x
    obtain ⟨K, hk, hkc, hku⟩ := exists_mem_nhds_isClosed_subset hu
    have : CompactSpace K := isCompact_iff_compactSpace.mp hkc.isCompact
    have : CorsonCompactSpace K := corson_subspace hkc.isCompact
    have horder := linearlyOrderable_of_compact_continuous_injective (continuous_inclusion hku)
      (inclusion_injective hku)
    have : MetrizableSpace K := corsonCompact_linearlyOrderable_metrizable horder
    exact ⟨K, hk, IsSeparable.of_subtype K⟩
  choose K hk hs using local_sep
  obtain ⟨s, hcov⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ interior (K x))
    (fun _ ↦ isOpen_interior) fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hk x)⟩
  have : SeparableSpace X := by
    refine isSeparable_univ_iff.mp ((IsSeparable.iUnion (s := fun x : s ↦ K x.val)
      fun x ↦ hs x.val).mono ?_)
    intro x hx
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov hx)
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, interior_subset hxy⟩
  exact corsonCompact_separable_metrizable

end TopologyByExample
