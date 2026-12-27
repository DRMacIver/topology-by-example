/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Adapted

/-!
# The converse comparison in an acyclic total space

Suppose every product of weight equal to its positive degree is a
target of a pair. Knowing a basis for the base below a degree then
suffices to prove spanning and independence in that degree. Use the
coefficient of the fibre unit to detect classes in the base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {B E X : SSet.{0}} {f : E ⟶ B} {C : Charts f X}
  {I J : Type*} {n : ℕ} {V : Family X I} {L : Lifts C V} {U : Family B J}

theorem Lifts.first_class (hV : V.Basis) (hF : V.LocallyFinite)
    {i : V.Index 0} (hi : L.b i.val = unitCo E) {x : H B} (hx : Pure n x.val)
    {s : Finset (J × I)} (hs : Lifts.At U V n 0 s)
    (he : EqF f n (n - 1) (pull f x.val) (∑ z ∈ s, L.product U z)) :
    U.total (column s i.val) = x := by
  classical
  let _ := hF 0
  let _ := Fintype.ofFinite (V.Index 0)
  let G := L.fibre hV 0
  let t : V.Index 0 → Co B := fun j ↦ if j = i then x.val else 0
  have ht (j : V.Index 0) : Normal n (t j) := by
    unfold t
    split
    · exact Normal.from_class hx
    · exact Normal.zero _
  have hd (j : V.Index 0) : d (t j) = 0 := by
    unfold t
    split
    · exact x.d_val
    · exact map_zero _
  have h : G.combine t = pull f x.val := by
    rw [FibreBasis.combine, sum_eq_single i]
    · change cup (pull f (t i)) (L.b i.val) = _
      simp [t, hi]
    · intro j _ hj
      simp [t, hj]
    · intro h
      exact False.elim (h (mem_univ _))
  rw [← h, L.sum_product U hV hs] at he
  have e := (G.second_eq (fun j ↦ Normal.from_class
    (U.total_pure (Lifts.at_column U hs j.val))) ht (fun _ ↦ H.d_val _) hd).mp he.symm i
  simpa only [t, ite_true, H.cl_val_eq] using e

namespace Adapted

variable {R : Resolution f (J × I)} (h : Adapted L U R)

include h

theorem top_span (hV : V.Basis) (hF : V.LocallyFinite)
    {i : V.Index 0} (hi : L.b i.val = unitCo E)
    (hr : R.Ready n (n + 1)) (hc : PositiveAcyclic E) : U.Spans (n + 1) := by
  intro x hx
  obtain ⟨s, hs, he⟩ := R.last_span hr hc (hx.pull f) (weight_pull f hx x.normal)
    (by rw [d_pull, H.d_val, map_zero])
  have hs' : Lifts.At U V (n + 1) 0 s := h.level_iff.mp hs
  exact ⟨_, Lifts.at_column U hs' i.val,
    Lifts.first_class hV hF hi hx hs' (he.trans (h.triangular.top hs))⟩

theorem top_independent {i : V.Index 0} (hi : L.b i.val = unitCo E)
    (hr : R.Independent n n) : U.Independent n := by
  intro s hs he
  let e : J ↪ J × I := ⟨fun j ↦ (j, i.val), fun _ _ h ↦ (Prod.mk.inj h).1⟩
  have hl : R.Level n n (s.map e) := by
    apply (h.level_iff (p := n) (q := 0)).mpr
    intro z hz
    obtain ⟨j, hj, rfl⟩ := mem_map.mp hz
    exact ⟨hs _ hj, i.property⟩
  have hz : (∑ z ∈ s.map e, L.product U z) = 0 := by
    rw [sum_map]
    change ∑ j ∈ s, cup (pull f (U.val j).val) (L.b i.val) = 0
    simp only [hi, cup_unitCo, ← map_sum]
    rw [← Submodule.coe_sum]
    change pull f (U.total s).val = 0
    rw [he, Submodule.coe_zero, map_zero]
  have ht := h.triangular.old_independent hr Resolution.no_last_source hl (EqF.of_eq hz)
  simpa using ht

/-- Acyclic converse to the filtered product comparison. -/
theorem base_basis (hV : V.Basis) (hF : V.LocallyFinite)
    {i : V.Index 0} (hi : L.b i.val = unitCo E)
    (hc : PositiveAcyclic E) (ht : ∀ n, R.AllTargets (n + 1))
    (h₀ : U.Spans 0 ∧ U.Independent 0) : U.Basis := by
  have step (n : ℕ) : U.Spans n ∧ U.Independent n := by
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      cases n with
      | zero => exact h₀
      | succ n =>
        have hr : R.Ready n (n + 1) := h.ready hV hF (by omega) ih
        refine ⟨h.top_span hV hF hi hr hc, h.top_independent hi ?_⟩
        cases n with
        | zero => exact R.last_one (ht _)
        | succ n =>
          exact R.last_independent (h.ready hV hF (by omega) fun m hm ↦ ih m (by omega))
            hc (ht _)
  exact ⟨fun n ↦ (step n).1, fun n ↦ (step n).2⟩

end Adapted

end TopologyByExample.CellLike
