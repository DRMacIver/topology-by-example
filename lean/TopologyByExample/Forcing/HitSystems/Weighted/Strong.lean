/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Late

/-!
# Variable tolerances at successive stems

At a stem of length `m` we allow the fraction `(m + 1) / (m + 2)` of the final tolerance.
This leaves a positive margin when passing to immediate extensions. The varying bound is
expressed by an injection, so it is definable in the transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit TreePoset FarRelationRows PartitionForcing

/-- The mass outside `E` fits the tolerance at length `m`. -/
@[expose] def Scaled (V : Set ZFSet.{u}) (k : ℕ) (m F E : ZFSet.{u}) : Prop :=
  HasInjectionIn V (ZFSet.prod
    (ZFSet.prod (zfNat (k + 1)) (insert (insert m m) (insert m m))) (portion F (· ∉ E)))
      (ZFSet.prod (insert m m) F)

/-- A hit at the tolerance for the length of the stem. -/
@[expose] def Strong (V : Set ZFSet.{u}) [TransitiveModel V] (k : ℕ)
    (T m x n F : ZFSet.{u}) : Prop :=
  ∃ E ∈ finSets V, Scaled V k m F E ∧ Near T x n E

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T F E x n m : ZFSet.{u}} {k : ℕ}

theorem definable_scaled (k : ℕ) : Definable3 V (Scaled V k) := by
  have hk : zfNat.{u} (k + 1) ∈ V := trans omega_mem (zfNat_mem_omega _)
  exact definable_hasInjectionIn.app
    (.prod (.prod (.const hk) (.succ (.succ (.var 0))))
      (.sep (.var 1) (.not (.mem' (defTerm_fst (.var 0)) (.var 3)))))
    (.prod (.succ (.var 0)) (.var 1))

theorem scaled_iff (hF : F ∈ masses V) (hE : E ∈ finSets V) (i : ℕ) :
    Scaled V k (zfNat i) F E ↔ (k + 1) * (i + 2) * count (portion F (· ∉ E)) ≤
      (i + 1) * count F := by
  have hFM := trans masses_mem hF
  have hEM := trans finSets_mem hE
  have hfin := (mem_masses.mp hF).2.1
  have hw (j : ℕ) : zfNat.{u} j ∈ V := trans omega_mem (zfNat_mem_omega _)
  have hP : Definable1 V fun z ↦ fst z ∉ E :=
    .not (.mem' (defTerm_fst (.var 0)) (.const hEM))
  have he : portion F (· ∉ E) ∈ V := sep_mem_of_definable hP hFM
  have h : size (ZFSet.prod (zfNat (i + 1)) F) ≠ ⊤ := by
    rw [size_prod, size_zfNat, size_eq_count hfin, ← Nat.cast_mul]
    exact ENat.natCast_ne_top _
  change HasInjectionIn V (ZFSet.prod (ZFSet.prod (zfNat (k + 1)) (zfNat (i + 2)))
    (portion F (· ∉ E))) (ZFSet.prod (zfNat (i + 1)) F) ↔ _
  rw [hasInjectionIn_iff_size (prod_mem (prod_mem (hw _) (hw _)) he) (prod_mem (hw _) hFM) h,
    size_prod, size_prod, size_prod, size_zfNat, size_zfNat, size_zfNat, size_eq_count hfin,
    size_eq_count (finite_portion hfin _)]
  exact_mod_cast Iff.rfl

theorem WNear.strong (h : WNear V (2 * (k + 1) - 1) T x n F)
    (hF : F ∈ masses V) (hm : m ∈ ZFSet.omega.{u}) : Strong V k T m x n F := by
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨E, hE, ⟨-, he⟩, hn⟩ := h
  refine ⟨E, hE, (scaled_iff hF hE i).mpr ?_, hn⟩
  rw [Nat.sub_add_cancel (by omega)] at he
  calc
    _ ≤ (i + 1) * (2 * (k + 1) * count (portion F (· ∉ E))) := by
      rw [← Nat.mul_assoc]
      exact Nat.mul_le_mul_right _ (by nlinarith)
    _ ≤ _ := Nat.mul_le_mul_left _ he

theorem Strong.wNear (h : Strong V k T m x n F) (hF : F ∈ masses V)
    (hm : m ∈ ZFSet.omega.{u}) : WNear V k T x n F := by
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨E, hE, he, hn⟩ := h
  refine ⟨E, hE, ⟨(mem_masses.mp hF).2.1, Nat.le_of_mul_le_mul_left ?_ (Nat.succ_pos i)⟩, hn⟩
  rw [← Nat.mul_assoc]
  exact (Nat.mul_le_mul_right _ (by nlinarith)).trans ((scaled_iff hF hE i).mp he)

end TopologyByExample.Forcing.SubOstaszewski.Weighted
