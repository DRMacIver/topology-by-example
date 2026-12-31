/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.PathConnected
public import TopologyByExample.Spaces.SparseTwin017
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith

/-!
# Finite approximations to a continuum by loops

Embed the continuum in a cube with a specified point at the centre. A finite
projection can be approximated by a loop at the centre. Indeed, short segments
join nearby points, so all the points are joined to the centre in a small
neighbourhood of the projection. It suffices to visit a finite net.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.RayRemainder

variable {ι X Y Z : Type}

/-- All coordinates of the base point are the midpoint. -/
def centre : I := ⟨1 / 2, by constructor <;> norm_num⟩

/-- Each coordinate of a loop in the cube. -/
abbrev Loop := Path centre centre

/-- Evaluate a family of loops. -/
def sample (v : ι → Loop) (t : I) : ι → I := fun i ↦ v i t

/-- Two points agree to a specified precision on the specified coordinates. -/
def Near (F : Finset ι) (ε : ℝ) (x y : ι → I) : Prop :=
  ∀ i ∈ F, dist (x i) (y i) < ε

/-- The two ranges approximate each other in a finite projection. -/
def Approx (F : Finset ι) (ε : ℝ) (e : X → ι → I) (g : Y → ι → I) : Prop :=
  (∀ x, ∃ y, Near F ε (e x) (g y)) ∧ ∀ y, ∃ x, Near F ε (e x) (g y)

/-- Fewer coordinates and a larger error weaken the condition. -/
theorem Approx.mono {F G : Finset ι} {δ ε : ℝ} {e : X → ι → I} {g : Y → ι → I}
    (h : Approx F δ e g) (hg : G ⊆ F) (he : δ ≤ ε) : Approx G ε e g := by
  have hs {x y : ι → I} (hn : Near F δ x y) : Near G ε x y :=
    fun i hi ↦ (hn i (hg hi)).trans_le he
  exact ⟨fun x ↦ (h.1 x).imp fun _ ↦ hs, fun y ↦ (h.2 y).imp fun _ ↦ hs⟩

/-- Composition adds errors. -/
theorem Approx.trans {F : Finset ι} {δ ε : ℝ} {e : X → ι → I} {g : Y → ι → I}
    {f : Z → ι → I} (h : Approx F δ e g) (k : Approx F ε g f) :
    Approx F (δ + ε) e f := by
  have hs {x y z : ι → I} (hn : Near F δ x y) (hm : Near F ε y z) :
      Near F (δ + ε) x z :=
    fun i hi ↦ (dist_triangle _ _ _).trans_lt (add_lt_add (hn i hi) (hm i hi))
  constructor
  · intro x
    obtain ⟨y, hy⟩ := h.1 x
    obtain ⟨z, hz⟩ := k.1 y
    exact ⟨z, hs hy hz⟩
  · intro z
    obtain ⟨y, hy⟩ := k.2 z
    obtain ⟨x, hx⟩ := h.2 y
    exact ⟨x, hs hx hy⟩

/-- Short segments stay close to their initial point. -/
private theorem segment {F : Finset ι} {ε : ℝ} {x y : ι → I} (h : Near F ε x y) :
    JoinedIn {z | Near F ε x z} x y := by
  let p (t : I) (i : ι) : I :=
    ⟨(1 - (t : ℝ)) * (x i : ℝ) + t * (y i : ℝ), by
      constructor
      · exact add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2)
          (x i).property.1)
          (mul_nonneg t.property.1 (y i).property.1)
      · nlinarith [mul_le_mul_of_nonneg_left (x i).property.2
          (sub_nonneg.mpr t.property.2),
          mul_le_mul_of_nonneg_left (y i).property.2 t.property.1]⟩
  have hc : Continuous p := by
    refine continuous_pi fun i ↦ Continuous.subtype_mk ?_ _
    fun_prop
  have h₀ : p 0 = x := by ext i; simp [p]
  have h₁ : p 1 = y := by ext i; simp [p]
  refine ⟨⟨⟨p, hc⟩, h₀, h₁⟩, fun t i hi ↦ ?_⟩
  change dist (x i) (p t i) < ε
  apply lt_of_le_of_lt _ (h i hi)
  change dist (x i : ℝ) ((1 - (t : ℝ)) * (x i : ℝ) + t * (y i : ℝ)) ≤
    dist (x i : ℝ) (y i : ℝ)
  rw [Real.dist_eq, Real.dist_eq,
    show (x i : ℝ) - ((1 - (t : ℝ)) * x i + t * y i) = t * ((x i : ℝ) - y i) by ring,
    abs_mul, abs_of_nonneg t.property.1]
  exact mul_le_of_le_one_left (abs_nonneg _) t.property.2

private theorem path_through {T : Type} [TopologicalSpace T] {s : Set T} {p : T}
    (hp : p ∈ s) (e : X → T) (h : ∀ x, JoinedIn s p (e x)) (F : Finset X) :
    ∃ v : Path p p, range v ⊆ s ∧ ∀ x ∈ F, e x ∈ range v := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    exact ⟨Path.refl p, by rintro _ ⟨t, rfl⟩; exact hp, by simp⟩
  | @insert x F _ ih =>
    obtain ⟨w, hw, hf⟩ := ih
    obtain ⟨v, hv⟩ := h x
    refine ⟨w.trans (v.trans v.symm), ?_, ?_⟩
    · rw [Path.trans_range, Path.trans_range]
      refine union_subset hw (union_subset (range_subset_iff.mpr hv) ?_)
      exact range_subset_iff.mpr fun t ↦ hv (unitInterval.symm t)
    · intro z hz
      rw [Path.trans_range, Path.trans_range]
      rcases Finset.mem_insert.mp hz with rfl | hz
      · exact .inr (.inl ⟨1, v.target⟩)
      · exact .inl (hf z hz)

variable [TopologicalSpace X]

private theorem near_open {e : X → ι → I} (he : Continuous e) (F : Finset ι)
    (ε : ℝ) (x : X) : IsOpen {y | Near F ε (e x) (e y)} := by
  have heq : {y | Near F ε (e x) (e y)} =
      ⋂ i ∈ F, {y | dist (e x i) (e y i) < ε} := by
    ext y
    simp [Near]
  rw [heq]
  exact isOpen_biInter_finset fun i _ ↦ isOpen_lt
    (continuous_const.dist ((continuous_apply i).comp he)) continuous_const

/-- A loop approximating a compact connected set on finitely many coordinates. -/
theorem finite_loop [CompactSpace X] [ConnectedSpace X] {e : X → ι → I}
    (he : Continuous e) (p : X) (hp : ∀ i, e p i = centre) (F : Finset ι)
    {ε : ℝ} (hε : 0 < ε) : ∃ v : ι → Loop, Approx F ε e (sample v) := by
  let T := {z | ∃ x, Near F ε (e x) z}
  have hr (x : X) : Near F ε (e x) (e x) := fun i _ ↦ (dist_self _).trans_lt hε
  let S := {x | JoinedIn T (e p) (e x)}
  have hj {x y : X} (hxy : Near F ε (e x) (e y)) : JoinedIn T (e x) (e y) :=
    (segment hxy).mono fun z hz ↦ ⟨x, hz⟩
  have hs : IsClopen S := by
    constructor
    · rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
      exact fun x hx ↦ ⟨_, fun y hy h ↦ hx (JoinedIn.trans h (hj hy).symm),
        near_open he F ε x, hr x⟩
    · rw [isOpen_iff_forall_mem_open]
      exact fun x hx ↦ ⟨_, fun y hy ↦ JoinedIn.trans hx (hj hy), near_open he F ε x, hr x⟩
  have hs' : S = univ := hs.eq_univ ⟨p, JoinedIn.refl ⟨p, hr p⟩⟩
  have hs'' (x : X) : JoinedIn T (e p) (e x) := hs'.symm.subset (mem_univ x)
  obtain ⟨D, hd⟩ := isCompact_univ.elim_finite_subcover _ (near_open he F ε)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hr x⟩)
  obtain ⟨v, hv, hvd⟩ := path_through (s := T) ⟨p, hr p⟩ e hs'' D
  let w (i : ι) : Loop := ⟨⟨fun t ↦ v t i, (continuous_apply i).comp v.continuous⟩,
    by simpa using (congrFun v.source i).trans (hp i),
    by simpa using (congrFun v.target i).trans (hp i)⟩
  refine ⟨w, fun x ↦ ?_, fun t ↦ hv (mem_range_self t)⟩
  obtain ⟨y, hy, hyx⟩ := mem_iUnion₂.mp (hd (mem_univ x))
  obtain ⟨t, ht⟩ := hvd y hy
  refine ⟨t, fun i hi ↦ ?_⟩
  change dist (e x i) (v t i) < ε
  rw [ht, dist_comm]
  exact hyx i hi

end TopologyByExample.OpenProblems.Resolved.RayRemainder
