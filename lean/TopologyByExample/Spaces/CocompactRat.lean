/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.RatLemmas
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A homogeneous compact space that is not core-compact

The space `TopologyByExample.CocompactRat`.

Topologise the rationals by declaring open the empty set and the complements of the sets that are
compact for the usual topology of `ℚ`. Every open set is open for the usual topology.

* Translations preserve usual compactness, so they are homeomorphisms and the space is
  homogeneous.
* The space is compact: an open cover has a nonempty member whose complement is usually compact,
  and that complement is covered by finitely many of the (usually open) members.
* It is not core-compact. Take `U = ℚ \ {0}` and `1 ∈ V ⊆ U` open. The complement of `V` is
  usually compact, hence has empty usual interior, so `V` contains a sequence `vₘ → 0`. The open
  sets `Wₙ = ℚ \ ({0} ∪ {vₘ : m ≥ n})` cover `U`, but finitely many of them miss some `vₘ ∈ V`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The rationals, to be given the topology whose nonempty open sets are the complements of the
usually compact sets. -/
def CocompactRat : Type := ℚ

namespace CocompactRat

/-- A rational number as a point of `CocompactRat`. -/
def ofRat : ℚ → CocompactRat := id

/-- A point of `CocompactRat` as a rational number. -/
def toRat : CocompactRat → ℚ := id

/-- Nonempty open sets are complements of sets compact in the usual topology of `ℚ`. -/
instance instTopologicalSpace : TopologicalSpace CocompactRat where
  IsOpen U := U = ∅ ∨ IsCompact (ofRat ⁻¹' U)ᶜ
  isOpen_univ := Or.inr (by simp)
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hU
    · exact Or.inl (empty_inter V)
    rcases hV with rfl | hV
    · exact Or.inl (inter_empty U)
    exact Or.inr (by rw [preimage_inter, compl_inter]; exact hU.union hV)
  isOpen_sUnion S hS := by
    by_cases h : ∀ U ∈ S, U = ∅
    · exact Or.inl (sUnion_eq_empty.mpr h)
    push Not at h
    obtain ⟨U, hUS, hne⟩ := h
    have hU : IsCompact (ofRat ⁻¹' U)ᶜ := (hS U hUS).resolve_left hne.ne_empty
    refine Or.inr (hU.of_isClosed_subset ?_
      (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hUS))))
    rw [preimage_sUnion, compl_iUnion₂]
    refine isClosed_biInter fun W hW ↦ ?_
    rcases hS W hW with rfl | hW
    · simp
    · exact hW.isClosed

/-- Open sets of `CocompactRat` are open in the usual topology of `ℚ`. -/
theorem isOpen_rat {U : Set CocompactRat} (hU : IsOpen U) : IsOpen (ofRat ⁻¹' U) := by
  rcases hU with rfl | hU
  · simp
  · simpa using hU.isClosed.isOpen_compl

/-- A homeomorphism of `ℚ` is continuous for the cocompact-complement topology. -/
theorem continuous_of_homeomorph (e : ℚ ≃ₜ ℚ) : Continuous (ofRat ∘ e ∘ toRat) := by
  refine continuous_def.mpr fun U hU ↦ ?_
  rcases hU with rfl | hU
  · exact Or.inl preimage_empty
  · refine Or.inr ?_
    change IsCompact (e ⁻¹' (ofRat ⁻¹' U))ᶜ
    rw [← preimage_compl]
    exact e.isCompact_preimage.mpr hU

/-- A homeomorphism of `ℚ` as a homeomorphism of `CocompactRat`. -/
def lift (e : ℚ ≃ₜ ℚ) : CocompactRat ≃ₜ CocompactRat where
  toFun := ofRat ∘ e ∘ toRat
  invFun := ofRat ∘ e.symm ∘ toRat
  left_inv x := e.symm_apply_apply (toRat x)
  right_inv x := e.apply_symm_apply (toRat x)
  continuous_toFun := continuous_of_homeomorph e
  continuous_invFun := continuous_of_homeomorph e.symm

theorem homogeneousSpace : TopologyByExample.HomogeneousSpace CocompactRat :=
  ⟨fun x y ↦ ⟨lift (Homeomorph.addRight (toRat y - toRat x)), by
    change ofRat (toRat x + (toRat y - toRat x)) = y
    rw [add_sub_cancel]
    rfl⟩⟩

instance : CompactSpace CocompactRat := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_univ (ofRat 0)))
  have hK : IsCompact (ofRat ⁻¹' U i₀)ᶜ := (hU i₀).resolve_left (Set.nonempty_of_mem hi₀).ne_empty
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun i ↦ ofRat ⁻¹' U i)
    (fun i ↦ isOpen_rat (hU i)) (fun x _ ↦ by simpa using hcov (mem_univ (ofRat x)))
  refine ⟨insert i₀ t, fun x _ ↦ ?_⟩
  by_cases hx : x ∈ U i₀
  · exact mem_biUnion (Finset.mem_insert_self _ _) hx
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht (show toRat x ∈ (ofRat ⁻¹' U i₀)ᶜ from hx))
    exact mem_biUnion (Finset.mem_insert_of_mem hi) hxi

theorem not_coreCompactSpace : ¬ TopologyByExample.CoreCompactSpace CocompactRat := by
  intro hcc
  let U : Set CocompactRat := toRat ⁻¹' {(0 : ℚ)}ᶜ
  have hUo : IsOpen U := Or.inr (by
    change IsCompact ({(0 : ℚ)}ᶜ)ᶜ
    rw [compl_compl]
    exact isCompact_singleton)
  obtain ⟨V, hVo, h1V, hVU, hway⟩ := hcc.exists_wayBelowOpen U hUo (ofRat 1)
    (show (1 : ℚ) ∈ ({(0 : ℚ)}ᶜ : Set ℚ) by simp)
  have hK : IsCompact (ofRat ⁻¹' V)ᶜ := hVo.resolve_left (Set.nonempty_of_mem h1V).ne_empty
  have hd : Dense (ofRat ⁻¹' V) := by simpa using Rat.dense_compl_compact hK
  obtain ⟨v, hvV, hv⟩ := mem_closure_iff_seq_limit.mp (hd.closure_eq ▸ mem_univ (0 : ℚ))
  let W : ℕ → Set CocompactRat := fun n ↦ toRat ⁻¹' (insert (0 : ℚ) (range fun m ↦ v (m + n)))ᶜ
  have hWo : ∀ n, IsOpen (W n) := fun n ↦ Or.inr (by
    change IsCompact ((insert (0 : ℚ) (range fun m ↦ v (m + n)))ᶜᶜ)
    rw [compl_compl]
    exact (hv.comp (tendsto_add_atTop_nat n)).isCompact_insert_range)
  have hcov : U ⊆ ⋃₀ range W := by
    intro x hx
    have hx0 : toRat x ≠ 0 := hx
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      (hv.eventually (isOpen_compl_singleton.mem_nhds (Ne.symm hx0)))
    refine ⟨W N, mem_range_self N, ?_⟩
    change toRat x ∉ insert (0 : ℚ) (range fun m ↦ v (m + N))
    rintro (h | ⟨m, hm⟩)
    · exact hx0 h
    · exact hN (m + N) (Nat.le_add_left N m) hm
  obtain ⟨ℱ, hℱW, hℱ, hVℱ⟩ := hway (range W) (by rintro _ ⟨n, rfl⟩; exact hWo n) hcov
  have hev : ∀ W' ∈ ℱ, ∀ᶠ m in atTop, ofRat (v m) ∉ W' := by
    intro W' hW'
    obtain ⟨n, rfl⟩ := hℱW hW'
    refine eventually_atTop.mpr ⟨n, fun m hm h ↦ h (Or.inr ⟨m - n, ?_⟩)⟩
    change v (m - n + n) = v m
    rw [Nat.sub_add_cancel hm]
  obtain ⟨m, hm⟩ := ((eventually_all_finite hℱ).mpr hev).exists
  obtain ⟨W', hW'ℱ, hvW'⟩ := hVℱ (hvV m)
  exact hm W' hW'ℱ hvW'

end CocompactRat

end TopologyByExample
