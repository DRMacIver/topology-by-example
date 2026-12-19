/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlephOneSequences
public import TopologyByExample.Theorems.DispersionSetWellFiltered
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Minimal closed sets for filtered families

Suppose each compact set is sequentially compact and sequences have
unique limits. A minimal closed set meeting a filtered family of compact
sets cannot be covered by countably many proper closed subsets. Both
countable dimension and countable pseudocharacter force such a set
to be a singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a space of size ℵ₁ every compact subset is sequentially compact. -/
theorem seqCompact_of_alephOne (hs : Cardinal.mk X = Cardinal.aleph 1) (K : Set X)
    (hk : IsCompact K) : IsSeqCompact K := by
  by_cases h : K.Countable
  · exact fun {_} hu ↦ DispersionSetWellFiltered.exists_tendsto_subseq hk h hu
  have hle : Cardinal.mk K ≤ Cardinal.aleph 1 := (Cardinal.mk_set_le K).trans_eq hs
  have hge : Cardinal.aleph 1 ≤ Cardinal.mk K := Cardinal.aleph_one_le_iff.mpr
    (by rwa [← not_le, Cardinal.mk_le_aleph0_iff, countable_coe_iff])
  have := isCompact_iff_compactSpace.mp hk
  exact isSeqCompact_iff_seqCompactSpace.mpr
    (SequenceLimits.seqCompact_of_alephOne (hle.antisymm hge))

variable [UniqueSequentialLimitsSpace X]

private theorem countable_meet (h : ∀ K : Set X, IsCompact K → IsSeqCompact K)
    {𝒦 : Set (Set X)} (hne : 𝒦.Nonempty) (hd : DirectedOn (· ⊇ ·) 𝒦)
    (hk : ∀ K ∈ 𝒦, IsCompact K) {F : Set X} (hf : IsClosed F)
    (hm : ∀ K ∈ 𝒦, (K ∩ F).Nonempty) (s : ℕ → 𝒦) :
    ∃ x ∈ F, ∀ n, x ∈ (s n).val := by
  classical
  have : Nonempty 𝒦 := hne.to_subtype
  have aux (n : ℕ) : ∃ x ∈ F, ∀ m ≤ n, x ∈ (s m).val := by
    obtain ⟨K, hK⟩ := hd.directed_val.finset_le ((Finset.range (n + 1)).image s)
    obtain ⟨x, hx, hxf⟩ := hm K K.property
    exact ⟨x, hxf, fun m hmn ↦ hK _ (Finset.mem_image_of_mem s
      (Finset.mem_range.mpr (Nat.lt_succ_of_le hmn))) hx⟩
  choose u hu hmem using aux
  obtain ⟨x, -, φ, hφ, ht⟩ := h _ (hk _ (s 0).property)
    (show ∀ n, u n ∈ (s 0).val from fun n ↦ hmem n 0 (Nat.zero_le n))
  refine ⟨x, hf.mem_of_tendsto ht (Eventually.of_forall fun n ↦ hu (φ n)), fun n ↦ ?_⟩
  have he : ∀ᶠ i in atTop, (u ∘ φ) i ∈ (s n).val :=
    (hφ.tendsto_atTop.eventually (eventually_ge_atTop n)).mono fun _ hi ↦ hmem _ n hi
  obtain ⟨y, hy, ψ, hψ, hy'⟩ :=
    (h _ (hk _ (s n).property)).subseq_of_frequently_in he.frequently
  rwa [UniqueSequentialLimitsSpace.eq_of_tendsto (ht.comp hψ.tendsto_atTop) hy']

/-- A sufficient condition for well-filteredness in terms of subsets in
which any countable family of nonempty relatively open sets intersects. -/
theorem wellFiltered_of_countable_intersections (h : ∀ K : Set X, IsCompact K → IsSeqCompact K)
    (hs : ∀ F : Set X, F.Nonempty → (∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) →
      (∀ n, (U n ∩ F).Nonempty) → ∃ x ∈ F, ∀ n, x ∈ U n) → F.Subsingleton) :
    WellFilteredSpace X := by
  classical
  refine ⟨fun 𝒦 hne hd hk U ho hsub ↦ ?_⟩
  by_contra! hn
  let S := {F : Set X | IsClosed F ∧ F ⊆ Uᶜ ∧ ∀ K ∈ 𝒦, (K ∩ F).Nonempty}
  have hu : Uᶜ ∈ S := ⟨ho.isClosed_compl, Subset.rfl, fun K hK ↦ by
    obtain ⟨x, hx, hx'⟩ := not_subset.mp (hn K hK)
    exact ⟨x, hx, hx'⟩⟩
  obtain ⟨F, -, hmin⟩ := zorn_superset_nonempty S (fun c hc hch hcn ↦ by
    have : Nonempty c := hcn.to_subtype
    obtain ⟨A, ha⟩ := hcn
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun G hg ↦ (hc hg).1,
      (sInter_subset_of_mem ha).trans (hc ha).2.1, fun K hK ↦ ?_⟩,
      fun G hg ↦ sInter_subset_of_mem hg⟩
    rw [sInter_eq_iInter]
    refine (hk K hK).1.inter_iInter_nonempty _ (fun G ↦ (hc G.property).1) fun s ↦ ?_
    have hrev : IsChain (· ⊇ ·) c := hch.symm
    obtain ⟨G, hg⟩ := hrev.directedOn.directed_val.finset_le s
    obtain ⟨x, hx, hxG⟩ := (hc G.property).2.2 K hK
    exact ⟨x, hx, mem_iInter₂.mpr fun i hi ↦ hg i hi hxG⟩) Uᶜ hu
  obtain ⟨hf, hfu, hm⟩ := hmin.prop
  obtain ⟨K₀, hK₀⟩ := hne
  obtain ⟨x, -, hx⟩ := hm K₀ hK₀
  have hsingle : F.Subsingleton := by
    refine hs F ⟨x, hx⟩ fun V hv hV ↦ ?_
    have aux (n : ℕ) : ∃ K : 𝒦, K.val ∩ F ⊆ V n := by
      by_contra hfail
      have he : F \ V n = F := hmin.eq_of_subset
        ⟨hf.sdiff (hv n), sdiff_subset.trans hfu, fun K hK ↦ by
          obtain ⟨y, ⟨hyk, hyf⟩, hyv⟩ := not_subset.mp
            (show ¬ K ∩ F ⊆ V n from fun ht ↦ hfail ⟨⟨K, hK⟩, ht⟩)
          exact ⟨y, hyk, hyf, hyv⟩⟩ sdiff_subset
      obtain ⟨y, hyv, hyf⟩ := hV n
      exact (show y ∈ F \ V n from he.symm ▸ hyf).2 hyv
    choose s hs' using aux
    obtain ⟨y, hy, hy'⟩ := countable_meet h ⟨K₀, hK₀⟩ hd (fun K hK ↦ (hk K hK).1) hf hm s
    exact ⟨y, hy, fun n ↦ hs' n ⟨hy' n, hy⟩⟩
  apply hfu hx
  apply hsub
  refine mem_sInter.mpr fun K hK ↦ ?_
  obtain ⟨y, hy, hyf⟩ := hm K hK
  exact hsingle hyf hx ▸ hy

/-- A US space with Gδ points is well-filtered if every compact set is
sequentially compact. -/
theorem wellFiltered_of_US (hg : ∀ x : X, IsGδ ({x} : Set X))
    (h : ∀ K : Set X, IsCompact K → IsSeqCompact K) : WellFilteredSpace X := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  refine wellFiltered_of_countable_intersections h fun F _ hh x hx y hy ↦ ?_
  by_contra hxy
  obtain ⟨U, ho, he⟩ := (hg x).eq_iInter_nat
  have hx' : ∀ n, x ∈ U n := mem_iInter.mp (he ▸ mem_singleton x)
  let V : ℕ → Set X
    | 0 => ({x} : Set X)ᶜ
    | n + 1 => U n
  have hv (n : ℕ) : IsOpen (V n) := by
    cases n with
    | zero => exact isClosed_singleton.isOpen_compl
    | succ n => exact ho n
  have hw (n : ℕ) : (V n ∩ F).Nonempty := by
    cases n with
    | zero => exact ⟨y, Ne.symm hxy, hy⟩
    | succ n => exact ⟨x, hx' n, hx⟩
  obtain ⟨z, -, hz⟩ := hh V hv hw
  have hzx : z ∈ ({x} : Set X) := by
    rw [he]
    exact mem_iInter.mpr fun n ↦ hz (n + 1)
  exact hz 0 hzx

/-- A US space of cardinality ℵ₁ with Gδ points is well-filtered. -/
theorem wellFiltered_of_alephOne_gdelta (hs : Cardinal.mk X = Cardinal.aleph 1)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : WellFilteredSpace X :=
  wellFiltered_of_US hg (seqCompact_of_alephOne hs)

/-- A countable-dimensional US space is well-filtered if every compact
set is sequentially compact. -/
theorem wellFiltered_of_US_dimensional [CountableDimensionalSpace X]
    (h : ∀ K : Set X, IsCompact K → IsSeqCompact K) : WellFilteredSpace X := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  obtain ⟨Z, hz, hzd⟩ := CountableDimensionalSpace.out (X := X)
  refine wellFiltered_of_countable_intersections h fun F _ hh ↦ ?_
  have hd : ∃ n, F ⊆ closure (F ∩ Z n) := by
    by_contra! hf
    obtain ⟨x, hx, hx'⟩ := hh (fun n ↦ (closure (F ∩ Z n))ᶜ)
      (fun _ ↦ isClosed_closure.isOpen_compl) fun n ↦ by
        obtain ⟨y, hy, hy'⟩ := not_subset.mp (hf n)
        exact ⟨y, hy', hy⟩
    obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp hz x
    exact hx' n (subset_closure ⟨hx, hn⟩)
  obtain ⟨n, hn⟩ := hd
  have := hzd n
  have hs : (F ∩ Z n).Subsingleton := by
    rintro x ⟨hx, hx'⟩ y ⟨hy, hy'⟩
    by_contra hne
    obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ :=
      t2_separation (show (⟨x, hx'⟩ : Z n) ≠ ⟨y, hy'⟩ from fun he ↦ hne (congrArg Subtype.val he))
    obtain ⟨A, ha, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp hu
    obtain ⟨B, hb, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp hv
    obtain ⟨z, hz, hz'⟩ := hh (fun k ↦ if k = 0 then A else B)
      (fun k ↦ by split <;> assumption) fun k ↦ by
        split
        · exact ⟨x, hxu, hx⟩
        · exact ⟨y, hyv, hy⟩
    obtain ⟨w, ⟨hwa, hwb⟩, -, hw⟩ :=
      mem_closure_iff.mp (hn hz) (A ∩ B) (ha.inter hb) ⟨hz' 0, hz' 1⟩
    exact Set.disjoint_left.mp hd (show (⟨w, hw⟩ : Z n) ∈ Subtype.val ⁻¹' A from hwa) hwb
  rw [hs.finite.isClosed.closure_eq] at hn
  exact fun _ hx _ hy ↦ hs (hn hx) (hn hy)

/-- A countable-dimensional US space of cardinality ℵ₁ is well-filtered. -/
theorem wellFiltered_of_alephOne_dimensional [CountableDimensionalSpace X]
    (hs : Cardinal.mk X = Cardinal.aleph 1) : WellFilteredSpace X :=
  wellFiltered_of_US_dimensional (seqCompact_of_alephOne hs)

end TopologyByExample
