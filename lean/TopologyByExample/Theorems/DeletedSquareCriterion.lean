/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeletedSquareSupport
public import Mathlib.Topology.Metrizable.Real
import Mathlib.Analysis.Real.Cardinality

/-!
# Necessity of accumulation for matchings of isolated points

If an uncountable matching of isolated points has no accumulation point off the diagonal,
its pairs form a locally finite family of open singletons in the deleted square. Arbitrary
real labels on these points extend continuously by zero. Together with the countable
support theorem this gives a criterion for functional countability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology Cardinal

namespace TopologyByExample.DeletedSquare

variable {D X : Type} [TopologicalSpace X] [T2Space X] {j : D → X}

private theorem labels (ι : Type) [Uncountable ι] : ∃ g : ι → ℝ, ¬ (range g).Countable := by
  rcases le_total (#ι) (#ℝ) with h | h
  · obtain ⟨g⟩ := (Cardinal.le_def _ _).mp h
    refine ⟨g, fun hc ↦ not_countable_univ (α := ι) ?_⟩
    apply (hc.preimage g.injective).mono
    exact fun i _ ↦ ⟨i, rfl⟩
  obtain ⟨g⟩ := (Cardinal.le_def _ _).mp h
  refine ⟨invFun g, fun hc ↦ not_countable_univ (α := ℝ) ?_⟩
  apply hc.mono
  exact fun x _ ↦ ⟨g x, leftInverse_invFun g.injective x⟩

/-- In a T₁ space, an uncountable locally finite family of distinct open singletons
prevents functional countability. -/
theorem uncountable_range_of_locally_finite {Z ι : Type} [TopologicalSpace Z] [T1Space Z]
    [Uncountable ι] {v : ι → Z} (hv : Injective v) (ho : ∀ i, IsOpen ({v i} : Set Z))
    (hl : ∀ z : Z, ∃ U ∈ 𝓝 z, (v ⁻¹' U).Finite) :
    ∃ f : C(Z, ℝ), ¬ (range f).Countable := by
  obtain ⟨g, hg⟩ := labels ι
  let f := extend v g (fun _ ↦ 0)
  have hc : Continuous f := by
    apply continuous_iff_continuousAt.mpr
    intro z
    by_cases hz : z ∈ range v
    · obtain ⟨i, rfl⟩ := hz
      apply ContinuousAt.congr (continuousAt_const (y := f (v i)))
      filter_upwards [(ho i).mem_nhds (mem_singleton _)] with w hw
      exact congrArg f (mem_singleton_iff.mp hw).symm
    obtain ⟨U, hu, hf⟩ := hl z
    have h : (v '' (v ⁻¹' U))ᶜ ∈ 𝓝 z :=
      (hf.image v).isClosed.isOpen_compl.mem_nhds fun e ↦ hz (image_subset_range _ _ e)
    apply ContinuousAt.congr (continuousAt_const (y := 0))
    filter_upwards [hu, h] with w hw h'
    exact (extend_apply' g (fun _ ↦ 0) w (by
      rintro ⟨i, rfl⟩
      exact h' ⟨i, hw, rfl⟩)).symm
  refine ⟨⟨f, hc⟩, fun h ↦ hg (h.mono ?_)⟩
  rintro _ ⟨i, rfl⟩
  exact ⟨v i, hv.extend_apply g (fun _ ↦ 0) i⟩

/-- If the deleted square is functionally countable, every uncountable matching of
isolated points accumulates off the diagonal. Density is unnecessary in this direction. -/
theorem matchingsAccumulate_of_countable_range (hj : Injective j)
    (ho : ∀ i, IsOpen ({j i} : Set X)) (hc : ∀ f : C(Off X, ℝ), (range f).Countable) :
    MatchingsAccumulate j := by
  intro ι _ x y hx _ hn
  let v (i : ι) : Off X := ⟨(j (x i), j (y i)), fun e ↦ hn i (hj e)⟩
  have hv : Injective v := fun _ _ h ↦ hx (hj (congrArg (fun p : Off X ↦ p.val.1) h))
  have hopen (i : ι) : IsOpen ({v i} : Set (Off X)) := by
    have he : ({v i} : Set (Off X)) =
        Subtype.val ⁻¹' (({j (x i)} : Set X) ×ˢ {j (y i)}) := by
      ext p
      exact ⟨fun h ↦ by rw [mem_singleton_iff.mp h]; exact ⟨rfl, rfl⟩,
        fun h ↦ Subtype.ext (Prod.ext h.1 h.2)⟩
    rw [he]
    exact ((ho _).prod (ho _)).preimage continuous_subtypeVal
  by_contra! h
  have hl (p : Off X) : ∃ U ∈ 𝓝 p, (v ⁻¹' U).Finite := by
    obtain ⟨U, hu, hf⟩ := h p.val.1 p.val.2 p.property
    exact ⟨_, continuous_subtypeVal.continuousAt.preimage_mem_nhds hu, hf⟩
  obtain ⟨f, hf⟩ := uncountable_range_of_locally_finite hv hopen hl
  exact hf (hc f)

/-- An exact matching criterion for a deleted square to be functionally countable. -/
theorem countable_range_iff (hj : Injective j)
    (ho : ∀ i, IsOpen ({j i} : Set X)) (hd : Dense (range j)) {p : X} (hp : ∀ i, j i ≠ p)
    (ht : Tendsto (id : X → X) cocountable (𝓝 p)) :
    (∀ f : C(Off X, ℝ), (range f).Countable) ↔ MatchingsAccumulate j :=
  ⟨matchingsAccumulate_of_countable_range hj ho,
    fun hm ↦ hm.countable_range_metrizable hj hd hp ht⟩

end TopologyByExample.DeletedSquare
