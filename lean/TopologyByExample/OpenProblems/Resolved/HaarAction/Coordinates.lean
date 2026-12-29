/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import Mathlib.Tactic

/-!
# The evaluation map for a topological group action

The bounded right uniformly continuous functions yield an evaluation
into a product of lines with relatively compact image. A translate
of a function is again a coordinate, so the action on the image
extends to the closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology MeasureTheory
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.HaarAction

open Opit2Ch38To55

variable {G X : Type} [Group G] [TopologicalSpace G] [TopologicalSpace X] (act : G → X → X)

/-- Coordinates for the equivariant compactification. -/
abbrev Coord := {f : X → ℝ // IsRUCGFunc act f}

/-- Evaluation at a point, in all coordinates at once. -/
def ev (x : X) (f : Coord act) : ℝ := f.val x

/-- Close the image in the product of lines. -/
def envelope := closure (range (ev act))

theorem ev_continuous : Continuous (ev act) :=
  continuous_pi fun f ↦ f.property.1

theorem envelope_compact : IsCompact (envelope act) := by
  choose M hM using fun f : Coord act ↦ f.property.2.1
  let C := Set.pi univ fun f ↦ Icc (-(M f)) (M f)
  have hc : IsCompact C := isCompact_univ_pi fun _ ↦ isCompact_Icc
  refine hc.of_isClosed_subset isClosed_closure (closure_minimal ?_ hc.isClosed)
  rintro _ ⟨x, rfl⟩ f -
  exact abs_le.mp (hM f x)

variable {act}

theorem ev_embedding [T0Space X]
    (hsep : ∀ x, ∀ U ∈ 𝓝 x, ∃ u : X → ℝ, IsRUCGFunc act u ∧ 0 < u x ∧ ∀ y ∉ U, u y = 0) :
    IsEmbedding (ev act) := by
  refine IsInducing.isEmbedding (isInducing_iff_nhds.2 fun x ↦
    le_antisymm ((ev_continuous act).tendsto x).le_comap ?_)
  intro U hu
  obtain ⟨u, hf, hpos, hzero⟩ := hsep x U hu
  let f : Coord act := ⟨u, hf⟩
  refine mem_comap.mpr ⟨{z | 0 < z f}, (continuous_apply f).continuousAt.preimage_mem_nhds
    (Ioi_mem_nhds hpos), ?_⟩
  intro y hy
  by_contra hn
  exact (show 0 < u y from hy).ne (hzero y hn).symm

variable [IsTopologicalGroup G] (ha : IsGAction act)
include ha

theorem move_ruc (g : G) (f : Coord act) : IsRUCGFunc act (fun x ↦ f.val (act g x)) := by
  obtain ⟨M, hm⟩ := f.property.2.1
  refine ⟨f.property.1.comp (ha.1.comp (continuous_const.prodMk continuous_id)),
    ⟨M, fun x ↦ hm _⟩, ?_⟩
  intro ε hε
  obtain ⟨W, ho, hw, hs⟩ := f.property.2.2 ε hε
  refine ⟨(fun t ↦ g * t * g⁻¹) ⁻¹' W, ho.preimage (by fun_prop), by simpa, ?_⟩
  intro t ht x
  have hh := hs _ ht (act g x)
  rw [← ha.2.2, mul_assoc, inv_mul_cancel, mul_one, ha.2.2] at hh
  exact hh

/-- Shift one coordinate by precomposition. -/
def move (g : G) (f : Coord act) : Coord act :=
  ⟨fun x ↦ f.val (act g x), move_ruc ha g f⟩

/-- Translate points of the ambient product by shifting their coordinates. -/
def shift (g : G) (z : Coord act → ℝ) (f : Coord act) : ℝ := z (move ha g f)

theorem shift_continuous (g : G) : Continuous (shift ha g) :=
  continuous_pi fun f ↦ continuous_apply (move ha g f)

theorem invariant (g : G) : MapsTo (shift ha g) (envelope act) (envelope act) := by
  apply MapsTo.closure _ (shift_continuous ha g)
  rintro _ ⟨x, rfl⟩
  exact ⟨act g x, rfl⟩

/-- Action on the closure of the evaluation image. -/
def liftAct (g : G) (z : envelope act) : envelope act :=
  ⟨shift ha g z.val, invariant ha g z.property⟩


theorem shift_small (f : Coord act) (a : G) {ε : ℝ} (he : 0 < ε) :
    ∀ᶠ g in 𝓝 a, ∀ z : envelope act, |z.val (move ha g f) - z.val (move ha a f)| ≤ ε := by
  obtain ⟨W, ho, hw, hs⟩ := f.property.2.2 ε he
  have ht : Continuous (fun g ↦ g * a⁻¹) := continuous_id.mul continuous_const
  filter_upwards [ht.continuousAt.preimage_mem_nhds (ho.mem_nhds (by simpa using hw))]
    with g hg
  intro z
  let C := {u : Coord act → ℝ | |u (move ha g f) - u (move ha a f)| ≤ ε}
  have hc : IsClosed C := isClosed_le (by fun_prop) continuous_const
  refine closure_minimal ?_ hc z.property
  rintro _ ⟨x, rfl⟩
  have hh := hs _ hg (act a x)
  rw [← ha.2.2, mul_assoc, inv_mul_cancel, mul_one] at hh
  exact hh.le

theorem lift_continuous :
    Continuous (fun p : G × envelope act ↦ liftAct ha p.1 p.2) := by
  refine Continuous.subtype_mk (continuous_pi fun f ↦ continuous_iff_continuousAt.mpr ?_) _
  rintro ⟨a, z⟩
  refine Metric.tendsto_nhds.mpr fun ε he ↦ ?_
  have ht : Continuous (fun p : G × envelope act ↦ p.2.val (move ha a f)) :=
    (continuous_apply _).comp (continuous_subtypeVal.comp continuous_snd)
  filter_upwards [(continuous_fst.tendsto (a, z)).eventually (shift_small ha f a (half_pos he)),
    (Metric.tendsto_nhds.mp (ht.tendsto (a, z))) _ (half_pos he)] with p hg hz
  refine lt_of_le_of_lt (dist_triangle _ (p.2.val (move ha a f)) _) ?_
  rw [← add_halves ε]
  exact add_lt_add_of_le_of_lt (by rw [Real.dist_eq]; exact hg p.2) hz

theorem lift_action : IsGAction (liftAct ha) := by
  refine ⟨lift_continuous ha, ?_, ?_⟩
  · intro z
    apply Subtype.ext
    funext f
    change z.val (move ha 1 f) = z.val f
    apply congrArg z.val
    apply Subtype.ext
    funext x
    exact congrArg f.val (ha.2.1 x)
  · intro g h z
    apply Subtype.ext
    funext f
    change z.val (move ha (g * h) f) = z.val (move ha h (move ha g f))
    apply congrArg z.val
    apply Subtype.ext
    funext x
    exact congrArg f.val (ha.2.2 g h x)

/-- Separation by bounded right uniformly continuous functions suffices. -/
theorem compactify [T0Space X]
    (hsep : ∀ x, ∀ U ∈ 𝓝 x, ∃ u : X → ℝ, IsRUCGFunc act u ∧ 0 < u x ∧ ∀ y ∉ U, u y = 0) :
    IsGTychonoff act := by
  let e : X → envelope act := fun x ↦ ⟨ev act x, subset_closure (mem_range_self _)⟩
  refine ⟨ha, envelope act, inferInstance, liftAct ha, e,
    isCompact_iff_compactSpace.mp (envelope_compact act), inferInstance, lift_action ha, ?_,
    fun _ _ ↦ rfl⟩
  exact IsEmbedding.of_comp ((ev_continuous act).subtype_mk _) continuous_subtypeVal
    (ev_embedding hsep)
end TopologyByExample.OpenProblems.Resolved.HaarAction
