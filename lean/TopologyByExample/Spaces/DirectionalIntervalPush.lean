/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalSelection

/-!
# A homotopy to ordinary values

Continuous selection at positive times extends to the original labelled
map at time zero. The one-sided sector conditions ensure joint continuity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point Control

variable {X : Type*} [TopologicalSpace X] [SecondCountableTopology X]
  {B : Block} {f : X → Point} {g : C(Stage X, ℝ)}

/-- At time zero keep the labels, and at positive time use the selected
ordinary levels. -/
def push (f : X → Point) (g : C(Stage X, ℝ)) (z : I × X) : Point :=
  if h : 0 < z.1.val then ordinary (g (⟨z.1.val, h⟩, z.2)) else f z.2

omit [SecondCountableTopology X] in
theorem push_zero (f : X → Point) (g : C(Stage X, ℝ)) (x : X) :
    push f g (0, x) = f x := by simp [push]

theorem push_mem (hg : ∀ z, g z ∈ allowed B f z) (hm : ∀ x, f x ∈ B.carrier) (z : I × X) :
    push f g z ∈ B.carrier := by
  unfold push
  split_ifs
  · exact B.inner _ (hg _).1.1
  exact hm _

omit [SecondCountableTopology X] in
private theorem positive {z : I × X} (hz : 0 < z.1.val) :
    ContinuousAt (push f g) z := by
  let U := {w : I × X | 0 < w.1.val}
  have ho : IsOpen U := isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_fst)
  suffices hc : ContinuousOn (push f g) U from (hc z hz).continuousAt (ho.mem_nhds hz)
  let m : U → Stage X := fun w ↦ (⟨w.val.1.val, w.property⟩, w.val.2)
  have hm : Continuous m :=
    ((continuous_subtypeVal.comp continuous_subtypeVal.fst).subtype_mk _).prodMk
      continuous_subtypeVal.snd
  apply continuousOn_iff_continuous_domRestrict.mpr
  rw [show U.domRestrict (push f g) = ordinary ∘ g ∘ m from ?_]
  · exact embedding_ordinary.continuous.comp (g.continuous.comp hm)
  funext w
  exact dite_eq_left (show 0 < w.val.1.val from w.property)

private theorem projected (hf : Continuous f) (hg : ∀ z, g z ∈ allowed B f z) (x : X) :
    Tendsto (coord ∘ push f g) (𝓝 ((0 : I), x)) (𝓝 (coord (f x))) := by
  have h : Continuous (fun z : I × X ↦ coord (f z.2)) :=
    continuous_coord.comp (hf.comp continuous_snd)
  apply (h.tendsto ((0 : I), x)).congr_dist
  have ht : Tendsto (fun z : I × X ↦ z.1.val) (𝓝 ((0 : I), x)) (𝓝 0) :=
    (continuous_subtypeVal.comp continuous_fst).tendsto _
  refine squeeze_zero (fun _ ↦ dist_nonneg) ?_ ht
  intro z
  rw [Function.comp_apply, push]
  split_ifs with hs
  · rw [dist_comm]
    exact (Metric.mem_ball.mp (hg (⟨z.1.val, hs⟩, z.2)).1.2).le
  rw [dist_self]
  exact z.1.property.1

private theorem sectors [RegularSpace X] (hf : Continuous f)
    (hg : ∀ z, g z ∈ allowed B f z) (x : X) :
    ∀ᶠ z in 𝓝 ((0 : I), x), push f g z ∈ sector (f x) := by
  have h₀ : ∀ᶠ z : I × X in 𝓝 (0, x), f z.2 ∈ sector (f x) :=
    ((hf.comp continuous_snd).tendsto _).eventually
      ((isOpen_sector _).eventually_mem (mem_sector _))
  by_cases ho : f x = ordinary (coord (f x))
  · filter_upwards [h₀] with z hz
    rw [push]
    split_ifs with hs
    · rw [ho]
      exact (eq_or_ne _ _).imp (congrArg ordinary) id
    exact hz
  obtain ⟨t, ht, he⟩ := exists_control hf ho
  have h₁ : ∀ᶠ z : I × X in 𝓝 (0, x), z.1.val < threshold t :=
    ((continuous_subtypeVal.comp continuous_fst).tendsto _).eventually
      (gt_mem_nhds (threshold_pos t))
  have h₂ : ∀ᶠ z : I × X in 𝓝 (0, x), z.2 ∈ closure t.base.val :=
    (continuous_snd.tendsto _).eventually ht
  filter_upwards [h₀, h₁, h₂] with z hz hs hm
  rw [push]
  split_ifs with h
  · rw [← he]
    exact mem_iInter₂.mp (hg (⟨z.1.val, h⟩, z.2)).2 t ⟨hs.le, hm⟩
  exact hz

/-- Joint continuity uses the ordinary approximation bound for the real
projection and the closed neighbourhood controls for eventual sector membership. -/
theorem continuous_push [RegularSpace X] (hf : Continuous f)
    (hg : ∀ z, g z ∈ allowed B f z) : Continuous (push f g) := by
  apply continuous_iff_continuousAt.mpr
  rintro ⟨s, x⟩
  rcases s.property.1.lt_or_eq with h | h
  · exact positive h
  obtain rfl : s = 0 := Subtype.ext h.symm
  change Tendsto _ _ (𝓝 (push f g (0, x)))
  rw [push_zero]
  exact tendsto_point.mpr ⟨projected hf hg x, sectors hf hg x⟩

end TopologyByExample.DirectionalInterval
