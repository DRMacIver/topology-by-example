/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import Mathlib.SetTheory.Cardinal.Pigeonhole
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.Powerset

/-!
# Stabilising finite sets of earlier indices

In a regular uncountable well-order, assign each member of a large set B
a finite set of earlier members of B. Press down its maximum in the
induced well-order on B. The resulting bounded sets have fewer possible
values than the cardinality of the index set.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order

namespace TopologyByExample.OpenProblems.Resolved.WeakPrecaliber

variable {I : Type}

theorem smallFinsets {J : Type} (h : ℵ₀ < #I) (hj : #J < #I) : #(Finset J) < #I := by
  cases finite_or_infinite J with
  | inl hJ =>
    let := Fintype.ofFinite J
    exact (lt_aleph0_of_finite _).trans h
  | inr hJ => rwa [mk_finset_of_infinite]

variable [LinearOrder I] [WellFoundedLT I] [IsRegularCardinalOrder I]

theorem thin {J : Type} (h : ℵ₀ < #I) (hj : #J < #I) {A : Set I} (ha : #A = #I)
    (P : I → J → Prop) (hp : ∀ i ∈ A, ∃ j, P i j) :
    ∃ B ⊆ A, #B = #I ∧ ∃ j, ∀ i ∈ B, P i j := by
  choose f hf using fun i : A => hp i i.property
  obtain ⟨j, B, hB, hb, hj⟩ := infinite_pigeonhole_set f _ ha.ge h.le
    (by rw [ord_cardinalMk, Ordinal.cof_type, cof_eq_cardinalMk]; exact hj)
  refine ⟨B, hB, (mk_subtype_le _).antisymm hb, j, fun i hi => ?_⟩
  rw [← hj hi]
  exact hf ⟨i, hB hi⟩

theorem pressFinite (h : ℵ₀ < #I) {B : Set I} (hb : #B = #I) (R : I → Finset I)
    (hr : ∀ k ∈ B, ∀ j ∈ R k, j ∈ B ∧ j < k) :
    ∃ S ⊆ B, #S = #I ∧ ∃ F, ∀ k ∈ S, R k = F := by
  classical
  have hc : IsCofinal B := by
    intro i
    by_contra! hn
    have sub : B ⊆ Iic i := fun k hk => (hn k hk).le
    exact (mk_Iic_lt i ord_cardinalMk h.le).not_ge (hb.ge.trans (mk_le_mk_of_subset sub))
  have : IsRegularCardinalOrder B :=
    ⟨by rw [← Ordinal.cof_type, type_eq_of_isCofinal hc, Ordinal.cof_type,
      ord_cof_eq_type_lt]⟩
  have hu : ℵ₀ < #B := by rwa [hb]
  have : Infinite B := aleph0_le_mk_iff.mp hu.le
  have : NoMaxOrder B := by
    constructor
    intro i
    by_contra! hn
    exact (mk_Iic_lt i ord_cardinalMk hu.le).not_ge
      (mk_univ.ge.trans (mk_le_mk_of_subset (fun k _ => hn k)))
  obtain ⟨a⟩ := Infinite.nonempty B
  have hf (k : B) : ∃ y : B, a < k → y < k ∧ ∀ j ∈ R k, j ≤ y.val := by
    by_cases hne : (R k).Nonempty
    · have hm := hr k k.property _ (Finset.max'_mem (R k) hne)
      exact ⟨⟨_, hm.1⟩, fun _ => ⟨hm.2, fun j hj => Finset.le_max' _ j hj⟩⟩
    · exact ⟨a, fun ha => ⟨ha, fun j hj => False.elim (hne ⟨j, hj⟩)⟩⟩
  choose f hf using hf
  have ht : cof B ≠ ℵ₀ := by rw [cof_eq_cardinalMk]; exact hu.ne'
  obtain ⟨c, hs⟩ := exists_isStationary_preimage_singleton (f := f) ht
    ((isClub_Ioi a).isStationary ht) (fun k hk => (hf k hk).1)
  let T : Set B := Ioi a ∩ f ⁻¹' {c}
  have hT : #T = #B := (mk_subtype_le _).antisymm (by simpa using cof_le hs.isCofinal)
  have hval : #(Subtype.val '' T) = #I := by
    rw [mk_image_eq Subtype.val_injective, hT, hb]
  obtain ⟨S, hs, hS, F, hF⟩ := thin h (smallFinsets h (mk_Iic_lt c.val ord_cardinalMk h.le))
    hval (fun k Z => R k = Z.map (Function.Embedding.subtype _)) (by
      rintro _ ⟨k, hk, rfl⟩
      have he : f k = c := hk.2
      have hle : ∀ j ∈ R k, j ∈ Iic c.val := by rw [← he]; exact (hf k hk.1).2
      exact ⟨_, (Finset.subtype_map_of_mem hle).symm⟩)
  refine ⟨S, ?_, hS, _, hF⟩
  intro k hk
  obtain ⟨i, _, rfl⟩ := hs hk
  exact i.property

end TopologyByExample.OpenProblems.Resolved.WeakPrecaliber
