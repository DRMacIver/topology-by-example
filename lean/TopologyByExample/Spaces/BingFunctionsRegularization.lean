/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctionsUniform
public import TopologyByExample.Spaces.BingFunctionsCountable
import Mathlib.Tactic.TypeStar

/-!
# Regularisation up to homotopy

After a homotopy one can arrange that the only possible failures of
continuity into the uniform topology are principal inputs with principal
values, and can prescribe countably many values exempt from this exception.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

variable {A B : Type*}

open scoped unitInterval

/-- A map deforms, preserving its values on the evaluations, to one
continuous in norm away from them. This keeps norm continuity at each
evaluation where it already holds. -/
theorem regularize (f : C(Space A, Space B)) :
    ∃ g : C(Space A, Space B), f.Homotopic g ∧ (∀ a, g (point a) = f (point a)) ∧
      ∀ x, (x ∉ range point ∨ ContinuousAt (fun y ↦ (f y).val) x) →
        ContinuousAt (fun y ↦ (g y).val) x := by
  obtain ⟨H, h₀, hc, hn⟩ := deform_strong f
  let Q (z : I × Space A) := H (z.1, strong z.2)
  have hq : Continuous Q := by
    apply continuous_iff_continuousAt.mpr
    intro z
    by_cases h : z.2 ∈ range point
    · obtain ⟨a, ha⟩ := h
      exact Nearby.continuousAt (fun w : I × Space A ↦ hn w.1 w.2)
        continuous_snd.continuousAt ha.symm
    exact H.continuous.continuousAt.comp (continuous_fst.continuousAt.prodMk_nhds
      ((continuousAt_strong h).comp continuous_snd.continuousAt))
  let g : C(Space A, Space B) :=
    ⟨fun x ↦ Q (1, x), hq.comp (continuous_const.prodMk continuous_id)⟩
  have h : (f.comp rounding).Homotopic g :=
    ⟨{ toFun := Q, continuous_toFun := hq, map_zero_left := h₀, map_one_left := fun _ ↦ rfl }⟩
  refine ⟨g, ((ContinuousMap.Homotopic.refl f).comp homotopic_rounding).trans h,
    fun a ↦ (hn 1 (point a)).eq_point, fun x hx ↦ ?_⟩
  by_cases hp : x ∈ range point
  · obtain ⟨a, rfl⟩ := hp
    exact Nearby.continuousAt_val (hn 1) continuousAt_id rfl
      (hx.resolve_left (not_not.mpr (mem_range_self _)))
  exact hc.continuousAt.comp (continuousAt_strong hp)


/-- Principal values lost by changing a map, tested at principal inputs. -/
def lost (f g : C(Space A, Space B)) : Set B :=
  {b | ∃ a, f (point a) = point b ∧ g (point a) ≠ point b}

/-- Given a comparison map and countably many lost values, choose a
homotopic map continuous in norm wherever a comparison may be needed. -/
theorem regularize_lost {f g : C(Space A, Space B)} (h : (lost f g).Countable) :
    ∃ k : C(Space A, Space B), f.Homotopic k ∧
      (∀ a b, f (point a) = point b → k (point a) = point b) ∧
      ∀ x, (x ∉ range point ∨ f x ∉ range point ∨ g x ≠ f x) →
        ContinuousAt (fun y ↦ (k y).val) x := by
  obtain ⟨u, hu, hp, hc⟩ := flatten_countable h
  obtain ⟨k, hk, he, hn⟩ := regularize (u.comp f)
  refine ⟨k, (hu.comp (ContinuousMap.Homotopic.refl f)).trans hk, fun a b hb ↦ ?_, fun x hx ↦ ?_⟩
  · rw [he, ContinuousMap.comp_apply, hb, hp]
  apply hn
  by_cases ha : x ∈ range point
  · right
    apply ContinuousAt.comp (f := f) (hc (f x) _) f.continuous.continuousAt
    obtain ⟨a, rfl⟩ := ha
    by_cases hb : f (point a) ∈ range point
    · obtain ⟨b, he'⟩ := hb
      have hne : g (point a) ≠ f (point a) := by
        rcases hx with h | h | h
        · exact (h (mem_range_self a)).elim
        · exact (h ⟨b, he'⟩).elim
        exact h
      exact Or.inl ⟨b, ⟨a, he'.symm, fun e ↦ hne (e.trans he')⟩, he'⟩
    exact Or.inr hb
  exact Or.inl ha

end TopologyByExample.BingFunctions
