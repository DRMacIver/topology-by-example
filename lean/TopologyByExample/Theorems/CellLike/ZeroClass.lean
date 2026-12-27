/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.BasisTransport

/-!
# The degree-zero unit

On a simplicial set with one vertex the degree-zero cohomology has
only the two scalar classes. The same conclusion suffices to start
the acyclic converse for a space with several vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {X : SSet.{0}} {I : Type*}

/-- The unit is a basis in degree zero. -/
structure ScalarZero (X : SSet.{0}) : Prop where
  nonzero : (1 : H X) ≠ 0
  scalar : ∀ ⦃x : H X⦄, Pure 0 x.val → x = 0 ∨ x = 1

theorem H.one_ne_zero (x : X _⦋0⦌) : (1 : H X) ≠ 0 := by
  intro he
  have hz := (Normal.one X).degree_zero_exact (d_unitCo _) he
  have e := congrFun hz (.mk x)
  simp [unitCo_mk] at e

theorem scalarZero_of_one_vertex (x : X _⦋0⦌) (h : ∀ y : X _⦋0⦌, y = x) :
    ScalarZero X := by
  refine ⟨H.one_ne_zero x, ?_⟩
  intro u hu
  have eq {v : Co X} (hv : Pure 0 v) (he : u.val (.mk x) = v (.mk x)) :
      u = cl v := by
    have e : u.val = v := by
      funext z
      obtain ⟨n, y, rfl⟩ := z.mk_surjective
      cases n with
      | zero => rw [h y, he]
      | succ n => exact (hu _ (Nat.succ_ne_zero _)).trans (hv _ (Nat.succ_ne_zero _)).symm
    rw [← e, H.cl_val_eq]
  rcases F_cases (u.val (.mk x)) with e | e
  · left
    simpa only [map_zero] using eq (Normal.zero 0).pure e
  · right
    exact eq (Normal.one X).pure e

namespace Family

variable {U : Family X I}

theorem basis_zero (h : ScalarZero X) (i : I)
    (hd : ∀ j, U.deg j = 0 ↔ j = i) (hv : U.val i = 1) :
    U.Spans 0 ∧ U.Independent 0 := by
  constructor
  · intro x hx
    rcases h.scalar hx with rfl | rfl
    · exact ⟨∅, by simp [At], U.total_empty⟩
    · exact ⟨{i}, by simpa [At] using (hd i).mpr rfl,
        (U.total_singleton i).trans hv⟩
  · intro s hs he
    rcases s.eq_empty_or_nonempty with h₀ | ⟨j, hj⟩
    · exact h₀
    have ht : s = {i} := by
      ext k
      rw [mem_singleton]
      exact ⟨fun hk ↦ (hd k).mp (hs k hk), fun e ↦ e ▸ ((hd j).mp (hs j hj) ▸ hj)⟩
    rw [ht, total_singleton, hv] at he
    exact False.elim (h.nonzero he)

theorem unit_basis_zero (h : ScalarZero X) :
    (unit X).Spans 0 ∧ (unit X).Independent 0 :=
  basis_zero h () (fun _ ↦ iff_of_true rfl rfl) rfl

theorem powers_basis_zero (h : ScalarZero X) (hu : ∀ i, 0 < U.deg i) :
    ((unit X).times U.powers).Spans 0 ∧ ((unit X).times U.powers).Independent 0 := by
  apply basis_zero h ((), 0)
  · rintro ⟨⟨⟩, s⟩
    change 0 + U.powers.deg s = 0 ↔ _
    rw [zero_add]
    exact ⟨fun he ↦ by rw [U.powers_positive hu he], fun he ↦ by
      rw [(Prod.mk.inj he).2, powers_deg_zero]⟩
  · change 1 * U.powers.val 0 = 1
    rw [one_mul, powers_val_zero]

end Family

end TopologyByExample.CellLike
