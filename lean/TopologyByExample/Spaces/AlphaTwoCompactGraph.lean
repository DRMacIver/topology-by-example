/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoCompactRecursion
public import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# A Boolean graph with countably many corrections

A matrix in the group has a stage projecting it exactly onto the visible
coordinates. Convergence in those coordinates lifts whenever the list of
prescribed null sets includes the relevant first-coordinate differences.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F Pos reserve reserve_large)

/-- Projection onto the first factor and the coordinates below α. -/
def proj (α : OmegaOne) (p : Ambient) : Visible α := (p.1, fun i ↦ p.2 i.val)

theorem continuous_proj (α : OmegaOne) : Continuous (proj α) :=
  continuous_fst.prodMk (continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_snd)

namespace System

variable {r : Plan} (s : System r)

/-- The character at each stage. -/
def χ : Family := fun α ↦ (s.q α).char

/-- The graph of the characters with countably many changes in the second factor. -/
def G : AddSubgroup Ambient where
  carrier := {p | {i | p.2 i ≠ s.χ i p.1}.Countable}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy
    refine (Set.Countable.union hx hy).mono fun i hi ↦ ?_
    by_contra h
    have ha : x.2 i = s.χ i x.1 := not_ne_iff.mp fun ha ↦ h (Or.inl ha)
    have hb : y.2 i = s.χ i y.1 := not_ne_iff.mp fun hb ↦ h (Or.inr hb)
    exact hi (by simp [ha, hb])
  neg_mem' := by
    intro x hx
    refine Set.Countable.mono ?_ hx
    intro i hi h
    exact hi (by simp [show x.2 i = s.χ i x.1 from h])

/-- The schedule records the correct visible coordinates and the matrix
already lies on the exact graph at all subsequent coordinates. -/
structure Hit (a : Matrix) (α : OmegaOne) : Prop where
  first : ∀ i, (s.b α i).1 = (a i).1
  visible : ∀ i, view (fun j : Iio α ↦ s.χ j.val) (s.b α i) = proj α (a i)
  exact_graph : ∀ i, ∀ β ≥ α, (a i).2 β = s.χ β (a i).1

theorem hit (a : Matrix) (ha : ∀ i, a i ∈ s.G) (T : Set OmegaOne) (ht : T.Countable) :
    ∃ α, (∀ β ∈ T, β < α) ∧ s.Hit a α := by
  let u : Matrix := fun i ↦ ((a i).1, fun β ↦ (a i).2 β - s.χ β (a i).1)
  have hu : Supported u := by
    intro i
    change {β | (a i).2 β - s.χ β (a i).1 ≠ 0}.Countable
    simp_rw [Ne, sub_eq_zero]
    exact ha i
  obtain ⟨α, he, hT, hz⟩ := s.book u hu T ht
  refine ⟨α, hT, fun i ↦ by rw [he], fun i ↦ ?_,
    fun i β hb ↦ sub_eq_zero.mp (hz i β hb)⟩
  rw [he]
  exact Prod.ext rfl (funext fun β ↦ add_sub_cancel _ _)

variable {α : OmegaOne}

/-- Extend visible data by the exact graph on the remaining coordinates. -/
def lift (p : Visible α) : Ambient :=
  (p.1, fun β ↦ if h : β < α then p.2 ⟨β, h⟩ else s.χ β p.1)

theorem lift_mem (p : Visible α) : s.lift p ∈ s.G := by
  refine (OmegaOne.countable_Iio α).mono fun β hβ ↦ ?_
  exact lt_of_not_ge fun h ↦ hβ (dite_eq_right h.not_gt)

theorem lift_zero (α : OmegaOne) : s.lift (0 : Visible α) = 0 := by
  exact Prod.ext rfl (funext fun β ↦ by simp [lift])

theorem lift_tendsto {I : Type} {l : Filter I} {x : I → Ambient} {p : Visible α}
    (h : ∀ i, ∀ β ≥ α, (x i).2 β = s.χ β (x i).1)
    (ht : Tendsto (proj α ∘ x) l (𝓝 p)) {P : Set K} (hp : P ∈ through s.q α)
    (he : ∀ᶠ i in l, (x i).1 - p.1 ∈ P) : Tendsto x l (𝓝 (s.lift p)) := by
  have hv : Tendsto (fun i ↦ (x i).1 - p.1) l (𝓝 0) := by
    simpa [proj] using ht.fst_nhds.sub_const p.1
  refine ht.fst_nhds.prodMk_nhds (tendsto_pi_nhds.mpr fun β ↦ ?_)
  split
  next hβ => exact tendsto_pi_nhds.mp ht.snd_nhds ⟨β, hβ⟩
  next hβ =>
    have hle := le_of_not_gt hβ
    have hn : Null (s.χ β) P := (s.accepted β).respects _ (through_mono s.q hle hp)
    have hz : {(0 : F)} ∈ 𝓝 (0 : F) := by rw [nhds_discrete]; exact mem_pure.mpr rfl
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [(hn.tendsto hv he).eventually hz] with i hi
    rw [h i β hle]
    change s.χ β ((x i).1 - p.1) = 0 at hi
    rwa [map_sub, sub_eq_zero, eq_comm] at hi

end System

end TopologyByExample.Alpha.CompactRamsey
