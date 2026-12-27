/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Cover
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Schedule

/-!
# Localization requirements on a finite product

For each natural number a predense family of tuples is given. At each fusion level we
reduce finitely many of these families to finite covers, respecting the prescribed width
at each coordinate. Future stages can still use the covers because they were chosen to
work for arbitrary perfect subtrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J D l γ j p q : ZFSet.{u}} {m k : ℕ}
  {c : ℕ → ℕ}

/-- The `j`th family has a cover of the required size below `p`. -/
def Listed (V : Set ZFSet.{u}) [TransitiveModel V] (l γ D j p : ZFSet.{u}) : Prop :=
  ∃ A ∈ V, A ⊆ apply D j ∧ HasInjectionIn V A (apply γ j) ∧ Covers V l p A

/-- The test for a finite cover is definable. -/
theorem definable_listed (hl : l ∈ ZFSet.omega) (hγ : γ ∈ V) (hd : D ∈ V) :
    Definable2 V (Listed V l γ D) := by
  unfold Listed
  zfdef [definable_covers hl, definable_hasInjectionIn, def_app, app_mem]

/-- Listings persist below stronger tuples. -/
theorem Listed.below (h : Listed V l γ D j p) (hle : Below l q p) : Listed V l γ D j q := by
  obtain ⟨A, ha, hs, hi, hc⟩ := h
  exact ⟨A, ha, hs, hi, hc.below hle⟩

/-- All families are listed below the same tuple. -/
def Localized (V : Set ZFSet.{u}) [TransitiveModel V] (l γ D p : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega.{u}, Listed V l γ D j p

private theorem cover_level (hJ : Forest V J) (hd : D ∈ V)
    (h : ∀ j ∈ ZFSet.omega.{u}, Predense J (zfNat m) (apply D j)) (hc : Width V c γ)
    (hp : ZFSet.IsFunc (zfNat m) J p) {I : Set ℕ} (hi : I.Finite)
    (hsize : ∀ j ∈ I, (2 ^ k) ^ m ≤ c j) :
    ∃ q, ZFSet.IsFunc (zfNat m) J q ∧ Keep V (zfNat m) (zfNat k) q p ∧
      ∀ j ∈ I, Listed V (zfNat m) γ D (zfNat j) q := by
  induction I, hi using Set.Finite.induction_on with
  | empty =>
    exact ⟨p, hp, fun _ hi ↦ .refl (hJ.tree (apply_mem_codomain hp hi)), fun _ h ↦ h.elim⟩
  | @insert j I _ _ ih =>
    obtain ⟨q, hq, hqp, hq'⟩ := ih fun i hi ↦ hsize i (Set.mem_insert_of_mem _ hi)
    have hj := zfNat_mem_omega.{u} j
    obtain ⟨r, hr, hrq, A, ha, hs, hb, hcov⟩ :=
      (h _ hj).cover hJ (apply_mem hd (trans omega_mem hj)) hq k
    refine ⟨r, hr, hrq.trans hqp, fun i hi ↦ ?_⟩
    rcases hi with rfl | hi
    · refine ⟨A, ha, hs, ?_, hcov⟩
      rw [apply_eq_of_mem (isFunction_of_isFunc hc.func) (hc.val _),
        hasInjectionIn_iff_size ha (trans omega_mem (zfNat_mem_omega _))
          (size_ne_top_of_le (size_zfNat _).le), size_zfNat]
      exact hb.trans (Nat.cast_le.mpr (hsize _ (Set.mem_insert _ _)))
    exact (hq' i hi).below hrq.below

/-- All the requested listings can be imposed as a single fusion requirement. -/
theorem localization_demand (hJ : Forest V J) (hl : l ∈ ZFSet.omega)
    (hγ : γ ∈ V) (hg : Growing γ) (hd : D ∈ V)
    (h : ∀ j ∈ ZFSet.omega.{u}, Predense J l (apply D j)) :
    ∃ R, Demand V J l R ∧ ∀ p, (∀ n ∈ ZFSet.omega.{u}, R n p) → Localized V l γ D p := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hl
  obtain ⟨c, hc, hg, h1⟩ := hg.width hγ
  obtain ⟨r, ρ, hr, hgr, hb⟩ := hc.exists_log hg h1
  let R (n p : ZFSet.{u}) := ∀ j ∈ ZFSet.omega.{u}, Scheduled V (zfNat m) ρ n j →
    Listed V (zfNat m) γ D j p
  have hdef : Definable2 V R := by
    unfold R
    have hs := definable_scheduled (trans (omega_mem (M := V)) hl) hr.mem
    zfdef [hs, definable_listed hl hγ hd]
  refine ⟨R, ⟨hdef, fun _ _ _ _ _ e h j hj hs ↦ (h j hj hs).below e, ?_⟩, ?_⟩
  · intro n hn p hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨q, hq, hqp, hq'⟩ := cover_level hJ hd h hc hp (scheduled_finite hr hgr m k)
      fun _ h ↦ scheduled_bound hr hb h
    refine ⟨q, hq, hqp, fun j hj hs ↦ ?_⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact hq' j hs
  · intro p h j hj
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨k, hk⟩ := exists_scheduled hr m j
    exact h _ (zfNat_mem_omega k) _ hj hk

end TopologyByExample.Forcing.CaptureVertices
