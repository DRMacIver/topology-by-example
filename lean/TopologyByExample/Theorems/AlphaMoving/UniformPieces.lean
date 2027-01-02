/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Half
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Uniformly trimming pieces of a set approaching a fibre

Suppose a set approaches the fibre. If we are given pieces of the
set converging separately to points of the fibre, and those points
converge in the fibre, we can trim each piece by a finite set to
get uniform convergence. In particular, half selection at the
collapsed fibre gives half selection at each point of the fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Motion

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x : X} {y : Y}
  {A K : Set X} {f : X → Y} {z : ℕ → X} {B : ℕ → Set X}

/-- The whole of every sufficiently late set lies in the neighbourhood. -/
def Uniform (x : X) (B : ℕ → Set X) : Prop := ∀ U ∈ 𝓝 x, ∀ᶠ i in atTop, B i ⊆ U

theorem Uniform.approaches (h : Uniform x B) (hx : x ∈ K) (hz : ∀ i, z i ∈ K)
    (ht : ∀ i, Converges (z i) (B i)) : Approaches K (⋃ i, B i) := by
  intro W hw hs
  obtain ⟨N, hn⟩ := eventually_atTop.mp (h W (hw.mem_nhds (hs hx)))
  apply ((finite_Iio N).biUnion (fun i _ ↦ ht i W (hw.mem_nhds (hs (hz i))))).subset
  rintro p ⟨hp, he⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hp
  exact mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun h' ↦ he (hn _ h' hi), hi, he⟩

theorem Uniform.converges (h : Uniform x B) (ht : ∀ i, Converges x (B i)) :
    Converges x (⋃ i, B i) := by
  intro U hu
  have he := h.approaches (mem_singleton x) (z := fun _ ↦ x) (fun _ ↦ rfl) ht
  exact (he _ isOpen_interior (singleton_subset_iff.mpr
    (mem_interior_iff_mem_nhds.mpr hu))).subset (sdiff_subset_sdiff_right interior_subset)

variable [T2Space X]

/-- Every countable list of pieces admits cofinite uniform refinements. -/
theorem Approaches.trim (h : Approaches (f ⁻¹' {y}) A) (hp : FirstFibres f)
    (hx : f x = y) (hz : Tendsto z atTop (𝓝 x)) (hm : ∀ i, f (z i) = y)
    (hc : ∀ i, (B i).Countable) (hb : ∀ i, B i ⊆ A)
    (ht : ∀ i, Converges (z i) (B i)) :
    ∃ D : ℕ → Set X, Uniform x D ∧ ∀ i, D i ⊆ B i ∧ (B i \ D i).Finite := by
  subst y
  have he (i) : ∃ s : ℕ → X, Tendsto s atTop (𝓝 (z i)) ∧
      (B i \ range s).Finite ∧ (range (f ∘ s) \ f '' A).Finite := by
    rcases (B i).finite_or_infinite with hf | hi
    · refine ⟨fun _ ↦ z i, tendsto_const_nhds, hf.sdiff, ?_⟩
      exact (finite_singleton _).subset (sdiff_subset.trans
        (range_subset_iff.mpr fun _ ↦ mem_singleton (f (z i))))
    obtain ⟨a, ha⟩ := Choice.stream_of_row (hc i) hi (ht i)
    have ha' : range a.val = B i := ha
    refine ⟨a.val, a.property.2, by rw [ha', sdiff_self]; exact finite_empty, ?_⟩
    rw [range_comp, ha', sdiff_eq_empty.mpr (image_mono (hb i))]
    exact finite_empty
  choose s hs hf he using he
  have ht' (i) : Tendsto (f ∘ s i) atTop (𝓝 (f x)) := by
    rw [← hm i]
    exact (hp.proper.continuous.tendsto _).comp (hs i)
  have hu : UniformTails (f x) (fun i ↦ f ∘ s i) univ :=
    rowIdeal.uniformTails ht' ⟨_, h.image hp.proper.continuous, fun i _ ↦ he i⟩
  obtain ⟨d, hd⟩ := hp.tails hz hs hu
  refine ⟨fun i ↦ B i ∩ s i '' Ici (d i), fun U hU ↦ ?_, fun i ↦ ⟨inter_subset_left, ?_⟩⟩
  · filter_upwards [hd U hU] with i hi p hp'
    obtain ⟨j, hj, rfl⟩ := hp'.2
    exact hi trivial j hj
  apply ((hf i).union ((finite_Iio (d i)).image (s i))).subset
  rintro p ⟨hp, hn⟩
  by_cases hh : p ∈ range (s i)
  · obtain ⟨j, rfl⟩ := hh
    exact .inr ⟨j, mem_Iio.mpr (lt_of_not_ge fun hj ↦ hn ⟨hp, j, hj, rfl⟩), rfl⟩
  exact .inl ⟨hp, hh⟩

/-- Half selection lifts from a collapsed set to each of its points. -/
theorem Half.at_point (h : Half (f ⁻¹' {y})) (hp : FirstFibres f) (hx : f x = y) :
    Selects .half x := by
  refine selects_iff_disjoint.mpr fun t ht hd ↦ ?_
  obtain ⟨A, ha, he⟩ := h t hd fun n ↦ ⟨(ht n).1, of_converges hx (ht n).2.2⟩
  obtain ⟨D, hu, hf⟩ := ha.trim hp hx (z := fun _ ↦ x) (B := fun i ↦ t i ∩ A)
    tendsto_const_nhds (fun _ ↦ hx) (fun i ↦ (ht i).1.mono inter_subset_left)
    (fun _ ↦ inter_subset_right) (fun i ↦ (ht i).2.2.subset inter_subset_left)
  refine ⟨_, hu.converges (fun i ↦ (ht i).2.2.subset ((hf i).1.trans inter_subset_left)),
    he.mono fun i hi ↦ ?_⟩
  apply (Set.Finite.union hi (hf i).2).subset
  rintro p ⟨hp, hn⟩
  exact or_iff_not_imp_left.mpr fun h' ↦ ⟨⟨hp, not_not.mp fun ha ↦ h' ⟨hp, ha⟩⟩,
    fun hd ↦ hn (mem_iUnion.mpr ⟨i, hd⟩)⟩

end TopologyByExample.Alpha.Motion
