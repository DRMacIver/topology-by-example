/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RayRemainder.Paths
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Reflecting finite projections in a countable set of coordinates

Record a finite projection by the joint values it takes after rounding to a
finite alphabet. With a fixed finite set of parameters, countably many choices
of extra coordinates suffice to reproduce all such records. Closing under these
choices lets one copy any finite projection, to arbitrary precision, while
fixing the parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.RayRemainder

variable {ι X : Type}

/-- Mesh used in the finite records. -/
def mesh (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- Each mesh is positive. -/
theorem mesh_pos (n : ℕ) : 0 < mesh n := by
  unfold mesh
  positivity

/-- The meshes shrink to zero. -/
theorem mesh_zero : Tendsto mesh atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat

private theorem alphabet (n : ℕ) :
    ∃ k : ℕ, ∃ c : I → Fin k, ∀ x y, c x = c y → dist x y < mesh n := by
  classical
  obtain ⟨s, _, hs, hc⟩ :=
    (isCompact_univ (X := I)).finite_cover_balls (half_pos (mesh_pos n))
  have hex (x : I) : ∃ y : s, dist x y.val < mesh n / 2 := by
    obtain ⟨y, hy, hyx⟩ := mem_iUnion₂.mp (hc (mem_univ x))
    exact ⟨⟨y, hy⟩, hyx⟩
  choose b hb using hex
  let := hs.fintype
  refine ⟨Fintype.card s, fun x ↦ Fintype.equivFin s (b x), fun x y h ↦ ?_⟩
  have he := (Fintype.equivFin s).injective h
  have hy : dist y (b x).val < mesh n / 2 := he.symm ▸ hb y
  exact (dist_triangle_right x y _).trans_lt
    ((add_lt_add (hb x) hy).trans_eq (add_halves _))

private def code (n : ℕ) : I → Fin (alphabet n).choose :=
  (alphabet n).choose_spec.choose

private theorem code_near (n : ℕ) (x y : I) (h : code n x = code n y) :
    dist x y < mesh n := (alphabet n).choose_spec.choose_spec x y h

private def record (e : X → ι → I) (F : Finset ι) (n k : ℕ) (u : Fin k → ι) (x : X) :
    (F → Fin (alphabet n).choose) × (Fin k → Fin (alphabet n).choose) :=
  (fun i ↦ code n (e x i.val), fun j ↦ code n (e x (u j)))

private def diagram (e : X → ι → I) (F : Finset ι) (n k : ℕ) (u : Fin k → ι) :=
  range (record e F n k u)

/-- Coordinates selected as representatives with parameters in a finite set. -/
def representatives (e : X → ι → I) (F : Finset ι) : Set ι :=
  ⋃ n, ⋃ k, ⋃ t : range (diagram e F n k), range t.property.choose

/-- Only countably many representatives are required. -/
theorem countable_representatives (e : X → ι → I) (F : Finset ι) :
    (representatives e F).Countable := by
  classical
  exact countable_iUnion fun n ↦ countable_iUnion fun k ↦
    countable_iUnion fun _ ↦ countable_range _

/-- Closure under finite records. -/
@[expose] def Reflects (e : X → ι → I) (A : Set ι) : Prop :=
  ∀ F : Finset ι, (F : Set ι) ⊆ A → representatives e F ⊆ A

/-- Extend a countable set to one closed under the representatives. -/
theorem reflecting_hull (e : X → ι → I) {S : Set ι} (hs : S.Countable) :
    ∃ A : Set ι, A.Countable ∧ S ⊆ A ∧ Reflects e A := by
  obtain ⟨A, ha, hc⟩ := SigmaProduct.exists_countable_closed_off
    (fun F ↦ S ∪ representatives e F) (fun F ↦ hs.union (countable_representatives e F))
  exact ⟨A, ha, subset_union_left.trans (hc ∅ (by simp)),
    fun F hf ↦ subset_union_right.trans (hc F hf)⟩

/-- Approximate each finite projection by one supported on a reflecting set.
The substitution leaves the old coordinates fixed. -/
theorem Reflects.copy {e : X → ι → I} {A : Set ι} (ha : Reflects e A) (G : Finset ι)
    {ε : ℝ} (hε : 0 < ε) : ∃ ρ : ι → ι, (∀ i ∈ A, ρ i = i) ∧
      (∀ i ∈ G, ρ i ∈ A) ∧ Approx G ε e (fun x i ↦ e x (ρ i)) := by
  classical
  obtain ⟨n, hn⟩ := (mesh_zero.eventually (gt_mem_nhds hε)).exists
  let F := G.filter (· ∈ A)
  have hf : (F : Set ι) ⊆ A := fun _ hi ↦ (Finset.mem_filter.mp hi).2
  let k := Fintype.card G
  let v : G ≃ Fin k := Fintype.equivFin G
  let u (j : Fin k) := (v.symm j).val
  let t : range (diagram e F n k) := ⟨_, mem_range_self u⟩
  let r := t.property.choose
  have hr : diagram e F n k r = diagram e F n k u := t.property.choose_spec
  have hra (j : Fin k) : r j ∈ A :=
    ha F hf (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨k, mem_iUnion.mpr ⟨t, mem_range_self j⟩⟩⟩)
  let ρ (i : ι) := if i ∈ A then i else if hi : i ∈ G then r (v ⟨i, hi⟩) else i
  have hn' (x y : X) (h : record e F n k u x = record e F n k r y) :
      Near G ε (e x) (fun i ↦ e y (ρ i)) := by
    intro i hi
    apply lt_trans _ hn
    apply code_near
    by_cases hia : i ∈ A
    · simp only [ρ, ite_eq_left hia]
      exact congrFun (congrArg Prod.fst h) (⟨i, Finset.mem_filter.mpr ⟨hi, hia⟩⟩ : F)
    · have hj := congrFun (congrArg Prod.snd h) (v ⟨i, hi⟩)
      simpa only [record, u, Equiv.symm_apply_apply, ρ, ite_eq_right hia, dite_eq_left hi] using hj
  refine ⟨ρ, fun i hi ↦ ite_eq_left hi, ?_, ?_, ?_⟩
  · intro i hi
    by_cases hia : i ∈ A
    · simpa only [ρ, ite_eq_left hia]
    · simpa only [ρ, ite_eq_right hia, dite_eq_left hi] using hra (v ⟨i, hi⟩)
  · intro x
    obtain ⟨y, hy⟩ := hr.symm.subset (mem_range_self (f := record e F n k u) x)
    exact ⟨y, hn' x y hy.symm⟩
  · intro y
    obtain ⟨x, hx⟩ := hr.subset (mem_range_self (f := record e F n k r) y)
    exact ⟨x, hn' x y hx⟩

end TopologyByExample.OpenProblems.Resolved.RayRemainder
