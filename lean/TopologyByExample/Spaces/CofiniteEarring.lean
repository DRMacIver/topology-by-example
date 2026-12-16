/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteHomotopyExamples
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# A Noetherian space that is not semilocally simply connected

Restricting the nonempty opens of the four-point circle earring to the
cofinite ones preserves all continuous maps from locally path connected
spaces, in particular contractions of loops.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CofiniteEarring

open FiniteCircleEarring.Space

/-- The same underlying points as in the shrinking bouquet, with a coarser topology. -/
structure Space where
  /-- The underlying point in the original bouquet. -/
  val : FiniteCircleEarring.Space

instance : Nonempty Space := ⟨⟨hub⟩⟩

private theorem injective : Function.Injective Space.val := by
  rintro ⟨x⟩ ⟨y⟩
  exact congrArg Space.mk

instance : Countable Space := injective.countable

instance : Infinite Space :=
  Infinite.of_injective (fun x ↦ Space.mk x) (fun _ _ h ↦ congrArg Space.val h)

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (Space.mk ⁻¹' U) ∧ (U.Nonempty → Uᶜ.Finite)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    rw [compl_inter]
    exact (hu.2 h.left).union (hv.2 h.right)
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hs _ hU).1
    rintro ⟨x, U, hU, hx⟩
    exact ((hs _ hU).2 ⟨x, hx⟩).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hU))

/-- The space has countably infinitely many points. -/
theorem countablyInfinite : Cardinal.mk Space = Cardinal.aleph0 := Cardinal.mk_eq_aleph0 _

private theorem continuous_from_cofinite : Continuous (@CofiniteTopology.of Space).symm := by
  apply continuous_def.mpr
  intro U hU
  refine CofiniteTopology.isOpen_iff.mpr fun ⟨x, hx⟩ ↦ ?_
  exact (hU.2 ⟨_, hx⟩).preimage (CofiniteTopology.of.symm.injective.injOn)

/-- All nonempty open sets are cofinite, so the space is Noetherian. -/
theorem noetherian : NoetherianSpace Space :=
  noetherianSpace_of_surjective _ continuous_from_cofinite CofiniteTopology.of.symm.surjective

/-- Any two nonempty open sets meet. -/
theorem hyperconnected : PreirreducibleSpace Space := by
  have ho : IsPreirreducible (univ : Set (CofiniteTopology Space)) :=
    PreirreducibleSpace.isPreirreducible_univ
  have h := ho.image _ continuous_from_cofinite.continuousOn
  rw [image_univ, CofiniteTopology.of.symm.surjective.range_eq] at h
  exact ⟨h⟩

private theorem continuous_mk : Continuous Space.mk :=
  continuous_def.mpr fun _ hU ↦ hU.1

/-- Paths in the original topology are still continuous. -/
theorem pathConnected : PathPreconnectedSpace Space := by
  have := FiniteCircleEarring.pathConnected
  have : PathConnectedSpace FiniteCircleEarring.Space := PathPreconnectedSpace.pathConnectedSpace
  exact ⟨fun x y ↦ (PathConnectedSpace.joined x.val y.val).map continuous_mk⟩

private def label : FiniteCircleEarring.Space → CofiniteTopology ℕ
  | hub => CofiniteTopology.of 0
  | left n | right n | tip n => CofiniteTopology.of n

private def off (V : Set (CofiniteTopology ℕ)) : Set Space :=
  {x | x.val ≠ hub ∧ label x.val ∈ V}

private theorem off_finite {V : Set (CofiniteTopology ℕ)} (hV : Vᶜ.Finite) :
    (off V)ᶜ.Finite := by
  let A := CofiniteTopology.of ⁻¹' Vᶜ
  have ha : A.Finite := hV.preimage CofiniteTopology.of.injective.injOn
  refine ((ha.image (Space.mk ∘ tip)).union
    ((ha.image (Space.mk ∘ left)).union (ha.image (Space.mk ∘ right)))).insert
      (Space.mk hub) |>.subset ?_
  rintro ⟨_ | n | n | n⟩ h
  · exact Or.inl rfl
  · exact Or.inr (Or.inl ⟨n, fun hn ↦ h ⟨by simp, hn⟩, rfl⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨n, fun hn ↦ h ⟨by simp, hn⟩, rfl⟩))
  exact Or.inr (Or.inr (Or.inr ⟨n, fun hn ↦ h ⟨by simp, hn⟩, rfl⟩))

private theorem off_open {V : Set (CofiniteTopology ℕ)} (hV : IsOpen V) :
    IsOpen (off V) := by
  refine ⟨⟨fun n h ↦ ?_, ?_⟩, ?_⟩
  · rcases h with h | h
    · exact (h.1 rfl).elim
    exact ⟨⟨by simp, h.2⟩, by simp, h.2⟩
  · intro h
    exact (h.1 rfl).elim
  rintro ⟨x, hx⟩
  exact off_finite (CofiniteTopology.isOpen_iff.mp hV ⟨label x.val, hx.2⟩)

private theorem constant_branch {Z : Type*} [TopologicalSpace Z] [PathConnectedSpace Z]
    (f : C(Z, Space)) (hf : ∀ z, (f z).val ≠ hub) (z w : Z) :
    label (f z).val = label (f w).val := by
  have hc : Continuous (fun z ↦ label (f z).val) := by
    apply continuous_def.mpr
    intro V hV
    have he : (fun z ↦ label (f z).val) ⁻¹' V = f ⁻¹' off V := by
      ext x
      simp [off, hf]
    rw [he]
    exact (off_open hV).preimage f.continuous
  exact TotallyPathDisconnectedSpace.eq_of_joined _ _ ((PathConnectedSpace.joined z w).map hc)

/-- Continuous maps from locally path connected spaces remain continuous for
the original bouquet topology. -/
theorem lift {Z : Type*} [TopologicalSpace Z] [LocallyPathConnectedSpace Z] (f : C(Z, Space)) :
    Continuous (Space.val ∘ f) := by
  apply continuous_def.mpr
  intro U hU
  by_cases hu : hub ∈ U
  · have ho : IsOpen (Space.val ⁻¹' U) :=
      ⟨hU, fun _ ↦ (hU.2 hu).preimage injective.injOn⟩
    exact ho.preimage f.continuous
  apply isOpen_iff_mem_nhds.mpr
  intro z hz
  have hz' : (f z).val ≠ hub := fun he ↦ hu (he ▸ (show (f z).val ∈ U from hz))
  have hd := (off_open (isOpen_univ (X := CofiniteTopology ℕ))).preimage f.continuous
  obtain ⟨K, ⟨hk, hzk, hp⟩, hK⟩ := (isOpen_isPathConnected_basis z).mem_iff.mp
    (hd.mem_nhds (show z ∈ f ⁻¹' off univ from ⟨hz', trivial⟩))
  have := isPathConnected_iff_pathConnectedSpace.mp hp
  let g : C(K, Space) := ⟨fun x ↦ f x, f.continuous.comp continuous_subtypeVal⟩
  let n := label (f z).val
  let W := Space.val ⁻¹' U ∪ off {n}ᶜ
  have hw : IsOpen W := by
    refine ⟨hU.union (off_open (isOpen_compl_iff.mpr isClosed_singleton)).1, fun _ ↦ ?_⟩
    exact (off_finite (V := {n}ᶜ) (by simp)).subset (compl_subset_compl.mpr subset_union_right)
  refine Filter.mem_of_superset (Filter.inter_mem (hk.mem_nhds hzk)
    ((hw.preimage f.continuous).mem_nhds (show z ∈ f ⁻¹' W from Or.inl hz))) ?_
  rintro w ⟨hwk, hw⟩
  rcases hw with h | h
  · exact h
  have he := constant_branch g (fun x ↦ (hK x.property).1) ⟨w, hwk⟩ ⟨z, hzk⟩
  exact (h.2 he).elim

/-- A contraction of a small loop in the coarser space would also be
a contraction in the original topology. -/
theorem not_semiSimple : ¬LocalHomotopy.SemiSimple Space := by
  intro h
  apply FiniteCircleEarring.not_semiSimple
  intro x
  obtain ⟨V, hv, hc⟩ := h ⟨x⟩
  refine ⟨Space.mk ⁻¹' V, continuous_mk.continuousAt.preimage_mem_nhds hv, fun p hp ↦ ?_⟩
  obtain ⟨H⟩ := hc (p.map continuous_mk) hp
  have : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  exact ⟨{
    toFun := fun t ↦ (H t).val
    continuous_toFun := lift H.toContinuousMap
    map_zero_left := fun t ↦ congrArg Space.val (H.apply_zero t)
    map_one_left := fun t ↦ congrArg Space.val (H.apply_one t)
    prop' := fun t u hu ↦ congrArg Space.val (H.prop' t u hu)
  }⟩

end TopologyByExample.CofiniteEarring
