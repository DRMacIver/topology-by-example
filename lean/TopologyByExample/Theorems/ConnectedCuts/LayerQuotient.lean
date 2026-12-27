/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.LayerIntersection
public import Mathlib.Topology.Irreducible
public import Mathlib.Topology.Separation.Hausdorff

/-!
# A hyperconnected T₁ quotient of the two copies

Each identification is a two-point class with one representative on
each side. The quotient is infinite and T₁, but whenever all unbounded
product cylinders are met, every two nonempty opens intersect.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Layers

namespace Matching

variable (e : Matching) (S : Set ℕ)

/-- The two endpoints of the edge with index `n`. -/
def pair (n : ℕ) : Set Source := {Sum.inl (e.edge n).1, Sum.inr (e.edge n).2}

theorem left_mem (x : X) (n : ℕ) : Sum.inl x ∈ e.pair n ↔ x = (e.edge n).1 := by
  simp [pair]

theorem right_mem (x : X) (n : ℕ) : Sum.inr x ∈ e.pair n ↔ x = (e.edge n).2 := by
  simp [pair]

theorem pair_unique {x : Source} {i j : ℕ} (hi : x ∈ e.pair i) (hj : x ∈ e.pair j) :
    i = j := by
  cases x with
  | inl x => exact e.left_inj (((e.left_mem _ _).mp hi).symm.trans ((e.left_mem _ _).mp hj))
  | inr x => exact e.right_inj (((e.right_mem _ _).mp hi).symm.trans ((e.right_mem _ _).mp hj))

/-- Identifications for a submatching. -/
def Related (x y : Source) : Prop := x = y ∨ ∃ i ∈ S, x ∈ e.pair i ∧ y ∈ e.pair i

/-- The equivalence relation with these pairs and all remaining singletons. -/
def relation : Setoid Source where
  r := e.Related S
  iseqv := by
    refine ⟨fun x ↦ .inl rfl, ?_, ?_⟩
    · rintro x y (h | ⟨i, hi, hx, hy⟩)
      · exact .inl h.symm
      · exact .inr ⟨i, hi, hy, hx⟩
    · rintro x y z (rfl | ⟨i, hi, hx, hy⟩) h
      · exact h
      rcases h with rfl | ⟨j, _, hy', hz⟩
      · exact .inr ⟨i, hi, hx, hy⟩
      obtain rfl := e.pair_unique hy hy'
      exact .inr ⟨i, hi, hx, hz⟩

/-- The quotient for the chosen submatching. -/
abbrev Space := Quotient (e.relation S)

/-- Identify all matched pairs in the submatching. -/
def project : Source → e.Space S := Quotient.mk (e.relation S)

theorem quotient_map : IsQuotientMap (e.project S) := isQuotientMap_quotient_mk'

theorem project_eq {x y : Source} : e.project S x = e.project S y ↔ e.Related S x y :=
  ⟨Quotient.exact, @Quotient.sound _ (e.relation S) x y⟩

theorem project_left_inj : Injective (e.project S ∘ Sum.inl) := by
  intro x y h
  rcases (e.project_eq S).mp h with h | ⟨i, _, hx, hy⟩
  · exact Sum.inl.inj h
  exact ((e.left_mem _ _).mp hx).trans ((e.left_mem _ _).mp hy).symm

theorem infinite : Infinite (e.Space S) := Infinite.of_injective _ (e.project_left_inj S)

theorem t1 : T1Space (e.Space S) := by
  refine ⟨fun y ↦ (e.quotient_map S).isClosed_preimage.mp (Finite.isClosed ?_)⟩
  obtain ⟨x, rfl⟩ := (e.quotient_map S).surjective y
  by_cases h : ∃ i ∈ S, x ∈ e.pair i
  · obtain ⟨i, _, hx⟩ := h
    have hf : (e.pair i).Finite := (finite_singleton _).insert _
    apply hf.subset
    intro z hz
    rcases (e.project_eq S).mp hz with rfl | ⟨j, _, hj, hx'⟩
    · exact hx
    obtain rfl := e.pair_unique hx hx'
    exact hj
  apply (finite_singleton x).subset
  intro z hz
  exact ((e.project_eq S).mp hz).elim id (fun ⟨i, hi, _, hx⟩ ↦ (h ⟨i, hi, hx⟩).elim)

theorem preimage_saturated (U : Set (e.Space S)) : e.Saturated S (e.project S ⁻¹' U) := by
  intro i hi
  simp only [mem_preimage]
  rw [(e.project_eq S).mpr (.inr
    ⟨i, hi, (e.left_mem _ _).mpr rfl, (e.right_mem _ _).mpr rfl⟩)]

theorem Frequent.irreducible {e : Matching} {S : Set ℕ} (hf : e.Frequent S) :
    IrreducibleSpace (e.Space S) := by
  have hq := e.quotient_map S
  have : PreirreducibleSpace (e.Space S) := by
    apply PreirreducibleSpace.of_forall_nonempty_inter
    intro U V hu hv hn hm
    obtain ⟨x, hx, hy⟩ :=
      hf.inter (hu.preimage hq.continuous) (hv.preimage hq.continuous)
        (hn.preimage hq.surjective) (hm.preimage hq.surjective)
        (e.preimage_saturated S U) (e.preimage_saturated S V)
    exact ⟨_, hx, hy⟩
  exact ⟨⟨e.project S (Sum.inl 0)⟩⟩

end Matching

end Layers

end TopologyByExample.ConnectedCuts
