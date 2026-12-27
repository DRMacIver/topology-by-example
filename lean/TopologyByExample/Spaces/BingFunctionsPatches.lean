/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctionsHomotopy
public import Mathlib.Topology.Homotopy.Basic
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.TypeStar

/-!
# Flattening selected fibres of maps to finite-range function spaces

Disjoint open neighbourhoods of the selected fibres allow one to make
the map locally constant near each of them. A single cutoff supported
inside their union suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

variable {A X : Type*} [TopologicalSpace X]

open scoped BoundedContinuousFunction unitInterval

/-- Straight interpolation is continuous at a point of coincidence
with principal value, or where both endpoints are continuous in norm. -/
theorem continuousAt_segment {f g : X → Space A} {u : X → I} {x : X}
    (hu : ContinuousAt u x) (hf : ContinuousAt f x) (hg : ContinuousAt g x)
    (h : (f x ∈ range point ∧ g x = f x) ∨
      (ContinuousAt (fun y ↦ (f y).val) x ∧ ContinuousAt (fun y ↦ (g y).val) x)) :
    ContinuousAt (fun y ↦ segment (u y) (f y) (g y)) x := by
  have ht : ContinuousAt (fun y ↦ (u y : ℝ)) x := continuous_subtypeVal.continuousAt.comp hu
  rcases h with ⟨hm, he⟩ | ⟨h₁, h₂⟩
  · apply continuousAt_of_coord
    · simpa [he] using hm
    intro s
    simp only [coord_segment]
    exact ((continuousAt_const.sub ht).mul ((continuous_coord s).continuousAt.comp hf)).add
      (ht.mul ((continuous_coord s).continuousAt.comp hg))
  apply continuousAt_of_val
  exact ((continuousAt_const.sub ht).smul h₁).add (ht.smul h₂)

/-- A cutoff which is locally one on a closed set and locally zero outside
a prescribed open neighbourhood. -/
theorem collar [NormalSpace X] {F U : Set X} (hf : IsClosed F) (ho : IsOpen U) (hs : F ⊆ U) :
    ∃ ρ : C(X, I), (∀ x ∈ F, ∀ᶠ y in 𝓝 x, ρ y = 1) ∧
      ∀ x ∉ U, ∀ᶠ y in 𝓝 x, ρ y = 0 := by
  obtain ⟨V, hv, hfv, hvu⟩ := normal_exists_closure_subset hf ho hs
  obtain ⟨W, hw, hwv, hwu⟩ := normal_exists_closure_subset isClosed_closure ho hvu
  obtain ⟨g, hz, hone, h⟩ := exists_continuous_zero_one_of_isClosed hw.isClosed_compl
    isClosed_closure (disjoint_left.mpr fun _ hn hy ↦ hn (hwv hy))
  refine ⟨⟨fun x ↦ ⟨g x, h x⟩, g.continuous.subtype_mk _⟩,
    fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · filter_upwards [hv.mem_nhds (hfv hx)] with y hy
    exact Subtype.ext (hone (subset_closure hy))
  · filter_upwards [isClosed_closure.isOpen_compl.mem_nhds (mt (@hwu x) hx)] with y hy
    exact Subtype.ext (hz fun h ↦ hy (subset_closure h))


/-- Flatten the fibres of a selected set of principal values. The homotopy
stays in the segments from each image toward the centre of its patch. -/
theorem flatten [NormalSpace X] (f : C(X, Space A)) (S : Set A)
    (U : S → Set X) (ho : ∀ a, IsOpen (U a))
    (hd : Pairwise fun a b ↦ Disjoint (U a) (U b))
    (hs : ∀ a x, f x = point a.val → x ∈ U a)
    (hm : ∀ a x, x ∈ U a → f x ∈ range point → f x = point a.val) :
    ∃ H : C(I × X, Space A), (∀ x, H (0, x) = f x) ∧
      (∀ t x, f x ∈ range point → H (t, x) = f x) ∧
      (∀ x, (f x ∈ point '' S ∨ f x ∉ range point) →
        ContinuousAt (fun y ↦ (H (1, y)).val) x) ∧
      ∀ t x, H (t, x) = f x ∨
        ∃ a, x ∈ U a ∧ ∃ u, H (t, x) = segment u (f x) (point a.val) := by
  classical
  have hc : IsClosed (point '' S) :=
    isClosed_of_subset_discrete_closed (image_subset_range _ _) isDiscrete_points isClosed_points
  have hsub : f ⁻¹' (point '' S) ⊆ ⋃ a, U a := by
    rintro x ⟨a, ha, he⟩
    exact mem_iUnion.mpr ⟨⟨a, ha⟩, hs _ _ he.symm⟩
  obtain ⟨ρ, h₁, h₀⟩ := collar (hc.preimage f.continuous) (isOpen_iUnion ho) hsub
  let Q (a : S) (z : I × X) := segment (z.1 * ρ z.2) (f z.2) (point a.val)
  let H (z : I × X) := if h : ∃ a, z.2 ∈ U a then Q h.choose z else f z.2
  have ha (a : S) (z : I × X) (hx : z.2 ∈ U a) : H z = Q a z := by
    have h : ∃ b, z.2 ∈ U b := ⟨a, hx⟩
    have he : h.choose = a := by_contra fun hn ↦ disjoint_left.mp (hd hn) h.choose_spec hx
    rw [show H z = _ from dite_eq_left h, he]
  have hz (z : I × X) (h : ρ z.2 = 0) : H z = f z.2 := by
    unfold H
    split_ifs <;> simp [Q, h]
  have hl (x) (hx : x ∉ ⋃ a, U a) :
      ∀ᶠ y in 𝓝 x, ∀ t, H (t, y) = f y := by
    filter_upwards [h₀ x hx] with y hy using fun t ↦ hz (t, y) hy
  have hu : Continuous (fun z : I × X ↦ z.1 * ρ z.2) :=
    continuous_fst.mul (ρ.continuous.comp continuous_snd)
  have hcont : Continuous H := by
    apply continuous_iff_continuousAt.mpr
    intro z
    by_cases h : z.2 ∈ ⋃ a, U a
    · obtain ⟨a, hx⟩ := mem_iUnion.mp h
      refine ContinuousAt.congr (f := Q a) (continuousAt_segment hu.continuousAt
        (f.continuous.comp continuous_snd).continuousAt continuousAt_const ?_) ?_
      · by_cases hp : f z.2 ∈ range point
        · exact Or.inl ⟨hp, (hm a _ hx hp).symm⟩
        exact Or.inr ⟨((continuousAt_val hp).comp f.continuous.continuousAt).comp
          continuous_snd.continuousAt, continuousAt_const⟩
      · filter_upwards [continuous_snd.continuousAt.preimage_mem_nhds
          ((ho a).mem_nhds hx)] with w hw using (ha a w hw).symm
    apply (f.continuous.comp continuous_snd).continuousAt.congr
    filter_upwards [continuous_snd.continuousAt.eventually (hl _ h)] with w hw
    exact (hw w.1).symm
  refine ⟨⟨H, hcont⟩, ?_, ?_, ?_, ?_⟩
  · intro x
    change H (0, x) = _
    unfold H
    split_ifs <;> simp [Q]
  · intro t x hp
    change H (t, x) = _
    unfold H
    split_ifs with h
    · simp [Q, hm _ _ h.choose_spec hp]
    rfl
  · rintro x (⟨a, ha', he⟩ | hn)
    · apply ContinuousAt.congr (f := fun _ ↦ (point a).val) continuousAt_const
      let i : S := ⟨a, ha'⟩
      filter_upwards [(ho i).mem_nhds (hs i x he.symm), h₁ x ⟨a, ha', he⟩] with y hy hy'
      change _ = (H (1, y)).val
      rw [ha i _ hy]
      simp [Q, hy', i]
    · by_cases h : x ∈ ⋃ a, U a
      · obtain ⟨a, hx⟩ := mem_iUnion.mp h
        have hu' : ContinuousAt (fun y ↦ ((1 : I) * ρ y : ℝ)) x :=
          (continuous_subtypeVal.comp (continuous_const.mul ρ.continuous)).continuousAt
        refine ContinuousAt.congr (f := fun y ↦ (Q a (1, y)).val)
          (((continuousAt_const.sub hu').smul ((continuousAt_val hn).comp
            f.continuous.continuousAt)).add (hu'.smul continuousAt_const)) ?_
        filter_upwards [(ho a).mem_nhds hx] with y hy using
          congrArg Space.val (ha a (1, y) hy).symm
      apply ((continuousAt_val hn).comp f.continuous.continuousAt).congr
      filter_upwards [hl _ h] with y hy using congrArg Space.val (hy 1).symm
  · intro t x
    change H (t, x) = _ ∨ _
    by_cases h : ∃ a, x ∈ U a
    · exact Or.inr ⟨h.choose, h.choose_spec, _, ha _ _ h.choose_spec⟩
    exact Or.inl (dite_eq_right h)

end TopologyByExample.BingFunctions
