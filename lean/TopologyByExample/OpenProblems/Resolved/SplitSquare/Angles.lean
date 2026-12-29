/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitSquare.Cones
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# Merging two directions without losing scalar continuity

A continuous real function on a plane takes the same value at two distinct
directions. Above any set of full labels one may choose such pairs and replace
the full fibres by these double points. The resulting function is continuous
because values only disappear on other fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter Function Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SplitSquare

variable {s : Mode} {t : Z} {g h : Coord → ℝ}

public theorem Allows.on_fibre (ha : Allows s t g) : Continuous fun d : C ↦ g (t, d) := by
  refine continuous_iff_continuousAt.mpr fun d U hU ↦ ?_
  obtain ⟨W, hw, V, hv, hu⟩ := ha d U hU
  have hc : Continuous (centre s) := by
    rcases s with _ | (_ | ⟨a, b, e⟩)
    · exact continuous_const
    · exact continuous_id
    · exact continuous_const
  rw [Filter.mem_map]
  refine mem_of_superset (show centre s ⁻¹' V ∈ 𝓝 d from hc.continuousAt hv) ?_
  intro z hz
  exact hu (t, z) (mem_of_mem_nhds hw) (by rw [view_same]; exact hz)

public theorem Allows.const_of_ne (ha : Allows s t g) (hs : s ≠ some .full)
    (a b : C) : g (t, a) = g (t, b) := by
  by_contra hn
  obtain ⟨W, hw, V, hv, hu⟩ := ha a _ (isOpen_compl_singleton.mem_nhds hn)
  have he : centre s a = centre s b := by
    rcases s with _ | (_ | ⟨u, v, e⟩)
    · rfl
    · exact (hs rfl).elim
    · rfl
  exact hu (t, b) (mem_of_mem_nhds hw)
    (by rw [view_same, ← he]; exact mem_of_mem_nhds hv) rfl

public theorem Allows.plain (ha : Allows none t g) (d : C) {U : Set ℝ}
    (hu : U ∈ 𝓝 (g (t, d))) : ∃ W ∈ 𝓝 t, ∀ z ∈ W, ∀ u, g (z, u) ∈ U := by
  obtain ⟨W, hw, V, hv, h⟩ := ha d U hu
  refine ⟨W, hw, fun z hz u ↦ h (z, u) hz ?_⟩
  have hz : view none t (z, u) = centre none d := by
    unfold view
    split <;> rfl
  exact hz.symm ▸ mem_of_mem_nhds hv

public theorem Allows.from_plain (ha : Allows none t g) (s' : Mode) : Allows s' t g := by
  intro d U hU
  obtain ⟨W, hw, hu⟩ := ha.plain d hU
  exact ⟨W, hw, univ, univ_mem, fun x hx _ ↦ hu _ hx _⟩

public theorem Allows.restrict (ha : Allows s t g)
    (he : ∀ d, h (t, d) = g (t, d))
    (hh : ∀ z, z ≠ t → ∀ d, ∃ u, h (z, d) = g (z, u)) : Allows s t h := by
  intro d U hU
  rw [he] at hU
  obtain ⟨W, hw, V, hv, hu⟩ := ha d U hU
  refine ⟨W, hw, V, hv, ?_⟩
  rintro ⟨z, u⟩ hz hv'
  by_cases ht : z = t
  · subst z
    rw [he]
    exact hu _ hz hv'
  obtain ⟨v, hvu⟩ := hh z ht u
  rw [hvu]
  exact hu _ hz (by rw [view_ne s ht] at hv' ⊢; exact hv')

private theorem equal_pair (f : C → ℝ) (hf : Continuous f) :
    ∃ a b : C, a ≠ b ∧ f a = f b := by
  let a (u : ℝ) : C := (u, 1 - |u|)
  let b (u : ℝ) : C := (-u, |u| - 1)
  let d (u : ℝ) := f (a u) - f (b u)
  have hd : Continuous d :=
    (hf.comp (continuous_id.prodMk (continuous_const.sub continuous_id.abs))).sub
      (hf.comp (continuous_id.neg.prodMk (continuous_id.abs.sub continuous_const)))
  have he : d (-1) = -d 1 := by simp [d, a, b]
  have h : 0 ∈ Set.uIcc (d (-1)) (d 1) := by
    rw [he, Set.mem_uIcc]
    rcases le_total 0 (d 1) with hl | hl
    · left; exact ⟨by linarith, hl⟩
    · right; exact ⟨hl, by linarith⟩
  obtain ⟨u, _, hu⟩ := intermediate_value_uIcc hd.continuousOn h
  refine ⟨a u, b u, ?_, sub_eq_zero.mp hu⟩
  intro h
  have hx : u = -u := congrArg Prod.fst h
  have hz : u = 0 := by linarith
  norm_num [a, b, hz] at h

private theorem allows_pair (ha : Allows (some .full) t g)
    (a b : C) (hne : a ≠ b) (he : g (t, a) = g (t, b))
    (hc : ∀ d, h (t, d) = g (t, a))
    (hh : ∀ z, z ≠ t → ∀ d, ∃ u, h (z, d) = g (z, u)) :
    Allows (some (.pair a b hne)) t h := by
  intro d U hU
  rw [hc] at hU
  obtain ⟨W, hw, V, hv, hvu⟩ := ha a U hU
  obtain ⟨S, hs, T, ht, htu⟩ := ha b U (he ▸ hU)
  obtain ⟨r, hr, hr'⟩ := Metric.mem_nhds_iff.mp (show V ∈ 𝓝 a from hv)
  obtain ⟨q, hq, hq'⟩ := Metric.mem_nhds_iff.mp (show T ∈ 𝓝 b from ht)
  have hm : {u : C | u.1 < min r q} ∈ 𝓝 (0 : C) :=
    (isOpen_lt continuous_fst continuous_const).mem_nhds (lt_min hr hq)
  refine ⟨W ∩ S, inter_mem hw hs, _, hm, ?_⟩
  rintro ⟨z, u⟩ hz hv'
  by_cases heq : z = t
  · subst z
    rw [hc]
    exact mem_of_mem_nhds hU
  rw [view_ne _ heq] at hv'
  change min (dist (direction t z) a) (dist (direction t z) b) < min r q at hv'
  obtain ⟨v, he'⟩ := hh z heq u
  rw [he']
  rcases min_lt_iff.mp hv' with hv' | hv'
  · refine hvu (z, v) hz.1 ?_
    rw [view_ne _ heq]
    exact hr' (Metric.mem_ball.mpr (hv'.trans_le (min_le_left _ _)))
  · refine htu (z, v) hz.2 ?_
    rw [view_ne _ heq]
    exact hq' (Metric.mem_ball.mpr (hv'.trans_le (min_le_right _ _)))

/-- A scalar function tolerates simultaneous replacement by double points. -/
public theorem shrink {p : Plan} (hg : Valid p g) (A : Set Z) :
    ∃ (q : Plan) (h : Coord → ℝ), Valid q h ∧
      (∀ z ∉ A, q z = p z ∧ ∀ d, h (z, d) = g (z, d)) ∧
      ∀ z ∈ A, q z ≠ some .full := by
  classical
  choose a b hne he using fun z ↦ equal_pair _ (hg z).on_fibre
  let B := {z | z ∈ A ∧ p z = some .full}
  let q (z : Z) := if z ∈ B then some (Mark.pair (a z) (b z) (hne z)) else p z
  let h (u : Coord) := if u.1 ∈ B then g (u.1, a u.1) else g u
  have hv (z : Z) (d : C) : ∃ u, h (z, d) = g (z, u) := by
    unfold h
    split
    · exact ⟨_, rfl⟩
    · exact ⟨_, rfl⟩
  refine ⟨q, h, fun z ↦ ?_, fun z hz ↦ ?_, fun z hz ↦ ?_⟩
  · unfold q
    by_cases hb : z ∈ B
    · rw [ite_eq_left hb]
      exact allows_pair (hb.2 ▸ hg z) (a z) (b z) (hne z) (he z)
        (fun d ↦ ite_eq_left hb) (fun x _ ↦ hv x)
    rw [ite_eq_right hb]
    exact (hg z).restrict (fun d ↦ ite_eq_right hb) (fun x _ ↦ hv x)
  · have hb : z ∉ B := fun h ↦ hz h.1
    exact ⟨ite_eq_right hb, fun d ↦ ite_eq_right hb⟩
  · unfold q
    split
    · simp
    · rename_i hn
      exact fun he ↦ hn ⟨hz, he⟩

end TopologyByExample.OpenProblems.Resolved.SplitSquare
