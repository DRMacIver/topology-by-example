/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib
public import TopologyByExample.OpenProblems.Definitions

/-!
# Elementary facts about cosmic spaces

A space is *cosmic* (`IsCosmicSpace`) if it is regular, `T₁`, and has a countable network. This
file records standard facts (recalled without proof in the introduction of M. G. Charalambous,
*Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76) used in the
formalization of that paper, proved here in our own words:

* a space with a countable network is hereditarily Lindelöf; a regular one is perfectly normal,
  hence completely normal;
* every subspace of a cosmic space is cosmic, and the product of a cosmic space with a regular
  `T₁` space with a countable network is cosmic;
* second-countable spaces have countable networks;
* a regular `T₁` space covered by countably many subspaces with countable networks is cosmic.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

universe u v

variable {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]

/-- A space with a countable network is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace_of_countable_network {𝒩 : Set (Set X)} (h𝒩c : 𝒩.Countable)
    (h𝒩 : IsNetwork 𝒩) : HereditarilyLindelofSpace X := by
  classical
  refine ⟨fun t _ ↦ isLindelof_iff_countable_subcover.2 fun {ι} U hU htU ↦ ?_⟩
  let T : Set ι := ⋃ N ∈ 𝒩, {i | ∃ h : ∃ j, N ⊆ U j, i = h.choose}
  refine ⟨T, h𝒩c.biUnion fun N _ ↦ ?_, fun x hx ↦ ?_⟩
  · refine Set.Subsingleton.countable fun i hi j hj ↦ ?_
    obtain ⟨h, rfl⟩ := hi
    obtain ⟨h', rfl⟩ := hj
    rfl
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (htU hx)
    obtain ⟨N, hN, hxN, hNU⟩ := h𝒩 (U i) (hU i) x hi
    have hex : ∃ j, N ⊆ U j := ⟨i, hNU⟩
    exact mem_iUnion₂.2 ⟨hex.choose, mem_iUnion₂.2 ⟨N, hN, hex, rfl⟩, hex.choose_spec hxN⟩

/-- A regular hereditarily Lindelöf space is perfectly normal. -/
theorem perfectlyNormalSpace_of_hereditarilyLindelof [RegularSpace X]
    [HereditarilyLindelofSpace X] : PerfectlyNormalSpace X where
  closed_gdelta := by
    intro F hF
    have hO : IsOpen Fᶜ := hF.isOpen_compl
    choose t htn htc htO using fun x : (Fᶜ : Set X) ↦
      exists_mem_nhds_isClosed_subset (hO.mem_nhds x.property)
    obtain ⟨T, hTc, hTeq⟩ := eq_open_union_countable (fun x ↦ interior (t x))
      (fun _ ↦ isOpen_interior)
    have hcov : Fᶜ = ⋃ x ∈ T, t x := by
      apply Subset.antisymm
      · intro y hy
        have : y ∈ ⋃ x : (Fᶜ : Set X), interior (t x) :=
          mem_iUnion.2 ⟨⟨y, hy⟩, mem_interior_iff_mem_nhds.2 (htn ⟨y, hy⟩)⟩
        rw [← hTeq] at this
        obtain ⟨x, hxT, hyx⟩ := mem_iUnion₂.1 this
        exact mem_iUnion₂.2 ⟨x, hxT, interior_subset hyx⟩
      · exact iUnion₂_subset fun x _ ↦ htO x
    have : F = ⋂ x ∈ T, (t x)ᶜ := by
      ext y
      simp only [mem_iInter, mem_compl_iff]
      refine ⟨fun hyF x _ hyt ↦ htO x hyt hyF, fun H ↦ ?_⟩
      by_contra hyF
      have : y ∈ ⋃ x ∈ T, t x := hcov ▸ hyF
      obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 this
      exact H x hx hyx
    rw [this]
    exact IsGδ.biInter_of_isOpen hTc fun x _ ↦ (htc x).isOpen_compl

/-- A cosmic space is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace_of_isCosmicSpace (h : IsCosmicSpace X) :
    HereditarilyLindelofSpace X :=
  let ⟨_, _, _, h𝒩c, h𝒩⟩ := h
  hereditarilyLindelofSpace_of_countable_network h𝒩c h𝒩

/-- A cosmic space is perfectly normal. -/
theorem perfectlyNormalSpace_of_isCosmicSpace (h : IsCosmicSpace X) : PerfectlyNormalSpace X :=
  have := h.1
  have := hereditarilyLindelofSpace_of_isCosmicSpace h
  perfectlyNormalSpace_of_hereditarilyLindelof

/-- A cosmic space is completely normal. -/
theorem completelyNormalSpace_of_isCosmicSpace (h : IsCosmicSpace X) : CompletelyNormalSpace X :=
  have := perfectlyNormalSpace_of_isCosmicSpace h
  inferInstance

/-- A cosmic space is Lindelöf. -/
theorem lindelofSpace_of_isCosmicSpace (h : IsCosmicSpace X) : LindelofSpace X :=
  have := hereditarilyLindelofSpace_of_isCosmicSpace h
  inferInstance

/-- The traces of a network on a subspace form a network of the subspace. -/
theorem isNetwork_preimage_val {𝒩 : Set (Set X)} (h𝒩 : IsNetwork 𝒩) (S : Set X) :
    IsNetwork ((fun N ↦ (Subtype.val ⁻¹' N : Set S)) '' 𝒩) := by
  intro U hU x hx
  obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨N, hN, hxN, hNU⟩ := h𝒩 U' hU' x hx
  exact ⟨_, mem_image_of_mem _ hN, hxN, preimage_mono hNU⟩

/-- Every subspace of a cosmic space is cosmic. -/
theorem isCosmicSpace_subspace (h : IsCosmicSpace X) (S : Set X) : IsCosmicSpace S := by
  obtain ⟨_, _, 𝒩, h𝒩c, h𝒩⟩ := h
  exact ⟨inferInstance, inferInstance, _, h𝒩c.image _, isNetwork_preimage_val h𝒩 S⟩

/-- A second-countable space has a countable network. -/
theorem exists_countable_network_of_secondCountable [SecondCountableTopology X] :
    ∃ 𝒩 : Set (Set X), 𝒩.Countable ∧ IsNetwork 𝒩 := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis X
  exact ⟨b, hbc, fun U hU x hx ↦ hb.exists_subset_of_mem_open hx hU⟩

/-- A regular second-countable `T₁` space is cosmic. -/
theorem isCosmicSpace_of_secondCountable [RegularSpace X] [T1Space X]
    [SecondCountableTopology X] : IsCosmicSpace X :=
  ⟨inferInstance, inferInstance, exists_countable_network_of_secondCountable⟩

/-- The product of two spaces with countable networks has a countable network. -/
theorem exists_countable_network_prod
    (hX : ∃ 𝒩 : Set (Set X), 𝒩.Countable ∧ IsNetwork 𝒩)
    (hY : ∃ 𝒩 : Set (Set Y), 𝒩.Countable ∧ IsNetwork 𝒩) :
    ∃ 𝒩 : Set (Set (X × Y)), 𝒩.Countable ∧ IsNetwork 𝒩 := by
  obtain ⟨𝒩, h𝒩c, h𝒩⟩ := hX
  obtain ⟨ℳ, hℳc, hℳ⟩ := hY
  refine ⟨image2 (· ×ˢ ·) 𝒩 ℳ, h𝒩c.image2 hℳc _, fun U hU p hp ↦ ?_⟩
  obtain ⟨u, v, hu, hv, hpu, hpv, huv⟩ := isOpen_prod_iff.1 hU p.1 p.2 hp
  obtain ⟨N, hN, hxN, hNu⟩ := h𝒩 u hu p.1 hpu
  obtain ⟨M, hM, hyM, hMv⟩ := hℳ v hv p.2 hpv
  exact ⟨N ×ˢ M, mem_image2_of_mem hN hM, ⟨hxN, hyM⟩, (prod_mono hNu hMv).trans huv⟩

/-- The product of a cosmic space with a regular `T₁` space with a countable network is
cosmic. -/
theorem isCosmicSpace_prod (h : IsCosmicSpace X) [RegularSpace Y] [T1Space Y]
    (hY : ∃ 𝒩 : Set (Set Y), 𝒩.Countable ∧ IsNetwork 𝒩) : IsCosmicSpace (X × Y) := by
  obtain ⟨_, _, hX⟩ := h
  exact ⟨inferInstance, inferInstance, exists_countable_network_prod hX hY⟩

/-- **Cover criterion.** A regular `T₁` space covered by countably many subspaces, each with a
countable network, is cosmic. -/
theorem isCosmicSpace_of_iUnion [RegularSpace X] [T1Space X] (S : ℕ → Set X)
    (hcov : (⋃ n, S n) = univ)
    (h : ∀ n, ∃ 𝒩 : Set (Set (S n)), 𝒩.Countable ∧ IsNetwork 𝒩) : IsCosmicSpace X := by
  choose 𝒩 h𝒩c h𝒩 using h
  refine ⟨inferInstance, inferInstance, ⋃ n, (fun N ↦ (Subtype.val '' N : Set X)) '' 𝒩 n,
    countable_iUnion fun n ↦ (h𝒩c n).image _, fun U hU x _ ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hcov ▸ mem_univ x : x ∈ ⋃ n, S n)
  obtain ⟨N, hN, hxN, hNU⟩ := h𝒩 n (Subtype.val ⁻¹' U) (hU.preimage continuous_subtypeVal)
    ⟨x, hn⟩ (by simpa using ‹x ∈ U›)
  refine ⟨Subtype.val '' N, mem_iUnion.2 ⟨n, mem_image_of_mem _ hN⟩, ⟨_, hxN, rfl⟩, ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  exact hNU hy

end TopologyByExample.OpenProblems.Solutions.TbeOp1242
