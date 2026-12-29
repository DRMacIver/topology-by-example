/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LocalDegrees
import TopologyByExample.Theorems.LeafBundle027

/-!
# Combining countable k-networks on neighbourhoods

Choose finitely many neighbourhoods over a compact set. Their networks
give the compact subspace a countable network, hence sequential compactness.
This lets us work with a convergent sequence inside one neighbourhood
without needing the compact subspace to be regular.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A countable family that covers a tail of every convergent sequence
by finitely many members covers the entire sequentially compact set
by finitely many members. -/
private theorem finite_cover_of_tails {K U : Set X} (hk : IsSeqCompact K)
    {A : Set (Set X)} (hc : A.Countable)
    (ht : ∀ (y : ℕ → X) (x : X), (∀ i, y i ∈ K) → x ∈ K → Tendsto y atTop (𝓝 x) →
      ∃ F ⊆ A, F.Finite ∧ (∀ᶠ i in atTop, y i ∈ ⋃₀ F) ∧ ⋃₀ F ⊆ U) :
    ∃ F ⊆ A, F.Finite ∧ K ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U := by
  obtain ⟨B, rfl, hfin⟩ := finite_layers hc
  let G (n : ℕ) := {s ∈ ⋃ i ∈ Iic n, B i | s ⊆ U}
  have hg (n) : G n ⊆ ⋃ i, B i :=
    fun _ h ↦ (iUnion₂_subset fun i _ ↦ subset_iUnion B i) h.1
  have hf (n) : (G n).Finite :=
    ((finite_Iic n).biUnion fun i _ ↦ hfin i).subset fun _ h ↦ h.1
  by_contra h
  have hex (n) : ∃ x ∈ K, x ∉ ⋃₀ G n :=
    not_subset.mp fun hs ↦ h ⟨G n, hg n, hf n, hs, sUnion_subset fun _ ha ↦ ha.2⟩
  choose y hy hmiss using hex
  obtain ⟨x, hx, φ, hφ, hlim⟩ := hk hy
  obtain ⟨F, hF, hfin, htail, hU⟩ := ht (y ∘ φ) x (fun _ ↦ hy _) hx hlim
  have he : ∀ᶠ n in atTop, F ⊆ G (φ n) := by
    apply eventually_subset_of_finite hfin
    intro s hs
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hF hs)
    exact (hφ.tendsto_atTop.eventually_ge_atTop i).mono fun n hn ↦
      ⟨mem_iUnion₂.mpr ⟨i, hn, hi⟩, (subset_sUnion_of_mem hs).trans hU⟩
  obtain ⟨n, hn, hsub⟩ := (htail.and he).exists
  exact hmiss (φ n) (sUnion_mono hsub hn)

/-- Countable k-networks on subspaces whose interiors cover the space
together form a k-network. -/
theorem IsKNetwork.of_countable_neighbourhoods {C : Set (Set X)}
    (hv : ∀ x : X, ∃ S ∈ C, x ∈ interior S) {N : ∀ S : C, Set (Set S.val)}
    (hc : ∀ S, (N S).Countable) (hn : ∀ S, IsKNetwork (N S)) :
    IsKNetwork (⋃ S : C, (Subtype.val '' ·) '' N S) := by
  intro K hk U ho hu
  have hcov : K ⊆ ⋃ S : C, interior S.val := by
    intro x _
    obtain ⟨S, hs, hx⟩ := hv x
    exact mem_iUnion.mpr ⟨⟨S, hs⟩, hx⟩
  obtain ⟨d, hd⟩ := hk.elim_finite_subcover _ (fun _ ↦ isOpen_interior) hcov
  let A := ⋃ S ∈ d, (Subtype.val '' ·) '' N S
  have ha : A.Countable := d.countable_toSet.biUnion fun S _ ↦ (hc S).image _
  have : CountableNetwork K := by
    refine ⟨_, ha.image (Set.preimage (Subtype.val : K → X)), ?_⟩
    intro x V hV hx
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hV
    obtain ⟨S, hs, hxS⟩ := mem_iUnion₂.mp (hd x.property)
    obtain ⟨b, hb, hxb, hbw⟩ := (hn S).network ⟨x.val, interior_subset hxS⟩ _
      (hw.preimage continuous_subtypeVal) hx
    have hbA : Subtype.val '' b ∈ A := mem_iUnion₂.mpr ⟨S, hs, mem_image_of_mem _ hb⟩
    exact ⟨_, mem_image_of_mem _ hbA, ⟨_, hxb, rfl⟩, preimage_mono (image_subset_iff.mpr hbw)⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : HereditarilyLindelofSpace K := CountableNetwork.hereditarilyLindelof
  have hseq : IsSeqCompact K := isSeqCompact_iff_seqCompactSpace.mpr SequenceLimits.compactHL
  suffices ∃ F ⊆ A, F.Finite ∧ K ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U by
    obtain ⟨F, hf, hfin, hr⟩ := this
    refine ⟨F, hf.trans ?_, hfin, hr⟩
    intro b hb
    obtain ⟨S, _, h⟩ := mem_iUnion₂.mp hb
    exact mem_iUnion.mpr ⟨S, h⟩
  apply finite_cover_of_tails hseq ha
  intro y x hy hx ht
  obtain ⟨S, hs, hxS⟩ := mem_iUnion₂.mp (hd hx)
  obtain ⟨m, hm⟩ := eventually_atTop.mp (ht (mem_interior_iff_mem_nhds.mp hxS))
  let T := insert x (range fun n ↦ y (n + m))
  have hT : IsCompact T := (ht.comp (tendsto_add_atTop_nat m)).isCompact_insert_range
  have hts : T ⊆ S.val := insert_subset (interior_subset hxS)
    (range_subset_iff.mpr fun n ↦ hm _ (Nat.le_add_left m n))
  have htu : T ⊆ U := insert_subset (hu hx) (range_subset_iff.mpr fun _ ↦ hu (hy _))
  have he : Subtype.val '' (Subtype.val ⁻¹' T : Set S.val) = T := by
    rw [image_preimage_eq_inter_range, Subtype.range_val, inter_eq_left.mpr hts]
  have hkt : IsCompact (Subtype.val ⁻¹' T : Set S.val) :=
    IsEmbedding.subtypeVal.isCompact_iff.mpr (he.symm ▸ hT)
  obtain ⟨F, hf, hfin, hF, hfu⟩ := hn S _ hkt _
    (ho.preimage continuous_subtypeVal) (preimage_mono htu)
  refine ⟨(Subtype.val '' ·) '' F, (image_mono hf).trans (fun _ hb ↦ mem_iUnion₂.mpr ⟨S, hs, hb⟩),
    hfin.image _, ?_⟩
  rw [sUnion_image, ← image_iUnion₂, ← sUnion_eq_biUnion]
  refine ⟨?_, image_subset_iff.mpr hfu⟩
  have htF : T ⊆ Subtype.val '' ⋃₀ F := he ▸ image_mono hF
  filter_upwards [eventually_ge_atTop m] with n hn
  exact htF (mem_insert_of_mem _ ⟨n - m, congrArg y (Nat.sub_add_cancel hn)⟩)

open Cardinal hiding univ
open Cardinals

/-- With countable k-networks on neighbourhoods, k-network weight equals
the Lindelöf degree. -/
theorem Cardinals.kNetworkWeight_eq_lindelofDegree_of_local (X : Type u)
    [TopologicalSpace X] [h : LocallyCountableKNetwork X] :
    kNetworkWeight X = lindelofDegree X := by
  refine le_antisymm ?_
    ((lindelofDegree_le_networkWeight X).trans (networkWeight_le_kNetworkWeight X))
  obtain ⟨C, hc, hp, hv⟩ := small_neighbourhood_cover h
  choose N hm hN using fun S : C ↦ (hp _ S.property).out
  have hd := aleph0_le_lindelofDegree X
  exact (kNetworkWeight_le_iff hd).mpr ⟨_, IsKNetwork.of_countable_neighbourhoods hv hm hN,
    mk_iUnion_le_of_bounds hd hc fun S ↦ (mk_le_aleph0_iff.mpr ((hm S).image _)).trans hd⟩

/-- Countable k-networks on neighbourhoods give a countable k-network
in every Lindelöf space. -/
theorem LocallyCountableKNetwork.countableKNetwork [LocallyCountableKNetwork X]
    [LindelofSpace X] : CountableKNetwork X :=
  kNetworkWeight_eq_aleph0_iff.mp ((kNetworkWeight_eq_lindelofDegree_of_local X).trans
    (lindelofDegree_eq_aleph0_iff.mpr inferInstance))

end TopologyByExample
