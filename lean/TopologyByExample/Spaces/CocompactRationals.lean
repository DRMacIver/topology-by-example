/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Instances.RatLemmas
public import Mathlib.Topology.Sequences

/-!
# The cocompact topology on the rationals

The space `TopologyByExample.CocompactRationals`.

On the rationals, declare a set open if it is empty or its complement is compact in the usual
topology. Call the resulting space `CocompactRationals`.

* It is compact: one member of an open cover leaves a usually compact remainder, which finitely
  many members cover, because every open set of `CocompactRat` is usually open.
* Translations of `ℚ` preserve usual compactness, so they are homeomorphisms of `CocompactRat`,
  which is therefore homogeneous; being compact, it is locally relatively compact.
* A compact subset `K` of `CocompactRat` is usually closed: if `c n ∈ K` converge usually to
  `z ∉ K`, the sets complementary to `{z} ∪ {c n | n ≥ m}` are open, increase with `m` and cover
  `K`, but none contains `K`.
* It is not locally compact: a compact neighbourhood of `0` missing `1` would be usually closed,
  and its usual open complement, which contains `1`, would lie in the usually compact complement of
  an open set; but compact subsets of `ℚ` have empty interior.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The rationals, to be given the cocompact topology. -/
def CocompactRationals : Type := ℚ

namespace CocompactRationals

/-- The identification of the rationals with `CocompactRationals`. -/
def ofRat : ℚ ≃ CocompactRationals := Equiv.refl ℚ

/-- If every member of `S` is empty or has usually compact complement, then the complement of the
union of `S` is usually closed. -/
theorem isClosed_preimage_compl_sUnion (S : Set (Set CocompactRationals))
    (h : ∀ U ∈ S, U = ∅ ∨ IsCompact (ofRat ⁻¹' Uᶜ)) :
    IsClosed (ofRat ⁻¹' (⋃₀ S)ᶜ) := by
  rw [compl_sUnion, preimage_sInter]
  refine isClosed_biInter fun V hV ↦ ?_
  obtain ⟨U, hU, rfl⟩ := hV
  rcases h U hU with rfl | hc
  · simp
  · exact hc.isClosed

/-- The open sets are the empty set and the sets whose complement is compact in the usual
topology of `ℚ`. -/
instance : TopologicalSpace CocompactRationals where
  IsOpen U := U = ∅ ∨ IsCompact (ofRat ⁻¹' Uᶜ)
  isOpen_univ := Or.inr (by simp)
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hU
    · exact Or.inl (empty_inter V)
    rcases hV with rfl | hV
    · exact Or.inl (inter_empty U)
    refine Or.inr ?_
    rw [compl_inter, preimage_union]
    exact hU.union hV
  isOpen_sUnion S h := by
    by_cases hS : ∀ U ∈ S, U = ∅
    · exact Or.inl (sUnion_eq_empty.2 hS)
    obtain ⟨U, hU, hne⟩ : ∃ U ∈ S, U ≠ ∅ := by
      by_contra hc
      exact hS fun U hU ↦ by_contra fun hne ↦ hc ⟨U, hU, hne⟩
    refine Or.inr ((h U hU).resolve_left hne |>.of_isClosed_subset
      (isClosed_preimage_compl_sUnion S h) ?_)
    exact preimage_mono (compl_subset_compl.2 (subset_sUnion_of_mem hU))

/-- The open sets of `CocompactRationals`. -/
theorem isOpen_iff {U : Set CocompactRationals} : IsOpen U ↔ U = ∅ ∨ IsCompact (ofRat ⁻¹' Uᶜ) :=
  Iff.rfl

/-- A set whose complement is compact in the usual topology is open. -/
theorem isOpen_of_isCompact {U : Set CocompactRationals} (h : IsCompact (ofRat ⁻¹' Uᶜ)) :
    IsOpen U :=
  Or.inr h

/-- Every open set of `CocompactRationals` is open in the usual topology. -/
theorem continuous_ofRat : Continuous ofRat := by
  refine continuous_def.2 fun U hU ↦ ?_
  rcases hU with rfl | hU
  · simp
  · rw [← isClosed_compl_iff, ← preimage_compl]
    exact hU.isClosed

/-- A homeomorphism of `ℚ` induces a homeomorphism of `CocompactRationals`. -/
def homeomorph (h : ℚ ≃ₜ ℚ) : CocompactRationals ≃ₜ CocompactRationals :=
  have key : ∀ h : ℚ ≃ₜ ℚ, Continuous (ofRat ∘ h ∘ ofRat.symm) := fun h ↦ by
    refine continuous_def.2 fun U hU ↦ ?_
    rcases hU with rfl | hU
    · exact Or.inl (preimage_empty)
    refine Or.inr ?_
    have : ofRat ⁻¹' (ofRat ∘ h ∘ ofRat.symm ⁻¹' U)ᶜ = h ⁻¹' (ofRat ⁻¹' Uᶜ) := rfl
    rw [this]
    exact h.isCompact_preimage.2 hU
  { toEquiv := (ofRat.symm.trans h.toEquiv).trans ofRat
    continuous_toFun := key h
    continuous_invFun := key h.symm }

/-- `CocompactRationals` is compact. -/
instance : CompactSpace CocompactRationals := by
  classical
  refine ⟨isCompact_of_finite_subcover fun U hUo hcov ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ (ofRat 0)))
  have hK : IsCompact (ofRat '' (ofRat ⁻¹' (U i)ᶜ)) :=
    ((hUo i).resolve_left (ne_of_mem_of_not_mem' hi (notMem_empty _))).image continuous_ofRat
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo fun x hx ↦ hcov (mem_univ x)
  refine ⟨insert i t, fun x _ ↦ ?_⟩
  by_cases hx : x ∈ U i
  · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self _ _, hx⟩
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (ht ⟨ofRat.symm x, hx, ofRat.apply_symm_apply x⟩)
    exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hxj⟩

/-- `CocompactRationals` is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace CocompactRationals :=
  ⟨fun x y ↦ ⟨homeomorph (Homeomorph.addRight (ofRat.symm y - ofRat.symm x)), by
    change ofRat (ofRat.symm x + (ofRat.symm y - ofRat.symm x)) = y
    rw [add_sub_cancel, Equiv.apply_symm_apply]⟩⟩

/-- `CocompactRationals` is locally relatively compact. -/
theorem locallyRelativelyCompactSpace : LocallyRelativelyCompactSpace CocompactRationals :=
  ⟨fun _ ↦ ⟨univ, isOpen_univ, mem_univ _, isCompact_univ.of_isClosed_subset isClosed_closure
    (subset_univ _)⟩⟩

/-- A compact subset of `CocompactRationals` is closed in the usual topology of `ℚ`. -/
theorem isClosed_preimage_of_isCompact {K : Set CocompactRationals} (hK : IsCompact K) :
    IsClosed (ofRat ⁻¹' K) := by
  refine closure_subset_iff_isClosed.1 fun z hz ↦ ?_
  by_contra hzK
  obtain ⟨c, hcK, hc⟩ := mem_closure_iff_seq_limit.1 hz
  let T : ℕ → Set ℚ := fun m ↦ insert z (range fun n ↦ c (n + m))
  have hT : ∀ m, IsCompact (T m) := fun m ↦
    (hc.comp (tendsto_add_atTop_nat m)).isCompact_insert_range
  let V : ℕ → Set CocompactRationals := fun m ↦ (ofRat '' T m)ᶜ
  have hVo : ∀ m, IsOpen (V m) := fun m ↦ isOpen_of_isCompact (by
    rw [compl_compl, ofRat.preimage_image]; exact hT m)
  have hcov : K ⊆ ⋃ m, V m := by
    intro k hk
    have hkz : ofRat.symm k ≠ z := fun h ↦ hzK (by
      change ofRat z ∈ K; rw [← h, Equiv.apply_symm_apply]; exact hk)
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hc.eventually_ne hkz.symm)
    refine mem_iUnion.2 ⟨N, fun ⟨q, hq, hqk⟩ ↦ ?_⟩
    have hq' : q = ofRat.symm k := by rw [← hqk, Equiv.symm_apply_apply]
    rcases hq with hq | ⟨n, hn⟩
    · exact hkz (hq' ▸ hq)
    · exact hN (n + N) (Nat.le_add_left N n) (hn.trans hq')
  have hdir : Directed (· ⊆ ·) V := by
    refine Monotone.directed_le fun m m' hmm' ↦ compl_subset_compl.2 (image_mono ?_)
    rintro q (hq | ⟨n, rfl⟩)
    · exact Or.inl hq
    · exact Or.inr ⟨n + (m' - m), by simp only; congr 1; omega⟩
  obtain ⟨M, hM⟩ := hK.elim_directed_cover V hVo hcov hdir
  exact hM (hcK M) ⟨c M, Or.inr ⟨0, by simp⟩, rfl⟩

/-- `CocompactRationals` is not locally compact. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace CocompactRationals := by
  intro h
  have hn : ({ofRat 1}ᶜ : Set CocompactRationals) ∈ 𝓝 (ofRat 0) := by
    refine (isOpen_of_isCompact ?_).mem_nhds
      (mem_compl_singleton_iff.2 (ofRat.injective.ne (by norm_num)))
    rw [compl_compl, ← image_singleton, ofRat.preimage_image]
    exact isCompact_singleton
  obtain ⟨s, hs, hsn, hsc⟩ := h.local_compact_nhds _ _ hn
  obtain ⟨V, hVs, hVo, hV0⟩ := mem_nhds_iff.1 hs
  have hK : IsCompact (ofRat ⁻¹' Vᶜ) :=
    hVo.resolve_left (ne_of_mem_of_not_mem' hV0 (notMem_empty _))
  have h1 : (1 : ℚ) ∈ interior (ofRat ⁻¹' Vᶜ) := by
    refine mem_interior.2 ⟨(ofRat ⁻¹' s)ᶜ, fun q hq hqV ↦ hq (hVs hqV),
      (isClosed_preimage_of_isCompact hsc).isOpen_compl, fun h ↦ hsn h rfl⟩
  rw [Rat.interior_compact_eq_empty hK] at h1
  exact h1

end CocompactRationals

end TopologyByExample
