/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpSquarePeano
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Recovering the values at isolated points

Suppose we can already prescribe two functions on the nonisolated points
by reading one function on the whole space. Retract onto that closed set
and use the difference from the retraction to carry three numbers at each
isolated point. The first recovers the input to the original reader.
The other two restore the desired output values away from the closed set.
The right inverse of the curve is only used continuously at the origin.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Resolved.CpSquare

variable {X : Type} [MetricSpace X] {F : Set X}

private theorem at_isolated {Y : Type*} [TopologicalSpace Y] (f : X → Y) {x : X}
    (h : IsOpen ({x} : Set X)) : ContinuousAt f x := by
  rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp h]
  exact tendsto_pure_nhds f x

private theorem retract (hc : IsClosed F) (hn : F.Nonempty)
    (hd : ∀ x ∉ F, IsOpen ({x} : Set X)) :
    ∃ R : X → F, Continuous R ∧ ∀ x ∈ F, (R x).val = x := by
  have choose (x : X) : ∃ y : F, dist x y.val ≤ 2 * infDist x F := by
    by_cases hx : x ∈ F
    · exact ⟨⟨x, hx⟩, by simp [infDist_zero_of_mem hx]⟩
    obtain ⟨y, hy, h⟩ := (infDist_lt_iff hn).mp
      (show infDist x F < 2 * infDist x F by
        linarith [(hc.notMem_iff_infDist_pos hn).mp hx])
    exact ⟨⟨y, hy⟩, h.le⟩
  choose R hR using choose
  have fix (x : X) (hx : x ∈ F) : (R x).val = x := by
    have h := hR x
    rw [infDist_zero_of_mem hx, mul_zero] at h
    exact (dist_eq_zero.mp (le_antisymm h dist_nonneg)).symm
  refine ⟨R, continuous_iff_continuousAt.mpr fun x ↦ ?_, fix⟩
  by_cases hx : x ∈ F
  · refine Metric.continuousAt_iff.mpr fun ε hε ↦ ⟨ε / 3, by positivity, fun y hy ↦ ?_⟩
    rw [Subtype.dist_eq, fix x hx]
    apply lt_of_le_of_lt (dist_triangle _ y _)
    rw [dist_comm (R y).val]
    linarith [hR y, infDist_le_dist_of_mem (x := y) hx]
  · exact at_isolated _ (hd x hx)

private theorem read_cont (x : X) : Continuous (fun f : CpSpace X ↦ f.val x) :=
  (continuous_apply x).comp continuous_subtypeVal

private theorem split_output (T : CpSpace X → X → E)
    (hc : ∀ g, Continuous (T g)) (ht : ∀ x, Continuous fun g ↦ T g x)
    (hs : ∀ u : X → E, Continuous u → ∃ g, T g = u) :
    ∃ f : CpSpace X → CpSpace X × CpSpace X, Continuous f ∧ Function.Surjective f := by
  refine ⟨fun g ↦ (⟨_, (hc g).fst⟩, ⟨_, (hc g).snd⟩), ?_, ?_⟩
  · exact ((continuous_pi fun x ↦ (ht x).fst).subtype_mk _).prodMk
      ((continuous_pi fun x ↦ (ht x).snd).subtype_mk _)
  · rintro ⟨a, b⟩
    obtain ⟨g, hg⟩ := hs _ (a.property.prodMk b.property)
    refine ⟨g, Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)⟩
    · exact funext fun x ↦ congrArg Prod.fst (congrFun hg x)
    · exact funext fun x ↦ congrArg Prod.snd (congrFun hg x)

/-- Fill in the isolated points using a continuous retraction and a curve
which can realize all small differences using small parameters. -/
public theorem extend_square (hc : IsClosed F) (hd : ∀ x ∉ F, IsOpen ({x} : Set X))
    (H : CpSpace X → F → E) (hH : Continuous (fun p : CpSpace X × F ↦ H p.1 p.2))
    (hs : ∀ u : F → E, Continuous u → ∃ g, H g = u) :
    ∃ f : CpSpace X → CpSpace X × CpSpace X, Continuous f ∧ Function.Surjective f := by
  obtain ⟨P, J, hP, p0, j0, hJ, inv⟩ := pointed_curve (ℝ × E)
  by_cases hn : F.Nonempty
  case neg =>
    have disc (x : X) := hd x (fun h ↦ hn ⟨x, h⟩)
    apply split_output (fun g x ↦ (P (g.val x)).2)
      (fun g ↦ continuous_iff_continuousAt.mpr fun x ↦ at_isolated _ (disc x))
      (fun x ↦ (hP.comp (read_cont x)).snd)
    intro u _
    exact ⟨⟨fun x ↦ J (0, u x), continuous_iff_continuousAt.mpr fun x ↦
      at_isolated _ (disc x)⟩, funext fun x ↦ congrArg Prod.snd (inv (0, u x))⟩
  obtain ⟨R, hR, fix⟩ := retract hc hn hd
  let r : X → X := fun y ↦ (R y).val
  have hr : Continuous r := hR.subtypeVal
  let w (f : CpSpace X) (y : X) := P (f.val y - f.val (r y))
  have hw (f : CpSpace X) : Continuous (w f) := hP.comp (f.property.sub (f.property.comp hr))
  have hw' (y : X) : Continuous (fun f ↦ w f y) :=
    hP.comp ((read_cont y).sub (read_cont (r y)))
  let G (f : CpSpace X) : CpSpace X :=
    ⟨fun y ↦ f.val (r y) + (w f y).1, (f.property.comp hr).add (hw f).fst⟩
  have hG : Continuous G :=
    (continuous_pi fun y ↦ (read_cont (r y)).add (hw' y).fst).subtype_mk _
  let T (f : CpSpace X) (y : X) := H (G f) (R y) + (w f y).2
  apply split_output T (fun f ↦ (hH.comp (continuous_const.prodMk hR)).add (hw f).snd)
    (fun y ↦ (hH.comp (hG.prodMk continuous_const)).add (hw' y).snd)
  intro u hu
  obtain ⟨g, hg⟩ := hs (u ∘ Subtype.val) (hu.comp continuous_subtypeVal)
  let v (y : X) := (g.val y - g.val (r y), u y - u (r y))
  have hv : Continuous v :=
    (g.property.sub (g.property.comp hr)).prodMk (hu.sub (hu.comp hr))
  have zv (x : X) (hx : x ∈ F) : v x = 0 := by simp [v, r, fix x hx]
  have hj : Continuous (J ∘ v) := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    by_cases hx : x ∈ F
    · exact ContinuousAt.comp (by rw [zv x hx]; exact hJ) hv.continuousAt
    · exact at_isolated _ (hd x hx)
  let f : CpSpace X := ⟨_, (g.property.comp hr).add hj⟩
  have fr (y : X) : f.val (r y) = g.val (r y) := by
    change g.val (r (r y)) + J (v (r y)) = _
    rw [zv _ (R y).property, j0, add_zero, show r (r y) = r y from fix _ (R y).property]
  have wf (y : X) : w f y = v y := by
    unfold w
    rw [fr]
    change P (g.val (r y) + J (v y) - g.val (r y)) = _
    rw [add_sub_cancel_left, inv]
  have gf : G f = g := by
    apply Subtype.ext
    funext y
    change f.val (r y) + (w f y).1 = _
    rw [fr, wf]
    exact add_sub_cancel _ _
  refine ⟨f, funext fun y ↦ ?_⟩
  unfold T
  rw [gf, hg, wf]
  exact add_sub_cancel _ _

end TopologyByExample.OpenProblems.Resolved.CpSquare
