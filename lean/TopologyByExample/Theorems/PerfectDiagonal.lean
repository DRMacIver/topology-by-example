/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactNetworkTests
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.ParacompactRelative
import TopologyByExample.Theorems.StarCountableCovers

/-!
# Closed networks from the diagonal

A Gδ diagonal in a Lindelöf space gives countably many open sets separating
ordered pairs of points. Their complements separate the reversed pairs.
Finite intersections of these closed sets give a network on every
relatively compact subset.

With compact neighbourhoods the local countable networks give
separability under weak Lindelöfness and a σ-locally finite network
under meta-Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.GDeltaSpace

variable {X : Type*} [TopologicalSpace X]

/-- Separate ordered pairs by countably many closed sets. -/
theorem closed_separating [LindelofSpace X] (hd : IsGδ (diagonal X)) :
    ∃ B : Set (Set X), B.Countable ∧ (∀ b ∈ B, IsClosed b) ∧
      ∀ x y : X, x ≠ y → ∃ b ∈ B, x ∈ b ∧ y ∉ b := by
  obtain ⟨W, hw, e⟩ := hd.eq_iInter_nat
  have hbox (n : ℕ) (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ×ˢ U ⊆ W n := by
    have h : (x, x) ∈ W n := mem_iInter.mp (e ▸ (show (x, x) ∈ diagonal X from rfl)) n
    obtain ⟨u, hu, v, hv, hsub⟩ := mem_nhds_prod_iff.mp ((hw n).mem_nhds h)
    refine ⟨interior (u ∩ v), isOpen_interior, mem_interior_iff_mem_nhds.mpr (inter_mem hu hv), ?_⟩
    exact (Set.prod_mono (interior_subset.trans inter_subset_left)
      (interior_subset.trans inter_subset_right)).trans hsub
  choose U ho hx hu using hbox
  choose s hs hc using fun n ↦ isLindelof_univ.elim_countable_subcover (U n) (ho n)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx n x⟩)
  let C (n : ℕ) (x : X) := (U n x)ᶜ
  refine ⟨⋃ n, C n '' s n, countable_iUnion fun n ↦ (hs n).image _, ?_, ?_⟩
  · intro b hb
    obtain ⟨n, hn⟩ := mem_iUnion.mp hb
    obtain ⟨x, _, rfl⟩ := hn
    exact (ho n x).isClosed_compl
  intro x y hne
  obtain ⟨n, hn⟩ := not_forall.mp (show ¬ ∀ n, (x, y) ∈ W n from
    fun h ↦ hne (show (x, y) ∈ diagonal X by rw [e]; exact mem_iInter.mpr h))
  obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp (hc n (mem_univ y))
  exact ⟨C n z, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hz⟩,
    fun hx ↦ hn (hu n z ⟨hx, hyz⟩), fun hy ↦ hy hyz⟩

/-- Intersect finitely many separating closed sets with a relatively compact covering. -/
theorem network_of_sigmaRelative_diagonal [CoverGames.SigmaRelative X]
    (hd : IsGδ (diagonal X)) : CountableNetwork X := by
  classical
  have : LindelofSpace X :=
    CoverGames.menger_lindelof CoverGames.markov_of_sigmaRelative.strategic.selection
  obtain ⟨B₀, hb, hc, he⟩ := closed_separating hd
  let B := insert univ B₀
  have : Countable B := hb.insert _
  obtain ⟨K, hK, hk⟩ := CoverGames.SigmaRelative.out (X := X)
  let N (i : ℕ × Finset B) := K i.1 ∩ ⋂ b ∈ i.2, (b : Set X)
  refine ⟨range N, countable_range _, fun x U hu hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp hK x
  let I := {b : B // x ∈ b.val}
  let W (i : I) := U ∪ i.val.valᶜ
  have hcl (i : I) : IsClosed i.val.val := by
    rcases i.val.property with h | h
    · rw [show i.val.val = univ from h]
      exact isClosed_univ
    exact hc _ h
  have hcov : univ ⊆ ⋃₀ range W := by
    intro y _
    by_cases hy : y ∈ U
    · let i : I := ⟨⟨univ, mem_insert _ _⟩, mem_univ x⟩
      exact mem_sUnion.mpr ⟨_, mem_range_self i, Or.inl hy⟩
    obtain ⟨b, hb', hxb, hyb⟩ := he x y (fun h ↦ hy (h ▸ hx))
    let i : I := ⟨⟨b, mem_insert_of_mem _ hb'⟩, hxb⟩
    exact mem_sUnion.mpr ⟨_, mem_range_self i, Or.inr hyb⟩
  obtain ⟨F, hs, hf, ht⟩ := (wayBelowOpen_univ_of_relative (hk n)).2 (range W)
    (forall_mem_range.mpr fun i ↦ hu.union (hcl i).isOpen_compl) hcov
  choose f hfi using fun w : F ↦ hs w.property
  have : Finite F := hf
  let s := (finite_range fun w ↦ (f w).val).toFinset
  have hm (w : F) : (f w).val ∈ s :=
    (finite_range _).mem_toFinset.mpr (mem_range_self w)
  refine ⟨N (n, s), mem_range_self _, ⟨hn, mem_iInter₂.mpr ?_⟩, fun y hy ↦ ?_⟩
  · intro b h
    obtain ⟨w, rfl⟩ := (finite_range _).mem_toFinset.mp h
    exact (f w).property
  obtain ⟨w, hw, hyw⟩ := mem_sUnion.mp (ht hy.1)
  have hyi : y ∈ W (f ⟨w, hw⟩) := (hfi _).symm ▸ hyw
  exact hyi.resolve_right fun h ↦ h (mem_iInter₂.mp hy.2 _ (hm ⟨w, hw⟩))

/-- In particular the conclusion holds for σ-compact spaces. -/
theorem network_of_sigmaCompact_diagonal [SigmaCompactSpace X] (hd : IsGδ (diagonal X)) :
    CountableNetwork X := by
  have := CoverGames.sigmaRelative_of_sigmaCompact (X := X)
  exact network_of_sigmaRelative_diagonal hd

/-- A compact subspace inherits the diagonal condition and has a countable network. -/
theorem network_of_compact_diagonal (hd : IsGδ (diagonal X)) {K : Set X} (hk : IsCompact K) :
    CountableNetwork K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have hdK : IsGδ (diagonal K) := by
    have h : diagonal K = (fun z : K × K ↦ (z.1.val, z.2.val)) ⁻¹' diagonal X := by
      ext z
      exact ⟨fun he ↦ congrArg Subtype.val he, fun he ↦ Subtype.ext he⟩
    rw [h]
    exact hd.preimage (by fun_prop)
  exact network_of_sigmaCompact_diagonal hdK

/-- The compact tests for tightness only require a network on each compact set. -/
theorem countablyTight_of_k1_diagonal [CompactlyCoherentSpace X] (hd : IsGδ (diagonal X)) :
    CountablyTightSpace X := by
  apply countablyTight_of_compact_tests
  intro K hk
  have := network_of_compact_diagonal hd hk
  have := CountableNetwork.hereditarilySeparable (X := K)
  exact CompactHausdorff.hereditarilySeparable_countablyTight

variable [WeaklyLocallyCompactSpace X]

/-- Weak Lindelöfness and separable neighbourhoods imply separability. -/
theorem separable_of_weaklyLindelof_diagonal [WeaklyLindelofSpace X]
    (hd : IsGδ (diagonal X)) : SeparableSpace X := by
  apply WeaklyLindelofSpace.separable_of_separable_nhds
  intro x
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  have := network_of_compact_diagonal hd hk
  have := CountableNetwork.hereditarilySeparable (X := K)
  exact ⟨K, hx, CompactHausdorff.hereditarilySeparable_separable⟩

/-- A point-countable open refinement of compact neighbourhoods carries countable
networks that can be numbered independently in each component of the cover. -/
theorem sigmaNetwork_of_metaLindelof_diagonal [MetaLindelofSpace X]
    (hd : IsGδ (diagonal X)) : SigmaLocallyFiniteNetwork X := by
  have hl (x : X) : ∃ s ∈ 𝓝 x, ∀ v ⊆ s, CountableNetwork v ∧ SeparableSpace v := by
    obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
    have := network_of_compact_diagonal hd hk
    refine ⟨K, hx, fun v hv ↦ ?_⟩
    have hn := CountableNetwork.of_isInducing (IsEmbedding.inclusion hv).isInducing
    have := CountableNetwork.hereditarilySeparable (X := v)
    exact ⟨hn, CompactHausdorff.hereditarilySeparable_separable⟩
  obtain ⟨V, h, hc⟩ := MetaLindelofSpace.exists_starCountableCover
    (fun v : Set X ↦ CountableNetwork v) hl
  choose B hb hn using fun i : V ↦ (hc i).out
  let F (i : V) := Set.image ((↑) : i.val → X) '' B i
  obtain ⟨L, he, hf⟩ := h.locallyFinite_layers F (fun i ↦ (hb i).image _)
    (by rintro i _ ⟨s, _, rfl⟩ _ ⟨x, _, rfl⟩; exact x.property)
  refine ⟨L, ?_, hf⟩
  rw [he]
  intro x U hu hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (h.cover.ge (mem_univ x))
  obtain ⟨S, hs, hxs, hsu⟩ := hn i ⟨x, hi⟩ _ (hu.preimage continuous_subtypeVal) hx
  exact ⟨_, mem_iUnion.mpr ⟨i, mem_image_of_mem _ hs⟩, mem_image_of_mem _ hxs,
    image_subset_iff.mpr hsu⟩

end TopologyByExample.GDeltaSpace
