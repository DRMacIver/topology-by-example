/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.Algebra.Order.Group
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Adding a point where a positive function tends to zero

Let `φ` be a continuous positive function on a metric space `C`. We add one point to `C`, whose
neighbourhoods are the sets containing `{x | φ x < ε}` for some `ε > 0`. The space obtained is
metrizable and contains `C` as an open subspace.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.PointAtZero

/-- A continuous positive function. -/
structure Height (C : Type) [TopologicalSpace C] where
  /-- The function. -/
  toFun : C → ℝ
  /-- The function is positive. -/
  pos : ∀ x, 0 < toFun x
  /-- The function is continuous. -/
  cont : Continuous toFun

variable {C : Type} [MetricSpace C]

/-- The space with one additional point. -/
def Ext (_ : Height C) : Type := Option C

namespace Ext

variable {φ : Height C}

/-- The inclusion of the given space. -/
def of (x : C) : Ext φ := some x

/-- The additional point. -/
def pt : Ext φ := none

/-- Case distinction for points of the extended space. -/
theorem cases' (x : Ext φ) : x = pt ∨ ∃ y, x = of y := by
  cases x
  · exact .inl rfl
  · exact .inr ⟨_, rfl⟩

theorem of_injective : Function.Injective (of : C → Ext φ) := Option.some_injective _

theorem of_ne_pt (x : C) : (of x : Ext φ) ≠ pt := Option.some_ne_none x

/-- The distance function of the extended space. -/
noncomputable def distFun : Ext φ → Ext φ → ℝ
  | none, none => 0
  | none, some y => φ.toFun y
  | some x, none => φ.toFun x
  | some x, some y =>
    min (dist x y + |φ.toFun x - φ.toFun y|) (φ.toFun x + φ.toFun y)

theorem distFun_triangle (x y z : Ext φ) :
    distFun x z ≤ distFun x y + distFun y z := by
  rcases x with _ | x <;> rcases y with _ | y <;> rcases z with _ | z <;> simp only [distFun]
  · simp
  · simp
  · linarith [φ.pos y]
  · rcases min_choice (dist y z + |φ.toFun y - φ.toFun z|) (φ.toFun y + φ.toFun z) with h | h <;>
      rw [h]
    · linarith [neg_abs_le (φ.toFun y - φ.toFun z), dist_nonneg (x := y) (y := z)]
    · linarith [φ.pos y]
  · simp
  · exact min_le_right _ _
  · rcases min_choice (dist x y + |φ.toFun x - φ.toFun y|) (φ.toFun x + φ.toFun y) with h | h <;>
      rw [h]
    · linarith [le_abs_self (φ.toFun x - φ.toFun y), dist_nonneg (x := x) (y := y)]
    · linarith [φ.pos y]
  · have hx := φ.pos x
    have hy := φ.pos y
    have hz := φ.pos z
    have h1 := dist_triangle x y z
    have h2 := abs_sub_le (φ.toFun x) (φ.toFun y) (φ.toFun z)
    have h3 := le_abs_self (φ.toFun x - φ.toFun y)
    have h4 := neg_abs_le (φ.toFun y - φ.toFun z)
    have h5 := dist_nonneg (x := x) (y := y)
    have h6 := dist_nonneg (x := y) (y := z)
    rcases min_choice (dist x y + |φ.toFun x - φ.toFun y|) (φ.toFun x + φ.toFun y) with h | h <;>
      rcases min_choice (dist y z + |φ.toFun y - φ.toFun z|) (φ.toFun y + φ.toFun z)
        with h' | h' <;> rw [h, h']
    · exact (min_le_left _ _).trans (by linarith)
    · exact (min_le_right _ _).trans (by linarith)
    · exact (min_le_right _ _).trans (by linarith)
    · exact (min_le_right _ _).trans (by linarith)

noncomputable instance : MetricSpace (Ext φ) where
  dist := distFun
  dist_self x := by
    rcases x with _ | x
    · rfl
    · simpa [distFun] using (φ.pos x).le
  dist_comm x y := by
    rcases x with _ | x <;> rcases y with _ | y <;> simp only [distFun]
    rw [dist_comm, abs_sub_comm, add_comm (φ.toFun x) (φ.toFun y)]
  dist_triangle := distFun_triangle
  eq_of_dist_eq_zero {x y} h := by
    change distFun x y = 0 at h
    rcases x with _ | x <;> rcases y with _ | y <;> simp only [distFun] at h
    · rfl
    · exact ((φ.pos y).ne' h).elim
    · exact ((φ.pos x).ne' h).elim
    · have h1 := φ.pos x
      have h2 := φ.pos y
      rcases min_choice (dist x y + |φ.toFun x - φ.toFun y|) (φ.toFun x + φ.toFun y) with h' | h'
      · rw [h'] at h
        have h3 := abs_nonneg (φ.toFun x - φ.toFun y)
        have h4 := dist_nonneg (x := x) (y := y)
        rw [dist_le_zero.1 (show dist x y ≤ 0 by linarith)]
      · rw [h'] at h
        linarith

theorem dist_of_pt (x : C) : dist (of x : Ext φ) pt = φ.toFun x := rfl

theorem dist_of_of (x y : C) : dist (of x : Ext φ) (of y) =
    min (dist x y + |φ.toFun x - φ.toFun y|) (φ.toFun x + φ.toFun y) := rfl

/-- The given space is an open subspace. -/
theorem isOpenEmbedding_of : IsOpenEmbedding (of : C → Ext φ) := by
  have hc : Continuous (of : C → Ext φ) := by
    refine continuous_iff_continuousAt.2 fun x ↦ tendsto_iff_dist_tendsto_zero.2 ?_
    have h1 : Tendsto (fun y ↦ dist y x + |φ.toFun y - φ.toFun x|) (𝓝 x) (𝓝 0) := by
      have : Continuous fun y ↦ dist y x + |φ.toFun y - φ.toFun x| :=
        (continuous_id.dist continuous_const).add ((φ.cont.sub continuous_const).abs)
      simpa using this.tendsto x
    exact squeeze_zero (fun _ ↦ dist_nonneg) (fun y ↦ min_le_left _ _) h1
  refine .of_continuous_injective_isOpenMap hc of_injective fun s hs ↦ ?_
  rw [Metric.isOpen_iff]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨ε, hε, h⟩ := Metric.isOpen_iff.1 hs x hx
  refine ⟨min ε (φ.toFun x), lt_min hε (φ.pos x), fun y hy ↦ ?_⟩
  have h1 := lt_min_iff.1 (Metric.mem_ball.1 hy)
  rcases cases' y with rfl | ⟨y, rfl⟩
  · rw [dist_comm, dist_of_pt] at h1
    exact (lt_irrefl _ h1.2).elim
  · refine ⟨y, h (Metric.mem_ball.2 ?_), rfl⟩
    rw [dist_of_of] at h1
    have h2 := abs_nonneg (φ.toFun y - φ.toFun x)
    rcases min_lt_iff.1 h1.1 with h3 | h3
    · linarith
    · rcases min_lt_iff.1 h1.2 with h4 | h4
      · linarith [φ.pos y]
      · linarith [φ.pos y]

/-- The additional point is in the closure of a set on which the function has arbitrarily small
values. -/
theorem pt_mem_closure {s : Set C} (h : ∀ ε > 0, ∃ x ∈ s, φ.toFun x < ε) :
    (pt : Ext φ) ∈ closure (of '' s) :=
  Metric.mem_closure_iff.2 fun ε hε ↦ by
    obtain ⟨x, hx, h⟩ := h ε hε
    exact ⟨_, ⟨x, hx, rfl⟩, by rwa [dist_comm, dist_of_pt]⟩

/-- The extension of a map. -/
def map (f : C → C) : Ext φ → Ext φ
  | none => none
  | some x => some (f x)

theorem continuous_map {f : C → C} (hf : Continuous f)
    (h : ∀ ε > 0, ∃ δ > 0, ∀ x, φ.toFun x < δ → φ.toFun (f x) < ε) :
    Continuous (map f : Ext φ → Ext φ) := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  rcases cases' x with rfl | ⟨x, rfl⟩
  · refine Metric.continuousAt_iff.2 fun ε hε ↦ ?_
    obtain ⟨δ, hδ, h⟩ := h ε hε
    refine ⟨δ, hδ, fun {y} hy ↦ ?_⟩
    rcases cases' y with rfl | ⟨y, rfl⟩
    · rwa [dist_self]
    · exact h y hy
  · exact (isOpenEmbedding_of.continuousAt_iff).1
      ((isOpenEmbedding_of.continuous.comp hf).continuousAt)

/-- The extension of a homeomorphism that preserves the convergence to the additional point. -/
def mapHomeo (f : C ≃ₜ C) (h : ∀ ε > 0, ∃ δ > 0, ∀ x, φ.toFun x < δ → φ.toFun (f x) < ε)
    (h' : ∀ ε > 0, ∃ δ > 0, ∀ x, φ.toFun x < δ → φ.toFun (f.symm x) < ε) : Ext φ ≃ₜ Ext φ where
  toFun := map f
  invFun := map f.symm
  left_inv x := by
    rcases x with _ | x
    · rfl
    · exact congrArg some (f.symm_apply_apply x)
  right_inv x := by
    rcases x with _ | x
    · rfl
    · exact congrArg some (f.apply_symm_apply x)
  continuous_toFun := continuous_map f.continuous h
  continuous_invFun := continuous_map f.symm.continuous h'

theorem mapHomeo_of (f : C ≃ₜ C) (h : ∀ ε > 0, ∃ δ > 0, ∀ x, φ.toFun x < δ → φ.toFun (f x) < ε)
    (h' : ∀ ε > 0, ∃ δ > 0, ∀ x, φ.toFun x < δ → φ.toFun (f.symm x) < ε) (x : C) :
    mapHomeo f h h' (of x : Ext φ) = of (f x) := rfl

/-- A homeomorphism that fixes the additional point is the extension of a homeomorphism. -/
theorem exists_restrict {f : Ext φ ≃ₜ Ext φ} (hf : f pt = pt) :
    ∃ g : C ≃ₜ C, ∀ x, f (of x) = of (g x) := by
  have key (f : Ext φ ≃ₜ Ext φ) (hf : f pt = pt) :
      ∃ g : C → C, Continuous g ∧ ∀ x, f (of x) = of (g x) := by
    have h1 (x : C) : ∃ y, f (of x) = of y := (cases' (f (of x))).resolve_left fun h ↦
      of_ne_pt x (f.injective (h.trans hf.symm))
    choose g hg using h1
    refine ⟨g, (isOpenEmbedding_of (φ := φ)).isEmbedding.continuous_iff.2 ?_, hg⟩
    exact (f.continuous.comp isOpenEmbedding_of.continuous).congr hg
  have hf' : f.symm pt = pt := by rw [f.symm_apply_eq, hf]
  obtain ⟨g, hg, h⟩ := key f hf
  obtain ⟨g', hg', h'⟩ := key f.symm hf'
  refine ⟨⟨⟨g, g', fun x ↦ ?_, fun x ↦ ?_⟩, hg, hg'⟩, h⟩
  · refine of_injective (φ := φ) ?_
    rw [← h', ← h, f.symm_apply_apply]
  · refine of_injective (φ := φ) ?_
    rw [← h, ← h', f.apply_symm_apply]

end Ext

end TopologyByExample.OpenProblems.Resolved.PointAtZero
