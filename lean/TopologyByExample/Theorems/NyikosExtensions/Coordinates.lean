/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Theorems.NyikosExtensions.Bases
public import TopologyByExample.Theorems.NyikosExtensions.Iteration

/-!
# Preserving complete regularity in a dense extension

We retain functions on the original space which have limits along all the
filters in the current stage. These limits give continuous functions on the
extension. Requiring sufficiently many functions with prescribed support and
a prescribed region on which they are one gives complete regularity and a
bound on the weight.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal unitInterval

namespace TopologyByExample.Nyikos.Coordinates

open Iteration Point OpenProblems

/-- The filters of the intermediate space and the functions to be extended. -/
abbrev Data (X : Type) [TopologicalSpace X] := Stage (Point X) (X → I)

variable {X : Type} [TopologicalSpace X]

/-- If a filter misses a set supporting f then the only possible limit is zero. -/
theorem limit_eq_zero {p : Point X} {f : X → I} {y : I} (ht : Tendsto f p.F (𝓝 y))
    {U : Set X} (hs : Function.support f ⊆ U) (hu : U ∉ p.F) : y = 0 := by
  by_contra h
  exact hu (mem_of_superset (ht (isClosed_singleton.isOpen_compl.mem_nhds h)) hs)

variable [FirstCountableTopology X] {s : Data X}

/-- The prescribed functions have limits on the intermediate space and
their regions of constant value one refine all neighbourhoods. -/
structure Good (s : Data X) : Prop where
  /-- Original points remain present. -/
  seed : range base ⊆ s.1
  /-- Each neighbourhood supports a function locally equal to one. -/
  refine : ∀ p ∈ s.1, ∀ U ∈ p.F, ∃ f ∈ s.2, {x | f x = 1} ∈ p.F ∧ Function.support f ⊆ U
  /-- Every prescribed function extends. -/
  limits : ∀ p ∈ s.1, ∀ f ∈ s.2, ∃ y, Tendsto f p.F (𝓝 y)

/-- Increasing unions preserve all the requirements on functions and filters. -/
theorem stable : Stable (Good (X := X)) := by
  intro ι _ hi f hm hf
  obtain ⟨i⟩ := hi
  refine ⟨(hf i).seed.trans (subset_iUnion (fun k ↦ (f k).1) i), ?_, ?_⟩
  · intro p h U hu
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    obtain ⟨g, hg, hp⟩ := (hf j).refine p hj U hu
    exact ⟨g, mem_iUnion.mpr ⟨j, hg⟩, hp⟩
  intro p hp g h
  obtain ⟨j, hj⟩ := mem_iUnion.mp hp
  obtain ⟨k, hk⟩ := mem_iUnion.mp h
  exact (hf (max j k)).limits p ((hm (le_max_left _ _)).1 hj) g ((hm (le_max_right _ _)).2 hk)

/-- The prescribed family bounds the weight of the intermediate space. -/
theorem Good.weight (hs : Good s) : topWeight s.1 ≤ #s.2 := by
  apply weight_le (fun f : s.2 ↦ {x | f.val x = 1})
  intro p hp U hu
  obtain ⟨f, hf, h, h'⟩ := hs.refine _ hp _ hu
  exact ⟨⟨f, hf⟩, h, fun x hx ↦ h' (show f x ≠ 0 from (show f x = 1 from hx).trans_ne one_ne_zero)⟩

/-- Taking limits along the filters gives a continuous extension. -/
theorem Good.extend (hs : Good s) {f : X → I} (hf : f ∈ s.2) :
    ∃ g : s.1 → I, Continuous g ∧ ∀ p, Tendsto f p.val.F (𝓝 (g p)) := by
  choose g hg using fun p : s.1 ↦ hs.limits p p.property _ hf
  refine ⟨g, continuous_iff_continuousAt.mpr fun p W hW ↦ ?_, hg⟩
  obtain ⟨C, hc, hcl, hsub⟩ := exists_mem_nhds_isClosed_subset hW
  refine (subtype_basis p).mem_iff.mpr ⟨f ⁻¹' C, (hg p) hc, fun q hq ↦ ?_⟩
  exact hsub (hcl.mem_of_tendsto (hg q) hq)

/-- The intermediate space is Tychonoff. -/
theorem Good.t35Space (hs : Good s) : T35Space s.1 := by
  refine { toT0Space := inferInstance, toCompletelyRegularSpace := ?_ }
  refine completelyRegularSpace_iff_isOpen.mpr fun p W hw hp ↦ ?_
  obtain ⟨U, hu, hsub⟩ := (subtype_basis p).mem_iff.mp (hw.mem_nhds hp)
  obtain ⟨f, hf, h1, h0⟩ := hs.refine _ p.property _ hu
  obtain ⟨g, hc, ht⟩ := hs.extend hf
  have he : g p = 1 := isClosed_singleton.mem_of_tendsto (ht p) h1
  refine ⟨unitInterval.symm ∘ g, continuous_symm.comp hc, by simp [he], fun q hq ↦ ?_⟩
  have hz : g q = 0 := limit_eq_zero (ht q) h0 (fun h ↦ hq (hsub h))
  simp [hz]

omit [FirstCountableTopology X] in
/-- Complete regularity gives a continuous function supported by V
which attains one throughout a neighbourhood of x. -/
theorem exists_supported [CompletelyRegularSpace X] {V : Set X} (hv : IsOpen V)
    {x : X} (hx : x ∈ V) :
    ∃ f : X → I, Continuous f ∧ {y | f y = 1} ∈ 𝓝 x ∧ Function.support f ⊆ V := by
  obtain ⟨g, hg, hgx, hg0⟩ := CompletelyRegularSpace.completely_regular_isOpen x _ hv hx
  let a (y : X) : ℝ := 2 * (σ (g y) : ℝ)
  have ha : Continuous a := continuous_const.mul (continuous_symm.comp hg).subtypeVal
  let f (y : X) : I := ⟨min 1 (a y),
    le_min zero_le_one (mul_nonneg zero_le_two (unitInterval.nonneg _)), min_le_left _ _⟩
  refine ⟨f, (continuous_const.min ha).subtype_mk _, ?_, ?_⟩
  · have h : 1 < a x := by simp [a, hgx]
    exact mem_of_superset (ha.continuousAt (lt_mem_nhds h)) fun _ hy ↦
      Subtype.ext (min_eq_left (le_of_lt hy))
  intro y hy
  by_contra h
  have he : g y = 1 := hg0 h
  exact hy (Subtype.ext (by simp [f, a, he]))

/-- Choose one separating function per suitable pair of basic open sets. -/
theorem initial [T35Space X] (h : topWeight X < 𝔠) :
    ∃ s : Data X, Good s ∧ #s.2 < 𝔠 := by
  obtain ⟨B, hb, hc⟩ := exists_basis X
  let R := {p : B × B | ∃ f : X → I, Continuous f ∧
    p.1.val ⊆ {y | f y = 1} ∧ Function.support f ⊆ p.2.val}
  have he (p : R) : ∃ f : X → I, Continuous f ∧
      p.val.1.val ⊆ {y | f y = 1} ∧ Function.support f ⊆ p.val.2.val := p.property
  choose f hf using he
  refine ⟨(range base, range f), ⟨Subset.rfl, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨x, rfl⟩ W hw
    obtain ⟨V, hv, hx, hwv⟩ := hb.mem_nhds_iff.mp (show W ∈ 𝓝 x from hw)
    obtain ⟨g, hg, h1, h0⟩ := exists_supported (hb.isOpen hv) hx
    obtain ⟨U, hu, hxu, hus⟩ := hb.mem_nhds_iff.mp h1
    let p : R := ⟨(⟨U, hu⟩, ⟨V, hv⟩), g, hg, hus, h0⟩
    exact ⟨_, mem_range_self p, mem_of_superset ((hb.isOpen hu).mem_nhds hxu) (hf p).2.1,
      (hf p).2.2.trans hwv⟩
  · rintro _ ⟨x, rfl⟩ _ ⟨p, rfl⟩
    exact ⟨f p x, (hf p).1.continuousAt⟩
  refine mk_range_le.trans_lt
    ((mk_le_of_injective (f := @Subtype.val _ (· ∈ R)) Subtype.val_injective).trans_lt ?_)
  simp only [mk_prod, lift_id]
  exact (mul_le_of_le (le_max_left ℵ₀ (#B)) (le_max_right _ _) (le_max_right _ _)).trans_lt
    (max_lt aleph0_lt_continuum (hc.trans_lt h))

end TopologyByExample.Nyikos.Coordinates
