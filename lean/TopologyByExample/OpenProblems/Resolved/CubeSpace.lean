/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.Order.Compact

/-!
# The cubical space of a graph

Let `adj` be a relation on a finite set `V`. The cubical space of a subset `S` of `V` consists
of the points of the cube with side `[-1, 1]` whose coordinates outside `S` are equal to one,
and whose coordinates of absolute value less than one are pairwise adjacent. This is the real
moment-angle complex of the clique complex. We record its elementary topology: it is compact,
the straight segment between two points stays inside when the coordinates which move form a
clique with those which are free, and all signs may be changed.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.CubeManifold

variable {V : Type} (adj : V → V → Prop)

/-- Points of the cube whose coordinates off `S` are one, and whose coordinates of absolute
value different from one are pairwise adjacent. -/
def Cubes (S : Set V) : Set (V → ℝ) :=
  {x | (∀ v, |x v| ≤ 1) ∧ (∀ v, v ∉ S → x v = 1) ∧
    ∀ u v, u ≠ v → |x u| ≠ 1 → |x v| ≠ 1 → adj u v}

variable {adj} {S T : Set V}

theorem mem_cubes {x : V → ℝ} : x ∈ Cubes adj S ↔ (∀ v, |x v| ≤ 1) ∧ (∀ v, v ∉ S → x v = 1) ∧
    ∀ u v, u ≠ v → |x u| ≠ 1 → |x v| ≠ 1 → adj u v := Iff.rfl

theorem one_mem : (1 : V → ℝ) ∈ Cubes adj S := by
  refine ⟨fun v ↦ by simp, fun v _ ↦ rfl, fun u v _ h ↦ ?_⟩
  simp at h

/-- The space is closed in the product. -/
theorem isClosed_cubes : IsClosed (Cubes adj S) := by
  have h : Cubes adj S = (⋂ v, {x : V → ℝ | |x v| ≤ 1}) ∩ (⋂ v, ⋂ (_ : v ∉ S), {x | x v = 1}) ∩
      ⋂ u, ⋂ v, ⋂ (_ : u ≠ v ∧ ¬adj u v), ({x | |x u| = 1} ∪ {x | |x v| = 1}) := by
    ext x
    simp only [mem_cubes, mem_inter_iff, mem_iInter, mem_ofPred_eq, mem_union, and_assoc]
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦
      ⟨fun h u v huv ↦ ?_, fun h u v huv a b ↦ ?_⟩
    · by_contra hc
      rw [not_or] at hc
      exact huv.2 (h u v huv.1 hc.1 hc.2)
    · by_contra hc
      exact (h u v ⟨huv, hc⟩).elim a b
  rw [h]
  refine ((isClosed_iInter fun v ↦ ?_).inter
    (isClosed_iInter fun v ↦ isClosed_iInter fun _ ↦ ?_)).inter
    (isClosed_iInter fun u ↦ isClosed_iInter fun v ↦ isClosed_iInter fun _ ↦ ?_)
  · exact isClosed_le (continuous_apply v).abs continuous_const
  · exact isClosed_eq (continuous_apply v) continuous_const
  · exact (isClosed_eq (continuous_apply u).abs continuous_const).union
      (isClosed_eq (continuous_apply v).abs continuous_const)

/-- The space is compact. -/
theorem isCompact_cubes : IsCompact (Cubes adj S) := by
  refine (isCompact_univ_pi (s := fun _ : V ↦ Icc (-1 : ℝ) 1)
    fun _ ↦ isCompact_Icc).of_isClosed_subset isClosed_cubes fun x hx v _ ↦ ?_
  exact abs_le.mp (hx.1 v)

instance : CompactSpace (Cubes adj S) := isCompact_iff_compactSpace.mp isCompact_cubes

/-- If the free coordinates of `y` lie in a clique `F` inside `S`, then `y` is a point of the
space. -/
theorem mem_of_clique {y : V → ℝ} (F : Set V) (h1 : ∀ v, |y v| ≤ 1) (hS : ∀ v, v ∉ S → y v = 1)
    (hF : ∀ u ∈ F, ∀ v ∈ F, u ≠ v → adj u v) (hy : ∀ v, |y v| ≠ 1 → v ∈ F) :
    y ∈ Cubes adj S :=
  ⟨h1, hS, fun u v huv hu hv ↦ hF u (hy u hu) v (hy v hv) huv⟩

/-- Points are moved along segments when all moving coordinates belong to a clique. -/
theorem segment_mem {p q : V → ℝ} (hp : p ∈ Cubes adj S) (hq : q ∈ Cubes adj S) (F : Set V)
    (hF : ∀ u ∈ F, ∀ v ∈ F, u ≠ v → adj u v) (h : ∀ v, v ∉ F → p v = q v ∧ |p v| = 1)
    {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) : (1 - t) • p + t • q ∈ Cubes adj S := by
  refine mem_of_clique F (fun v ↦ ?_) (fun v hv ↦ ?_) hF fun v hv ↦ ?_
  · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    have a := abs_le.mp (hp.1 v)
    have b := abs_le.mp (hq.1 v)
    rw [abs_le]
    constructor <;> nlinarith
  · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, hp.2.1 v hv, hq.2.1 v hv]
    ring
  · by_contra hc
    obtain ⟨a, b⟩ := h v hc
    apply hv
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, ← a]
    rw [show (1 - t) * p v + t * p v = p v by ring]
    exact b

/-- Maps are homotopic when their values differ in the coordinates of a clique. -/
theorem homotopic_of_clique {X : Type*} [TopologicalSpace X] (f g : C(X, Cubes adj S))
    (h : ∀ x, ∃ F : Set V, (∀ u ∈ F, ∀ v ∈ F, u ≠ v → adj u v) ∧
      ∀ v, v ∉ F → (f x).val v = (g x).val v ∧ |(f x).val v| = 1) : f.Homotopic g := by
  have hm (p : I × X) : (1 - (p.1 : ℝ)) • (f p.2).val + (p.1 : ℝ) • (g p.2).val ∈
      Cubes adj S := by
    obtain ⟨F, hF, hv⟩ := h p.2
    exact segment_mem (f p.2).property (g p.2).property F hF hv p.1.property.1 p.1.property.2
  refine ⟨⟨⟨fun p ↦ ⟨_, hm p⟩, ?_⟩, fun x ↦ ?_, fun x ↦ ?_⟩⟩
  · refine Continuous.subtype_mk ?_ _
    exact ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).smul
      (continuous_subtypeVal.comp (f.continuous.comp continuous_snd))).add
      ((continuous_subtypeVal.comp continuous_fst).smul
        (continuous_subtypeVal.comp (g.continuous.comp continuous_snd)))
  · apply Subtype.ext
    simp
  · apply Subtype.ext
    simp

variable [DecidableEq V]

/-- Changing the sign of a coordinate of `S`. -/
def flip (v : V) (hv : v ∈ S) : C(Cubes adj S, Cubes adj S) where
  toFun x := ⟨Function.update x.val v (-x.val v), by
    have ha (u : V) : |Function.update x.val v (-x.val v) u| = |x.val u| := by
      by_cases h : u = v
      · subst h; simp
      · simp [h]
    refine ⟨fun u ↦ (ha u).le.trans (x.property.1 u), fun u hu ↦ ?_, fun u u' huu h h' ↦ ?_⟩
    · have : u ≠ v := fun e ↦ hu (e ▸ hv)
      simpa [this] using x.property.2.1 u hu
    · exact x.property.2.2 u u' huu (ha u ▸ h) (ha u' ▸ h')⟩
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    exact continuous_subtypeVal.update v ((continuous_apply v).comp continuous_subtypeVal).neg

theorem flip_val (v : V) (hv : v ∈ S) (x : Cubes adj S) :
    (flip v hv x).val = Function.update x.val v (-x.val v) := rfl

/-- Setting one coordinate to a sign. -/
def put (v : V) (e : ℝ) (he : |e| = 1) (hv : v ∈ S) : C(Cubes adj (S \ {v}), Cubes adj S) where
  toFun x := ⟨Function.update x.val v e, by
    refine ⟨fun u ↦ ?_, fun u hu ↦ ?_, fun u u' huu h h' ↦ ?_⟩
    · by_cases h : u = v
      · subst h; simp [he]
      · simpa [h] using x.property.1 u
    · have : u ≠ v := fun e ↦ hu (e ▸ hv)
      simpa [this] using x.property.2.1 u fun a ↦ hu a.1
    · have hu : u ≠ v := by rintro rfl; simp [he] at h
      have hu' : u' ≠ v := by rintro rfl; simp [he] at h'
      exact x.property.2.2 u u' huu (by simpa [hu] using h) (by simpa [hu'] using h')⟩
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    exact continuous_subtypeVal.update v continuous_const

/-- Setting a coordinate to one, as a map to the smaller space. -/
def drop (v : V) : C(Cubes adj S, Cubes adj (S \ {v})) where
  toFun x := ⟨Function.update x.val v 1, by
    refine ⟨fun u ↦ ?_, fun u hu ↦ ?_, fun u u' huu h h' ↦ ?_⟩
    · by_cases h : u = v
      · subst h; simp
      · simpa [h] using x.property.1 u
    · by_cases h : u = v
      · subst h; simp
      · simpa [h] using x.property.2.1 u fun a ↦ hu ⟨a, h⟩
    · have hu : u ≠ v := by rintro rfl; simp at h
      have hu' : u' ≠ v := by rintro rfl; simp at h'
      exact x.property.2.2 u u' huu (by simpa [hu] using h) (by simpa [hu'] using h')⟩
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    exact continuous_subtypeVal.update v continuous_const

/-- A map whose coordinate at `v` takes only one of the two signs can be pushed to the face
on which this coordinate is constant. -/
theorem homotopic_push {X : Type*} [TopologicalSpace X] (f : C(X, Cubes adj S)) (v : V)
    (hv : v ∈ S) (e : ℝ) (he : |e| = 1) (h : ∀ x, |(f x).val v| = 1 → (f x).val v = e) :
    f.Homotopic ((put v e he hv).comp ((drop v).comp f)) := by
  refine homotopic_of_clique _ _ fun x ↦ ⟨{u | |(f x).val u| ≠ 1},
    fun u hu u' hu' huu ↦ (f x).property.2.2 u u' huu hu hu', fun u hu ↦ ?_⟩
  have hu' : |(f x).val u| = 1 := not_not.mp hu
  refine ⟨?_, hu'⟩
  change (f x).val u = Function.update (Function.update (f x).val v 1) v e u
  by_cases hv : u = v
  · subst hv
    simpa using h x hu'
  · simp [hv]

end TopologyByExample.OpenProblems.Resolved.CubeManifold
