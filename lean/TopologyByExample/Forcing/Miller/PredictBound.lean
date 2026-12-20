/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.PredictCode
public import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# A common precision for the slots of a finite family

A finite family at s has a representative slot for each of its members.
A single natural number bounds any given function on these representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerPredict

variable {E a b Y s : ZFSet.{u}}

/-- For every member of Y, one of its slots at s has b-value below k. -/
def Bound (E a b s Y k : ZFSet.{u}) : Prop :=
  ∀ y ∈ Y, ∃ n ∈ ZFSet.omega, Slot E n s ∧ ZFSet.pair n y ∈ a ∧
    ∃ l ∈ k, ZFSet.pair n l ∈ b

theorem definable_bound (he : E ∈ M) (ha : a ∈ M) (hb : b ∈ M) :
    Definable3 M (Bound E a b) :=
  DefinablePred.ball trans 1 (DefinablePred.bex_const trans omega_mem
    (((definable_slot he).reindex (fun | 0 => 0 | _ => 2)).and
      ((Delta0Pred.pair_mem_const trans nonempty ha 0 1).toDefinable.and
        (DefinablePred.bex trans 4
          (Delta0Pred.pair_mem_const trans nonempty hb 1 0).toDefinable))))

omit [TransitiveModel M] in
theorem exists_bound (hb : ZFSet.IsFunc ZFSet.omega ZFSet.omega b)
    (hY : IsFiniteIn M Y) (hrep : ∀ y ∈ Y, ∃ n ∈ ZFSet.omega, Slot E n s ∧ ZFSet.pair n y ∈ a) :
    ∃ k ∈ ZFSet.omega, Bound E a b s Y k := by
  have aux (Z : Set ZFSet.{u}) (hz : Z.Finite) :
      Z ⊆ {x | x ∈ Y} → ∃ k ∈ ZFSet.omega, ∀ y ∈ Z, ∃ n ∈ ZFSet.omega,
        Slot E n s ∧ ZFSet.pair n y ∈ a ∧ ∃ l ∈ k, ZFSet.pair n l ∈ b := by
    induction Z, hz using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨_, ZFSet.omega_zero, fun _ h ↦ h.elim⟩
    | @insert y Z _ _ ih =>
      intro hsub
      obtain ⟨k, hk, hprev⟩ := ih (fun _ hx ↦ hsub (Set.mem_insert_of_mem _ hx))
      obtain ⟨n, hn, hs, hny⟩ := hrep y (hsub (Set.mem_insert _ _))
      obtain ⟨l, hl, -⟩ := hb.2 _ hn
      have hlw := (ZFSet.pair_mem_prod.mp (hb.1 hl)).2
      refine ⟨_, union_mem_of_isOrdinal isOrdinal_omega hk (ZFSet.omega_succ hlw), fun x hx ↦ ?_⟩
      rcases Set.mem_insert_iff.mp hx with rfl | hx
      · exact ⟨n, hn, hs, hny, l, ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)), hl⟩
      obtain ⟨i, hi, hs', hi', j, hj, hij⟩ := hprev x hx
      exact ⟨i, hi, hs', hi', j, ZFSet.mem_union.mpr (.inl hj), hij⟩
  exact aux _ (CohenSymmetry.finite_out hY) (Set.Subset.refl _)

variable {B m : ZFSet.{u}}

/-- A successful test at the split s and child i uses a precision k above
the b-values on representatives, with i above k and the threshold at k. -/
def Test (E a b B m s i : ZFSet.{u}) : Prop :=
  ∃ Y ∈ ran B, ZFSet.pair s Y ∈ B ∧ ∃ p ∈ ran m, ZFSet.pair s p ∈ m ∧
    ∃ k ∈ ZFSet.omega, k ∈ i ∧ Bound E a b s Y k ∧ ∃ l ∈ i, ZFSet.pair k l ∈ p

theorem definable_test (he : E ∈ M) (ha : a ∈ M) (hb : b ∈ M) (hB : B ∈ M) (hm : m ∈ M) :
    Definable2 M (Test E a b B m) :=
  DefinablePred.bex_const trans (ran_mem hB)
    ((Delta0Pred.pair_mem_const trans nonempty hB 1 0).toDefinable.and
      (DefinablePred.bex_const trans (ran_mem hm)
        ((Delta0Pred.pair_mem_const trans nonempty hm 2 0).toDefinable.and
          (DefinablePred.bex_const trans omega_mem ((DefinablePred.mem nonempty 0 4).and
            (((definable_bound he ha hb).reindex (fun | 0 => 3 | 1 => 2 | _ => 0)).and
              (DefinablePred.bex trans 4
                (Delta0Pred.pair_mem trans nonempty 1 0 2).toDefinable)))))))

/-- A finite row and its representatives give a threshold for success. -/
theorem test_above {X : ZFSet.{u}} (hB : ZFSet.IsFunc (finSeqs ZFSet.omega) X B)
    (hm : ZFSet.IsFunc (finSeqs ZFSet.omega) (omegaFunsIn M) m)
    (hb : ZFSet.IsFunc ZFSet.omega ZFSet.omega b)
    (hs : s ∈ finSeqs ZFSet.omega) (hfin : IsFiniteIn M (apply B s))
    (hrep : ∀ y ∈ apply B s, ∃ n ∈ ZFSet.omega, Slot E n s ∧ ZFSet.pair n y ∈ a) :
    ∃ N ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, N ∈ i → Test E a b B m s i := by
  obtain ⟨k, hk, hbound⟩ := exists_bound hb hfin hrep
  have hp := (mem_omegaFunsIn.mp (apply_mem_codomain hm hs)).2
  obtain ⟨l, hl, -⟩ := hp.2 _ hk
  have hlw := (ZFSet.pair_mem_prod.mp (hp.1 hl)).2
  have hy := pair_apply_mem (isFunction_of_isFunc hB) ((dom_eq_of_isFunc hB).symm ▸ hs)
  have hsp := pair_apply_mem (isFunction_of_isFunc hm) ((dom_eq_of_isFunc hm).symm ▸ hs)
  refine ⟨_, union_mem_of_isOrdinal isOrdinal_omega hk hlw, fun i hi hni ↦
    ⟨_, mem_ran.mpr ⟨_, hy⟩, hy, _, mem_ran.mpr ⟨_, hsp⟩, hsp, k, hk, ?_,
      hbound, l, ?_, hl⟩⟩
  · exact (isOrdinal_omega.mem hk).mem_of_subset_of_mem (isOrdinal_omega.mem hi)
      (fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)) hni
  exact (isOrdinal_omega.mem hlw).mem_of_subset_of_mem (isOrdinal_omega.mem hi)
    (fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)) hni

end MillerPredict

end TopologyByExample.Forcing
