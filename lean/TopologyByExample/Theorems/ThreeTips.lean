/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Analysis.Normed.Group.Uniform

/-!
# Three points at infinity

Two of the points have neighbourhoods covering complementary parts
of the tail of a height function. The third has cocountable neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.ThreeTips

/-- The levels omitted from the tails at the two points. -/
noncomputable def levels (b : Bool) : Set ℝ :=
  (fun x : ℝ ↦ x - if b then 1 / 2 else 0) ⁻¹' range Int.cast

theorem closed_levels (b : Bool) : IsClosed (levels b) :=
  Real.isClosed_range_intCast.preimage (continuous_id.sub continuous_const)

theorem above (b : Bool) (r : ℝ) : ∃ s ∈ levels b, r < s := by
  obtain ⟨m, hm⟩ := exists_int_gt (r - if b then 1 / 2 else 0)
  exact ⟨m + (if b then 1 / 2 else (0 : ℝ)), ⟨m, (add_sub_cancel_right _ _).symm⟩,
    sub_lt_iff_lt_add.mp hm⟩

theorem disjoint_levels : Disjoint (levels false) (levels true) := by
  rw [disjoint_left]
  rintro x ⟨m, hm⟩ ⟨n, hn⟩
  simp only [Bool.false_eq_true, ↓reduceIte, sub_zero] at hm hn
  have h : (2 : ℝ) * m = 2 * n + 1 := by linarith
  have he : (2 : ℤ) * m = 2 * n + 1 := by exact_mod_cast h
  omega

variable {X : Type}

/-- Adjoin the cocountable point and the two points at the ends of the tails. -/
def Space (_f : X → ℝ) := X ⊕ Option Bool

variable (f : X → ℝ)

/-- The original copy. -/
def old (x : X) : Space f := Sum.inl x

/-- The points outside the original copy. -/
def tip (i : Option Bool) : Space f := Sum.inr i

theorem old_injective : Function.Injective (old f) := Sum.inl_injective

theorem tip_injective : Function.Injective (tip f) := Sum.inr_injective

@[simp] theorem old_ne_tip (x : X) (i) : old f x ≠ tip f i := by intro h; cases h

@[simp] theorem tip_ne_old (i) (x : X) : tip f i ≠ old f x := (old_ne_tip f x i).symm

variable [TopologicalSpace X]

instance : TopologicalSpace (Space f) where
  IsOpen U := IsOpen (old f ⁻¹' U) ∧ (tip f none ∈ U → (old f ⁻¹' U)ᶜ.Countable) ∧
    ∀ b, tip f (some b) ∈ U → ∃ r : ℝ, ∀ x, r < f x → f x ∉ levels b → old f x ∈ U
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_, fun b hb ↦ ?_⟩
    · rw [preimage_inter, compl_inter]
      exact (hu.2.1 h.1).union (hv.2.1 h.2)
    obtain ⟨r, hr⟩ := hu.2.2 b hb.1
    obtain ⟨s, hs⟩ := hv.2.2 b hb.2
    exact ⟨max r s, fun x hx hn ↦
      ⟨hr x ((le_max_left _ _).trans_lt hx) hn, hs x ((le_max_right _ _).trans_lt hx) hn⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro ⟨U, hu, ht⟩
      exact ((hs U hu).2.1 ht).mono
        (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hu)))
    · rintro b ⟨U, hu, ht⟩
      obtain ⟨r, hr⟩ := (hs U hu).2.2 b ht
      exact ⟨r, fun x hx hn ↦ subset_sUnion_of_mem hu (hr x hx hn)⟩

theorem isOpen_iff {U : Set (Space f)} :
    IsOpen U ↔ IsOpen (old f ⁻¹' U) ∧ (tip f none ∈ U → (old f ⁻¹' U)ᶜ.Countable) ∧
      ∀ b, tip f (some b) ∈ U → ∃ r : ℝ, ∀ x, r < f x → f x ∉ levels b → old f x ∈ U :=
  Iff.rfl

theorem old_embedding : IsOpenEmbedding (old f) := by
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1)
    (old_injective f) fun U hu ↦ ?_
  rw [isOpen_iff, preimage_image_eq _ (old_injective f)]
  exact ⟨hu, by simp [mem_image], by simp [mem_image]⟩

instance [T1Space X] : T1Space (Space f) where
  t1 z := by
    rw [← isOpen_compl_iff, isOpen_iff]
    cases z with
    | inl y =>
      change IsOpen (old f ⁻¹' {old f y}ᶜ) ∧ _
      have he : old f ⁻¹' {old f y}ᶜ = {y}ᶜ := by
        ext; simp [(old_injective f).eq_iff]
      refine ⟨he.symm ▸ isClosed_singleton.isOpen_compl, ?_, ?_⟩
      · change _ → (old f ⁻¹' {old f y}ᶜ)ᶜ.Countable
        simp [he]
      intro _ _
      exact ⟨f y, fun x h _ hx ↦ h.ne ((congrArg f ((old_injective f) hx)).symm)⟩
    | inr i =>
      have he : old f ⁻¹' {tip f i}ᶜ = univ := by ext; simp
      refine ⟨he.symm ▸ isOpen_univ, ?_, ?_⟩
      · change _ → (old f ⁻¹' {tip f i}ᶜ)ᶜ.Countable
        simp [he]
      exact fun _ _ ↦ ⟨0, fun x _ _ ↦ old_ne_tip f x i⟩

/-- A neighbourhood of each tail point suffices above some height. -/
theorem compact (hc : ∀ r : ℝ, IsCompact {x | f x ≤ r}) : CompactSpace (Space f) := by
  classical
  refine ⟨isCompact_iff_finite_subcover.mpr fun {ι} U ho hu ↦ ?_⟩
  choose g hg using fun i ↦ mem_iUnion.mp (hu (mem_univ (tip f i)))
  choose r hr using fun b ↦ ((isOpen_iff f).mp (ho _)).2.2 b (hg (some b))
  let R := max (r false) (r true)
  obtain ⟨s, hs⟩ := ((hc R).image (old_embedding f).continuous).elim_finite_subcover
    U ho ((subset_univ _).trans hu)
  refine ⟨s ∪ Finset.univ.image g, fun z _ ↦ ?_⟩
  have mem (i) : g i ∈ s ∪ Finset.univ.image g :=
    Finset.mem_union.mpr (Or.inr (Finset.mem_image_of_mem _ (Finset.mem_univ i)))
  cases z with
  | inr i => exact mem_iUnion₂.mpr ⟨g i, mem i, hg i⟩
  | inl x =>
    by_cases hx : f x ≤ R
    · obtain ⟨i, hi, hz⟩ := mem_iUnion₂.mp (hs (mem_image_of_mem _ hx))
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hz⟩
    have hh := lt_of_not_ge hx
    by_cases hf : f x ∈ levels false
    · exact mem_iUnion₂.mpr ⟨_, mem (some true), hr true x ((le_max_right _ _).trans_lt hh)
        (disjoint_left.mp disjoint_levels hf)⟩
    exact mem_iUnion₂.mpr ⟨_, mem (some false), hr false x ((le_max_left _ _).trans_lt hh) hf⟩

end TopologyByExample.ThreeTips
