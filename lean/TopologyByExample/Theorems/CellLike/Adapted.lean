/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Products

/-!
# Paired resolutions adapted to the product basis

A triangular change from product representatives retains the calculation
in each bidegree. This yields the cohomology basis of the total space,
indexed by the unpaired entries.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {B E X : SSet.{0}} {f : E ⟶ B} {C : Charts f X}
  {I J : Type*} {p q n : ℕ} {V : Family X I}

/-- A resolution arising by a triangular change of product representatives. -/
structure Adapted (L : Lifts C V) (U : Family B J) (R : Resolution f (J × I)) : Prop where
  deg : ∀ z, R.deg z = U.deg z.1 + V.deg z.2
  wt : ∀ z, R.wt z = U.deg z.1
  triangular : R.Triangular (L.product U)

namespace Adapted

variable {L : Lifts C V} {U : Family B J} {R : Resolution f (J × I)}
  (h : Adapted L U R)

include h

theorem level_iff {s : Finset (J × I)} :
    R.Level (p + q) p s ↔ Lifts.At U V p q s := by
  unfold Resolution.Level Lifts.At
  simp only [h.deg, h.wt]
  exact forall_congr' fun _ ↦ forall_congr' fun _ ↦ by omega

theorem complete (hV : V.Basis) (hF : V.LocallyFinite) (hU : U.Spans p)
    (hp : p ≤ n) : R.Complete n p := by
  obtain ⟨q, rfl⟩ := Nat.exists_eq_add_of_le hp
  apply h.triangular.complete
  intro a ha hw hd
  obtain ⟨s, hs, he⟩ := L.product_complete U hV hF hU ha hw hd
  exact ⟨s, h.level_iff.mpr hs, he⟩

theorem independent (hV : V.Basis) (hF : V.LocallyFinite) (hU : U.Independent p)
    (hp : p ≤ n) : R.Independent n p := by
  obtain ⟨q, rfl⟩ := Nat.exists_eq_add_of_le hp
  apply h.triangular.independent
  exact fun _ hs ↦ L.product_independent U hV hF hU (h.level_iff.mp hs)

theorem ready {N : ℕ} (hV : V.Basis) (hF : V.LocallyFinite) (hn : N ≤ n + 2)
    (hU : ∀ m < N, U.Spans m ∧ U.Independent m) : R.Ready n N where
  complete p hp hN := h.complete hV hF (hU p (by omega)).1 hp
  independent p hp := h.independent hV hF (hU p hp).2 (by omega)

/-- Forward comparison for a paired family. -/
theorem permanent_basis (hV : V.Basis) (hF : V.LocallyFinite) (hU : U.Basis) :
    R.permanent.Basis :=
  R.permanent_basis (fun _ ↦ h.ready hV hF le_rfl fun m _ ↦
    ⟨hU.spans m, hU.independent m⟩) (h.independent hV hF (hU.independent _) le_rfl)

end Adapted

namespace Resolution

variable {R : Resolution f J}

theorem no_last_source (i : J) (hd : R.deg i = n) (hw : R.wt i = n) : ¬R.source i := by
  intro h
  have he := (R.jump h).trans (R.le _)
  rw [hw, R.degree h, hd] at he
  omega

theorem Triangular.top {u : J → Co E} (h : R.Triangular u)
    {s : Finset J} (hs : R.Level n n s) :
    EqF f n (n - 1) (R.combine s) (∑ i ∈ s, u i) := by
  obtain ⟨t, ht, ht', he⟩ := h.correction hs
  have e : t = ∅ := eq_empty_iff_forall_notMem.mpr fun i hi ↦
    no_last_source i (ht i hi).1 (ht i hi).2 (ht' i hi)
  rwa [e, sum_empty, add_zero] at he

end Resolution

end TopologyByExample.CellLike
