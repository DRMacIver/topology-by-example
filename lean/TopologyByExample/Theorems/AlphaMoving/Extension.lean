/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Repetitions
public import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.Algebra.Monoid

/-!
# Extending real assignments in a punctured compact space

Uniform shrinking at x can be recognised using only real functions.
Every assignment on an injective sequence tending to x through other
points must extend continuously to the puncture. In the reverse
direction it suffices to extend the sequence of natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] [T2Space X] {x : X} {z : ℕ → X}

/-- In the puncture shrinking neighbourhoods are locally finite. -/
theorem locallyFinite_of_shrinking {V : ℕ → Set X}
    (hv : ∀ U ∈ 𝓝 x, ∀ᶠ i in atTop, V i ⊆ U) :
    LocallyFinite (fun i ↦ (Subtype.val : ({x}ᶜ : Set X) → X) ⁻¹' V i) := by
  intro y
  obtain ⟨U, W, hu, hw, hx, hy, hd⟩ := t2_separation
    (show x ≠ y.val from (show y.val ≠ x from y.property).symm)
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hv U (hu.mem_nhds hx))
  refine ⟨Subtype.val ⁻¹' W, (hw.preimage continuous_subtypeVal).mem_nhds hy,
    (finite_Iio N).subset ?_⟩
  rintro i ⟨w, h, h'⟩
  exact lt_of_not_ge fun hi ↦ disjoint_left.mp hd (hn i hi h) h'

/-- Arbitrary values can be prescribed on an injective sequence with
shrinking neighbourhoods. The function is only required to be
continuous away from the limit. -/
theorem ShrinksTo.extend [NormalSpace X] (h : ShrinksTo x z)
    (hi : Injective z) (hn : ∀ i, z i ≠ x) (ht : Tendsto z atTop (𝓝 x)) (g : ℕ → ℝ) :
    ∃ f : X → ℝ, ContinuousOn f {x}ᶜ ∧ ∀ i, f (z i) = g i := by
  obtain ⟨V, hv, hu⟩ := h
  have hb (i) : ∃ b : C(X, ℝ), b (z i) = 1 ∧ (∀ j ≠ i, b (z j) = 0) ∧
      support b ⊆ V i := by
    let a (j : {j // j ≠ i}) := z j.val
    have ha : Tendsto a cofinite (𝓝 x) := by
      rw [← Nat.cofinite_eq_atTop] at ht
      exact ht.comp Subtype.val_injective.tendsto_cofinite
    have hc := ha.isCompact_insert_range_of_cofinite.isClosed
    have he : z i ∉ insert x (range a) := by
      rintro (he | ⟨j, he⟩)
      · exact hn i he
      exact j.property (hi he)
    have hd : Disjoint ((interior (V i))ᶜ ∪ insert x (range a)) {z i} :=
      disjoint_singleton_right.mpr fun hh ↦
        hh.elim (fun h ↦ h (mem_interior_iff_mem_nhds.mpr (hv i))) he
    obtain ⟨b, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed
      (isOpen_interior.isClosed_compl.union hc) isClosed_singleton hd
    exact ⟨b, h1 rfl, fun j hj ↦ h0 (.inr (.inr ⟨⟨j, hj⟩, rfl⟩)), fun _ hp ↦
      by_contra fun h ↦ hp (h0 (.inl (fun hm ↦ h (interior_subset hm))))⟩
  choose b h1 h0 hs using hb
  let u (i : ℕ) (y : X) := g i * b i y
  refine ⟨fun y ↦ ∑ᶠ i, u i y, continuousOn_iff_continuous_domRestrict.mpr ?_, fun n ↦ ?_⟩
  · let t (i : ℕ) (y : ({x}ᶜ : Set X)) := u i y
    have hc (i) : Continuous (t i) :=
      continuous_const.mul ((b i).continuous.comp continuous_subtypeVal)
    exact continuous_finsum hc ((locallyFinite_of_shrinking hu).subset fun i _ hy ↦
      hs i (right_ne_zero_of_mul hy))
  change (∑ᶠ i, u i (z n)) = g n
  rw [finsum_eq_single _ n]
  · exact (congrArg (g n * ·) (h1 n)).trans (mul_one _)
  intro i hi
  exact (congrArg (g i * ·) (h0 i n hi.symm)).trans (mul_zero _)

/-- For the converse, divergence along the sequence already suffices. -/
theorem shrinksTo_of_divergence [CompactSpace X] (hn : ∀ i, z i ≠ x)
    {f : X → ℝ} (hf : ContinuousOn f {x}ᶜ) (ht : Tendsto (f ∘ z) atTop atTop) :
    ShrinksTo x z := by
  refine ⟨fun i ↦ f ⁻¹' Ioi (f (z i) - 1), fun i ↦ ?_, fun U hu ↦ ?_⟩
  · have hh := hf.continuousAt (isClosed_singleton.isOpen_compl.mem_nhds (hn i))
    exact hh.preimage_mem_nhds (Ioi_mem_nhds (sub_lt_self _ zero_lt_one))
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  have hs : Vᶜ ⊆ ({x}ᶜ : Set X) := compl_subset_compl.mpr (singleton_subset_iff.mpr hx)
  obtain ⟨b, hb⟩ := (ho.isClosed_compl.isCompact.image_of_continuousOn (hf.mono hs)).bddAbove
  filter_upwards [ht.eventually (eventually_ge_atTop (b + 1))] with i hi y hy
  refine by_contra fun hn ↦ ?_
  exact (lt_of_le_of_lt (le_sub_iff_add_le.mpr hi) hy).not_ge
    (hb (mem_image_of_mem _ (show y ∈ Vᶜ from fun h ↦ hn (hv h))))

/-- On compact Hausdorff spaces the moving neighbourhood condition is
exactly extension of arbitrary real values over the puncture. -/
theorem movingOpen_iff_extension [CompactSpace X] :
    MovingOpen x ↔ ∀ z : ℕ → X, Injective z → (∀ i, z i ≠ x) → Tendsto z atTop (𝓝 x) →
      ∀ g : ℕ → ℝ, ∃ f : X → ℝ, ContinuousOn f {x}ᶜ ∧ ∀ i, f (z i) = g i := by
  refine ⟨fun h _ hi hn ht ↦ (h hn ht).extend hi hn ht,
    fun h ↦ MovingOpen.of_injective fun z hi hn ht ↦ ?_⟩
  obtain ⟨f, hf, he⟩ := h z hi hn ht Nat.cast
  exact shrinksTo_of_divergence hn hf
    (tendsto_natCast_atTop_atTop.congr' (.of_forall fun i ↦ (he i).symm))

end TopologyByExample.Alpha
