/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRayTopologies
public import Mathlib.Order.PiLex
public import Mathlib.Order.Interval.Finset.Nat

/-!
# A left ordering for powers of closed rays

The lexicographic strict upper rays are open. Since the first differing
coordinate has only finitely many predecessors, a product neighbourhood
forces the lexicographic comparison.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace Function Filter

universe u v

/-- Countable product of the upper set topology of the alphabet. -/
abbrev Power (A : Type u) := ℕ → WithUpperSet A

/-- An α-left ordering has closed initial segments ending at each point. -/
def HasLeftOrder (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ _ : LinearOrder X, ∀ x : X, IsClosed {y : X | y ≤ x}

variable {A : Type u} [LinearOrder A]

theorem lex_lt {s t : Power A} (h : toLex s < toLex t) :
    ∃ n : ℕ, ∀ u : Power A, (∀ i ≤ n, t i ≤ u i) → toLex s < toLex u := by
  classical
  obtain ⟨n, he, hn⟩ := h
  refine ⟨n, fun u hu ↦ ?_⟩
  have aux : ∃ i, s i < u i := ⟨n, hn.trans_le (hu n le_rfl)⟩
  have hl : Nat.find aux ≤ n := Nat.find_min' aux (hn.trans_le (hu n le_rfl))
  refine ⟨Nat.find aux, fun j hj ↦ ?_, Nat.find_spec aux⟩
  exact le_antisymm ((he j (hj.trans_le hl)).trans_le (hu j (hj.le.trans hl)))
    (not_lt.mp (Nat.find_min aux hj))

theorem open_lex (s : Power A) : IsOpen {t : Power A | toLex s < toLex t} := by
  refine isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_
  obtain ⟨n, hn⟩ := lex_lt ht
  let U (i : ℕ) := (fun u : Power A ↦ u i) ⁻¹' Ici (t i)
  have ho (i) : IsOpen (U i) :=
    (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici _)).preimage
      (continuous_apply i)
  refine mem_of_superset (((finite_Iic n).isOpen_biInter fun i _ ↦ ho i).mem_nhds
    (mem_iInter₂.mpr fun _ _ ↦ le_rfl)) fun u hu ↦ hn u ?_
  exact fun i hi ↦ mem_iInter₂.mp hu i hi

theorem of_injection {X : Type v} [TopologicalSpace X] {f : X → Power A}
    (hf : Continuous f) (hi : Injective f) : HasLeftOrder X := by
  let ord := LinearOrder.lift' (fun x ↦ toLex (f x)) (toLex.injective.comp hi)
  refine ⟨ord, fun x ↦ ?_⟩
  have he : {y | y ≤ x}ᶜ = f ⁻¹' {t | toLex (f x) < toLex t} :=
    Set.ext fun y ↦ (not_le : ¬ toLex (f y) ≤ toLex (f x) ↔ _)
  rw [← isOpen_compl_iff, he]
  exact (open_lex (f x)).preimage hf

theorem left_order (A : Type u) [LinearOrder A] : HasLeftOrder (Power A) :=
  of_injection continuous_id injective_id

end TopologyByExample.RayPowers
