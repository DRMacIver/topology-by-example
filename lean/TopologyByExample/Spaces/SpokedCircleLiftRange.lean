/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpokedCircle
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Data.Set.Countable

/-!
# Excursions of real functions on the spoked circle

Consider subpaths with equal integral endpoint values, attaining a maximum
and a minimum differing by one. The possible heights of the maximum above
the endpoints form a closed set for a continuous real function.

In the interior of the unit interval the possible heights are countable.
On the countably many marked arcs this follows from second countability.
On the circle both turning angles are the same, so at least one extremal
value must come from the function on the circle itself.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.SpokedCircle

/-- An excursion of a real path from a common integral endpoint value to
heights r and r−1 relative to that value, with no overshoot. -/
def Excursion (f : I → ℝ) (r : ℝ) (a b u v : I) : Prop :=
  u ∈ Icc a b ∧ v ∈ Icc a b ∧ (f a : A) = 0 ∧ f b = f a ∧
    f u = f a + r ∧ f v = f a + r - 1 ∧
    ∀ t, t ≤ a ∨ b ≤ t ∨ f v ≤ f t ∧ f t ≤ f u

/-- Excursion heights along members of a path family. -/
def offsets (F : Index × I → ℝ) : Set ℝ :=
  {r | ∃ d a b u v, Excursion (fun t ↦ F (d, t)) r a b u v}

/-- The possible heights form a closed set because all witnesses lie in a
compact parameter space and the inequalities are closed conditions. -/
theorem isClosed_offsets {F : Index × I → ℝ} (hf : Continuous F) : IsClosed (offsets F) := by
  let _ := compact_index
  let W : Set (ℝ × Index × I × I × I × I) :=
    {p | Excursion (fun t ↦ F (p.2.1, t)) p.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2.1 p.2.2.2.2.2}
  have he : offsets F = Prod.fst '' W := by
    ext r
    constructor
    · rintro ⟨d, a, b, u, v, h⟩
      exact ⟨(r, d, a, b, u, v), h, rfl⟩
    · rintro ⟨⟨_, d, a, b, u, v⟩, h, rfl⟩
      exact ⟨d, a, b, u, v, h⟩
  rw [he]
  apply isClosedMap_fst_of_compactSpace
  simp only [W, Excursion, mem_Icc, Set.ofPred_and, Set.ofPred_forall, Set.ofPred_or]
  repeat' first
    | apply IsClosed.inter
    | apply IsClosed.union
    | apply isClosed_iInter; intro t
    | exact isClosed_le (by fun_prop) (by fun_prop)
    | exact isClosed_eq (by fun_prop) (by fun_prop)

variable {f : I → ℝ} {r : ℝ} {a b u v : I}

private theorem Excursion.extrema (h : Excursion f r a b u v) (hr : r ∈ Ioo 0 1) :
    u ∈ Ioo a b ∧ v ∈ Ioo a b ∧ IsLocalExtr f u ∧ IsLocalExtr f v := by
  obtain ⟨hu, hv, -, hb, h₁, h₂, hbound⟩ := h
  have hu' : u ∈ Ioo a b := by
    refine ⟨lt_of_le_of_ne hu.1 ?_, lt_of_le_of_ne hu.2 ?_⟩
    · rintro rfl
      linarith [hr.1]
    · rintro rfl
      linarith [hr.1]
  have hv' : v ∈ Ioo a b := by
    refine ⟨lt_of_le_of_ne hv.1 ?_, lt_of_le_of_ne hv.2 ?_⟩
    · rintro rfl
      linarith [hr.2]
    · rintro rfl
      linarith [hr.2]
  have hle (t : I) (ht : t ∈ Ioo a b) : f v ≤ f t ∧ f t ≤ f u :=
    ((hbound t).resolve_left ht.1.not_ge).resolve_left ht.2.not_ge
  exact ⟨hu', hv', Or.inr (Filter.mem_of_superset (Ioo_mem_nhds hu'.1 hu'.2)
    fun t ht ↦ (hle t ht).2), Or.inl (Filter.mem_of_superset (Ioo_mem_nhds hv'.1 hv'.2)
      fun t ht ↦ (hle t ht).1)⟩

private theorem Excursion.angles (h : Excursion f r a b u v) :
    (f u : A) = r ∧ (f v : A) = r := by
  obtain ⟨-, -, hz, -, hu, hv, -⟩ := h
  rw [hu, hv, AddCircle.coe_sub, AddCircle.coe_add, hz, AddCircle.coe_period, zero_add, sub_zero]
  exact ⟨rfl, rfl⟩

private def critical {T : Type*} [TopologicalSpace T] (g : T → ℝ) : Set A :=
  ((↑) : ℝ → A) '' (g '' {x | IsLocalExtr g x})

private theorem countable_critical {T : Type*} [TopologicalSpace T]
    [SecondCountableTopology T] (g : T → ℝ) : (critical g).Countable :=
  (countable_localExtremalValues g).image _

private theorem on_circle (g : A → ℝ) (s : heights)
    (h : Excursion (fun t ↦ g (angle s t)) r a b u v) (hr : r ∈ Ioo 0 1) :
    (r : A) ∈ critical (fun z : ℝ ↦ g z) := by
  let G (z : ℝ) := g z
  have hc : Continuous (angle s) := continuous_angle.comp (continuous_const.prodMk continuous_id)
  have hturn (t : I) (he : IsLocalExtr (angle s) t) (ht : t ∈ Ioo a b) :
      G (angle s t) = g s.val := by
    rcases angle_extremum s ht he with h | h
    · rw [h]
    rw [h, show G (s.val - 1) = g s.val by
      unfold G
      rw [AddCircle.coe_sub, AddCircle.coe_period, sub_zero]]
  obtain ⟨hu, hv, hmu, hmv⟩ := h.extrema hr
  obtain ⟨h₁, h₂⟩ := h.angles
  rcases isLocalExtr_or_of_comp (g := G) hc hu hmu with htu | hgu
  · rcases isLocalExtr_or_of_comp (g := G) hc hv hmv with htv | hgv
    · have he := (hturn u htu hu).trans (hturn v htv hv).symm
      obtain ⟨-, -, -, -, hup, hvp, -⟩ := h
      unfold G at he
      linarith
    exact ⟨_, ⟨_, hgv, rfl⟩, h₂⟩
  exact ⟨_, ⟨_, hgu, rfl⟩, h₁⟩

/-- For any real function on the space, excursion heights in the interior of
the unit interval form a countable set. -/
theorem countable_offsets (L : Space → ℝ) :
    (offsets (L ∘ spoke) ∩ Ioo 0 1).Countable := by
  let ext := Function.extend (Subtype.val : Space → A × (ℚ → I)) L (fun _ ↦ (0 : ℝ))
  let g (z : A) := ext (z, fun _ ↦ 0)
  let f (q : Label) (t : I) := L (spoke (marked q, t))
  let S := critical (fun z : ℝ ↦ g z) ∪ ⋃ q : Label, critical (f q)
  have hs : S.Countable := (countable_critical _).union
    (countable_iUnion fun q ↦ countable_critical (f q))
  have hm : MapsTo ((↑) : ℝ → A) (offsets (L ∘ spoke) ∩ Ioo 0 1) S := by
    rintro r ⟨⟨d, a, b, u, v, h⟩, hr⟩
    rcases index_cases d with ⟨s, rfl⟩ | ⟨q, rfl⟩
    · have he (t : I) : g (angle s t) = L (spoke (unmarked s, t)) := by
        unfold g ext
        change Function.extend (Subtype.val : Space → A × (ℚ → I)) L _
          (spoke (unmarked s, t)).val = _
        exact Subtype.val_injective.extend_apply _ _ _
      exact Or.inl (on_circle g s (by simp only [he]; exact h) hr)
    · obtain ⟨-, -, hu, -⟩ := h.extrema hr
      exact Or.inr (mem_iUnion.mpr ⟨q, _, ⟨u, hu, rfl⟩, h.angles.1⟩)
  apply hm.countable_of_injOn _ hs
  refine (AddCircle.injOn_coe_Ico (1 : ℝ) 0).mono ?_
  exact fun _ hx ↦ ⟨hx.2.1.le, by rw [zero_add]; exact hx.2.2⟩

end TopologyByExample.SpokedCircle
