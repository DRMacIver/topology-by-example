/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin009
import Mathlib.Topology.TietzeExtension

/-!
# Adjunction along closed subspaces

Continuous attaching maps suffice when the set of ports is closed.
No discreteness assumption is needed. For normality first separate the
traces on the common space, then extend the separator to each piece
while prescribing its values on both closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PortAdjunction

variable {B Z Y : Type*} {P : Set Y} {attach : B → P → Z}
  [TopologicalSpace Z] [TopologicalSpace Y]

local notation "W" => PortAdjunction B Z P attach

/-- The common space embeds as a closed subspace for continuous
attaching maps on closed ports. -/
theorem isClosedEmbedding_spine_of_continuous (hP : IsClosed P)
    (ha : ∀ b, Continuous (attach b)) : IsClosedEmbedding (spine : Z → W) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_spine
    (fun _ _ h ↦ spine.inj h)
  intro S hS
  refine isClosed_iff.mpr ⟨?_, fun b ↦ ?_⟩
  · rwa [preimage_image_eq _ (fun _ _ h ↦ spine.inj h)]
  have he : copy b ⁻¹' (spine '' S : Set W) = Subtype.val '' (attach b ⁻¹' S) := by
    ext y
    by_cases h : y ∈ P
    · simp [copy, h]
    · simp [copy, h]
  rw [he]
  exact hP.isClosedEmbedding_subtypeVal.isClosedMap _ (hS.preimage (ha b))

/-- Attaching along a closed subspace by continuous maps preserves T₁. -/
theorem t1Space_of_continuous [T1Space Y] [T1Space Z] (hP : IsClosed P)
    (ha : ∀ b, Continuous (attach b)) : T1Space W where
  t1 x := by
    classical
    cases x with
    | spine z =>
      simpa only [image_singleton] using
        (isClosedEmbedding_spine_of_continuous hP ha).isClosedMap {z} isClosed_singleton
    | bulk b y =>
      refine isClosed_iff.mpr ⟨?_, fun c ↦ ?_⟩
      · convert isClosed_empty (X := Z) using 1
        ext z
        simp
      have he : copy c ⁻¹' ({bulk b y} : Set W) = {t | t = y.val ∧ c = b} := by
        ext t
        by_cases h : t ∈ P
        · have hn : t ≠ y.val := fun he ↦ y.property (he ▸ h)
          simp [copy, h, hn]
        simp [copy, h, and_comm, Subtype.ext_iff]
      rw [he]
      exact (isClosed_singleton (x := y.val)).inter
        (isClosed_const (p := c = b))

private theorem extend_separator [NormalSpace Y] (hP : IsClosed P)
    {S T : Set Y} (hS : IsClosed S) (hT : IsClosed T) (hd : Disjoint S T)
    (f : C(P, ℝ)) (h₀ : ∀ p : P, p.val ∈ S → f p = 0)
    (h₁ : ∀ p : P, p.val ∈ T → f p = 1) :
    ∃ g : C(Y, ℝ), (∀ p : P, g p = f p) ∧ EqOn g 0 S ∧ EqOn g 1 T := by
  classical
  let k (y : Y) := if h : y ∈ P then f ⟨y, h⟩ else if y ∈ S then 0 else 1
  have hk (p : P) : k p = f p := by simp [k, p.property]
  have hs : EqOn k 0 S := by
    intro y hy
    by_cases h : y ∈ P
    · exact (hk ⟨y, h⟩).trans (h₀ _ hy)
    simp [k, h, hy]
  have ht : EqOn k 1 T := by
    intro y hy
    by_cases h : y ∈ P
    · exact (hk ⟨y, h⟩).trans (h₁ _ hy)
    simp [k, h, disjoint_right.mp hd hy]
  have hc : ContinuousOn k P :=
    continuousOn_iff_continuous_domRestrict.mpr (by
      rw [show P.domRestrict k = f from funext hk]
      exact f.continuous)
  have hu := (hc.union_of_isClosed (continuousOn_const.congr hs) hP hS).union_of_isClosed
    (continuousOn_const.congr ht) (hP.union hS) hT
  let u : C(↥(P ∪ S ∪ T), ℝ) := ⟨_, continuousOn_iff_continuous_domRestrict.mp hu⟩
  obtain ⟨g, hg⟩ := u.exists_restrict_eq ((hP.union hS).union hT)
  have he {y : Y} (hy : y ∈ P ∪ S ∪ T) : g y = k y := DFunLike.congr_fun hg ⟨y, hy⟩
  exact ⟨g, fun p ↦ (he (.inl (.inl p.property))).trans (hk p),
    fun y hy ↦ (he (.inl (.inr hy))).trans (hs hy), fun y hy ↦ (he (.inr hy)).trans (ht hy)⟩

/-- An arbitrary family of copies of a normal space attached to a normal
space by continuous maps along a closed subspace yields a normal space. -/
theorem normalSpace_of_continuous [NormalSpace Y] [NormalSpace Z]
    (hP : IsClosed P) (ha : ∀ b, Continuous (attach b)) : NormalSpace W := by
  constructor
  intro S T hS hT hd
  obtain ⟨f, h₀, h₁, -⟩ := exists_continuous_zero_one_of_isClosed
    (hS.preimage continuous_spine) (hT.preimage continuous_spine) (hd.preimage spine)
  choose g hg hs ht using fun b ↦ extend_separator hP (hS.preimage (continuous_copy b))
    (hT.preimage (continuous_copy b)) (hd.preimage (copy b)) (f.comp ⟨_, ha b⟩)
    (fun p hp ↦ h₀ (by rwa [mem_preimage, copy_port] at hp))
    (fun p hp ↦ h₁ (by rwa [mem_preimage, copy_port] at hp))
  let F : W → ℝ
    | spine z => f z
    | bulk b y => g b y
  have he (b : B) : F ∘ copy b = g b := by
    funext y
    by_cases h : y ∈ P
    · rw [Function.comp_apply, copy_port b (⟨y, h⟩ : P)]
      exact (hg b ⟨y, h⟩).symm
    rw [Function.comp_apply, copy_nonport b (⟨y, h⟩ : ↥Pᶜ)]
  have hc : Continuous F := continuous_iff.mpr ⟨f.continuous, fun b ↦ by
    rw [he]
    exact (g b).continuous⟩
  refine ⟨F ⁻¹' Iio (1 / 2), F ⁻¹' Ioi (1 / 2), isOpen_Iio.preimage hc,
    isOpen_Ioi.preimage hc, ?_, ?_, disjoint_left.mpr (fun _ h k ↦ lt_asymm h k)⟩
  · rintro (z | ⟨b, y⟩) h
    · exact (show F (spine z) = 0 from h₀ h).trans_lt (by norm_num)
    exact (show F (bulk b y) = 0 from hs b
      (by rwa [mem_preimage, copy_nonport])).trans_lt (by norm_num)
  rintro (z | ⟨b, y⟩) h
  · exact (show 1 / 2 < (1 : ℝ) by norm_num).trans_eq (show 1 = F (spine z) from (h₁ h).symm)
  exact (show 1 / 2 < (1 : ℝ) by norm_num).trans_eq (show 1 = F (bulk b y) from
    (ht b (by rwa [mem_preimage, copy_nonport])).symm)

end TopologyByExample.PortAdjunction
