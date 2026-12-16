/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Spaces.FreeUltrafilterTopology

/-!
# Open extensions: countable `π`-weight and countable `k`-networks

* The open extension of `X` has a countable `π`-base exactly when `X` does.
* If `X` has a countable `k`-network, so does its open extension.
* The free ultrafilter topology has no countable `π`-base: a countable family of members of a free
  ultrafilter cannot be a base of it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace TopologyByExample.OpenExtension

namespace TopologyByExample.SatX3

section OpenExtension

local notation "σ" => TopologyByExample.OpenExtension.some

variable {X : Type*} [TopologicalSpace X]

/-- A countable `π`-base of `X` gives one of its open extension: add the whole space. -/
theorem countablePiWeight_openExtension [h : CountablePiWeight X] :
    CountablePiWeight (OpenExtension X) := by
  obtain ⟨B, ⟨hBo, hBπ⟩, hBc⟩ := h.out
  refine ⟨⟨insert univ ((fun b ↦ σ '' b) '' B), ⟨?_, ?_⟩, (hBc.image _).insert _⟩⟩
  · rintro b (rfl | ⟨b, hb, rfl⟩)
    · exact ⟨isOpen_univ, univ_nonempty⟩
    · exact ⟨isOpen_image_some (hBo b hb).1, ((hBo b hb).2).image _⟩
  · intro V hV hne
    by_cases hp : (point : OpenExtension X) ∈ V
    · exact ⟨univ, mem_insert _ _, by rw [eq_univ_of_isOpen_of_point_mem hV hp]⟩
    · have hsub : V ⊆ range σ := by
        rw [range_some]
        intro z hz hzp
        exact hp (by rwa [mem_singleton_iff.mp hzp] at hz)
      obtain ⟨z, hz⟩ := hne
      obtain ⟨x, rfl⟩ := hsub hz
      obtain ⟨b, hb, hbV⟩ := hBπ (σ ⁻¹' V) hV.1 ⟨x, hz⟩
      refine ⟨σ '' b, mem_insert_of_mem _ ⟨b, hb, rfl⟩, ?_⟩
      calc σ '' b ⊆ σ '' (σ ⁻¹' V) := image_mono hbV
        _ ⊆ V := image_preimage_subset _ _

/-- A countable `π`-base of the open extension of `X` gives one of `X`. -/
theorem countablePiWeight_of_openExtension [h : CountablePiWeight (OpenExtension X)] :
    CountablePiWeight X := by
  obtain ⟨B, ⟨hBo, hBπ⟩, hBc⟩ := h.out
  refine ⟨⟨(fun b ↦ σ ⁻¹' b) '' {b ∈ B | (point : OpenExtension X) ∉ b}, ⟨?_, ?_⟩,
    (hBc.mono (sep_subset _ _)).image _⟩⟩
  · rintro _ ⟨b, ⟨hb, hpb⟩, rfl⟩
    refine ⟨(hBo b hb).1.1, ?_⟩
    obtain ⟨z, hz⟩ := (hBo b hb).2
    have hsub : z ∈ range σ := by
      rw [range_some]
      rintro (hzp : z = point)
      exact hpb (hzp ▸ hz)
    obtain ⟨x, rfl⟩ := hsub
    exact ⟨x, hz⟩
  · intro U hU hne
    obtain ⟨b, hb, hbU⟩ := hBπ (σ '' U) (isOpen_image_some hU) (hne.image _)
    have hpb : (point : OpenExtension X) ∉ b := fun hpb ↦ by
      obtain ⟨x, -, hx⟩ := hbU hpb
      exact point_ne_some x hx.symm
    refine ⟨σ ⁻¹' b, ⟨b, ⟨hb, hpb⟩, rfl⟩, ?_⟩
    intro x hx
    obtain ⟨y, hy, hyx⟩ := hbU hx
    exact some_injective hyx ▸ hy

/-- The open extension has a countable `π`-base exactly when the space does. -/
theorem countablePiWeight_openExtension_iff :
    CountablePiWeight (OpenExtension X) ↔ CountablePiWeight X :=
  ⟨fun _ ↦ countablePiWeight_of_openExtension, fun _ ↦ countablePiWeight_openExtension⟩

/-- A countable `k`-network of `X` gives one of its open extension: add the whole space. -/
theorem countableKNetwork_openExtension [h : CountableKNetwork X] :
    CountableKNetwork (OpenExtension X) := by
  obtain ⟨N, hNc, hN⟩ := h.out
  refine ⟨⟨insert univ ((fun n ↦ σ '' n) '' N), (hNc.image _).insert _, ?_⟩⟩
  intro K hK U hU hKU
  by_cases hp : (point : OpenExtension X) ∈ U
  · have hU' := eq_univ_of_isOpen_of_point_mem hU hp
    refine ⟨{univ}, by simp, finite_singleton _, ?_, ?_⟩
    · simp only [sUnion_singleton, subset_univ]
    · simp [hU']
  · have hsub : U ⊆ range σ := by
      rw [range_some]
      intro z hz hzp
      exact hp (by rwa [mem_singleton_iff.mp hzp] at hz)
    have hK' : IsCompact (σ ⁻¹' K) := by
      rw [isOpenEmbedding_some.isEmbedding.isCompact_iff,
        image_preimage_eq_of_subset (hKU.trans hsub)]
      exact hK
    obtain ⟨F, hFN, hFfin, hKF, hFU⟩ := hN _ hK' (σ ⁻¹' U) hU.1 (preimage_mono hKU)
    refine ⟨(fun n ↦ σ '' n) '' F, ?_, hFfin.image _, ?_, ?_⟩
    · rintro _ ⟨n, hn, rfl⟩
      exact mem_insert_of_mem _ ⟨n, hFN hn, rfl⟩
    · intro z hz
      obtain ⟨x, rfl⟩ := (hKU.trans hsub) hz
      obtain ⟨n, hn, hxn⟩ := mem_sUnion.mp (hKF (show x ∈ σ ⁻¹' K from hz))
      exact mem_sUnion.mpr ⟨σ '' n, ⟨n, hn, rfl⟩, ⟨x, hxn, rfl⟩⟩
    · rintro z ⟨_, ⟨n, hn, rfl⟩, ⟨x, hxn, rfl⟩⟩
      exact hFU (mem_sUnion.mpr ⟨n, hn, hxn⟩)

end OpenExtension

section Ultrafilter

open TopologyByExample.UltrafilterTopology

/-- The free ultrafilter topology has no countable `π`-base. -/
theorem not_countablePiWeight_ultrafilterTopology {F : Ultrafilter ℕ}
    (hF : (F : Filter ℕ) ≤ cofinite) : ¬CountablePiWeight (UltrafilterTopology F) := by
  rintro ⟨⟨B, ⟨hBo, hBπ⟩, hBc⟩⟩
  obtain ⟨b0, hb0, -⟩ := hBπ univ isOpen_univ ⟨(0 : ℕ), mem_univ _⟩
  obtain ⟨e, rfl⟩ := hBc.exists_eq_range ⟨b0, hb0⟩
  have hmem : ∀ n, e n ∈ filter F := fun n ↦
    mem_filter_of_isOpen (hBo _ ⟨n, rfl⟩).1 (hBo _ ⟨n, rfl⟩).2
  have hd : ∀ n, (⋂ k ∈ Iic n, e k) ∈ filter F := fun n ↦
    (Filter.biInter_mem (finite_Iic n)).mpr fun k _ ↦ hmem k
  have hinf : ∀ n, {x : ℕ | (x : UltrafilterTopology F) ∈ ⋂ k ∈ Iic n, e k}.Infinite :=
    fun n h ↦ notMem_filter_of_finite hF h (hd n)
  obtain ⟨φ, hφ, hφd⟩ := Filter.extraction_forall_of_frequently
    (P := fun n m ↦ (m : UltrafilterTopology F) ∈ ⋂ k ∈ Iic n, e k)
    fun n ↦ Nat.frequently_atTop_iff_infinite.mpr (hinf n)
  have hφe : ∀ n k, k ≤ n → (φ n : UltrafilterTopology F) ∈ e k := fun n k hk ↦ by
    exact mem_iInter₂.mp (hφd n) k (mem_Iic.mpr hk)
  let S : Set (UltrafilterTopology F) := range fun k : ℕ ↦ φ (2 * k)
  by_cases hS : S ∈ filter F
  · obtain ⟨b, hb, hbS⟩ := hBπ S (isOpen_iff.mpr (Or.inl hS)) ⟨_, ⟨0, rfl⟩⟩
    obtain ⟨n, rfl⟩ := hb
    obtain ⟨k, hk⟩ := hbS (hφe (2 * n + 1) n (by omega))
    have := hφ.injective hk
    omega
  · have hSc : Sᶜ ∈ filter F := (filter F).compl_mem_iff_notMem.mpr hS
    obtain ⟨b, hb, hbS⟩ := hBπ Sᶜ (isOpen_iff.mpr (Or.inl hSc)) (Filter.nonempty_of_mem hSc)
    obtain ⟨n, rfl⟩ := hb
    exact hbS (hφe (2 * n) n (by omega)) ⟨n, rfl⟩

/-- The free ultrafilter topology (at the hyperfilter) has no countable `π`-base. -/
theorem not_countablePiWeight_hyperfilter :
    ¬CountablePiWeight (UltrafilterTopology (hyperfilter ℕ)) :=
  not_countablePiWeight_ultrafilterTopology hyperfilter_le_cofinite

end Ultrafilter

end TopologyByExample.SatX3
