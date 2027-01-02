/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsDecisions
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsAbsoluteness

/-!
# External witnesses for decisions in a Baire test

A witness consists of cylinders that can be refined to meet any prescribed
dense open set while specifying a longer prefix of the output. Even if the
witness is external, when the output belongs to the model there is a branch
in the model realising that output and meeting all the dense open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel


variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I X f A D O r x n : ZFSet.{u}}

/-- The cylinder determines the same prefix of the output for every input. -/
def Reports (X f r x n : ZFSet.{u}) : Prop :=
  ∀ y ∈ X, Same n x y → Same n (apply f y) r

/-- An external family of refinements, each determining a longer prefix. -/
def Witness (X f D r x n : ZFSet.{u}) : Prop :=
  ∃ C : ZFSet.{u} → ZFSet.{u} → Prop, C x n ∧
    ∀ y m, C y m → y ∈ X ∧ m ∈ ZFSet.omega ∧
      ∀ j ∈ ZFSet.omega, ∃ z l, C z l ∧ m ∈ l ∧ Same m y z ∧
        Inside X (apply D j) z l ∧ Reports X f r z l

private def Next (X f D r j a b : ZFSet.{u}) : Prop :=
  ∀ y ∈ X, ∀ m ∈ ZFSet.omega, ∀ z ∈ X, ∀ l ∈ ZFSet.omega,
    a = ZFSet.pair y m → b = ZFSet.pair z l →
      m ∈ l ∧ Same m y z ∧ Inside X (apply D j) z l ∧ Reports X f r z l

private theorem Witness.path (h : Witness X f D r x n)
    (hX : X ∈ V) (hf : f ∈ V) (hD : D ∈ V) (hr : r ∈ V) :
    ∃ g ∈ V, ZFSet.IsFunc ZFSet.omega (ZFSet.prod X ZFSet.omega) g ∧
      apply g ∅ = ZFSet.pair x n ∧
      ∀ j ∈ ZFSet.omega, Next X f D r j (apply g j) (apply g (insert j j)) := by
  obtain ⟨C, hc, hs⟩ := h
  let W a := ∃ y m, a = ZFSet.pair y m ∧ C y m
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hd : Definable3 V (Next X f D r) := by unfold Next Inside Reports Same; zfdef
  refine internal_path (prod_mem hX hw) hd W ?_ ?_ ⟨x, n, rfl, hc⟩
  · rintro _ ⟨y, m, rfl, h⟩
    exact ZFSet.pair_mem_prod.mpr ⟨(hs y m h).1, (hs y m h).2.1⟩
  rintro _ ⟨y, m, rfl, h⟩ j hj
  obtain ⟨z, l, hz, ht⟩ := (hs y m h).2.2 j hj
  refine ⟨_, ⟨z, l, rfl, hz⟩, fun _ _ _ _ _ _ _ _ h₁ h₂ ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
  exact ht

private theorem diagonal {g : ZFSet.{u}} {y m : ℕ → ZFSet.{u}}
    (hI : I ∈ V) (hg : g ∈ V)
    (hy : ∀ k, y k ∈ funsIn V ZFSet.omega I)
    (hm : ∀ k, m k ∈ ZFSet.omega)
    (he : ∀ k, apply g (zfNat k) = ZFSet.pair (y k) (m k))
    (hinc : ∀ k, m k ∈ m (k + 1)) (hs : ∀ k, Same (m k) (y k) (y (k + 1))) :
    ∃ z ∈ funsIn V ZFSet.omega I, (∀ k, Same (m k) (y k) z) ∧
      ∀ k, zfNat k ∈ m (k + 1) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hx := funsIn_mem hw hI
  let R i t := ∀ a ∈ funsIn V ZFSet.omega I, ∀ b ∈ ZFSet.omega,
    apply g (insert i i) = ZFSet.pair a b → t = apply a i
  have hd : Definable2 V R := by unfold R; zfdef
  obtain ⟨z, hz, hzf, hsel⟩ := exists_selector_of_definable hw hI hd
    (fun i hi ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hi
      refine ⟨_, apply_mem_codomain ((mem_funsIn hw hI).mp (hy (k+1))).2 hi,
        fun a _ b _ hab ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((he (k+1)).symm.trans hab)
      rfl)
  have hbound (k : ℕ) : zfNat k ⊆ m k := by
    induction k with
    | zero => exact ZFSet.empty_subset _
    | succ k ih =>
      intro t ht
      rcases ZFSet.mem_insert_iff.mp ht with rfl | ht
      · obtain ⟨i, hi⟩ := mem_omega_iff.mp (hm k)
        obtain ⟨j, hj⟩ := mem_omega_iff.mp (hm (k+1))
        have hij := hinc k
        rw [hi] at ih
        rw [hi, hj] at hij
        rw [hj]
        exact zfNat_mem_iff.mpr (lt_of_le_of_lt (zfNat_subset_iff.mp ih) (zfNat_mem_iff.mp hij))
      exact (isOrdinal_omega.mem (hm (k+1))).mem_trans (ih ht) (hinc k)
  have hb (k : ℕ) : zfNat k ∈ m (k+1) := hbound (k+1) (ZFSet.mem_insert _ _)
  have hcoh {k l : ℕ} (h : k ≤ l) : Same (m k) (y k) (y l) ∧ m k ⊆ m l := by
    induction l, h using Nat.le_induction with
    | base => exact ⟨.refl _ _, fun _ h ↦ h⟩
    | succ l _ ih =>
      exact ⟨ih.1.trans ((hs l).mono ih.2), fun _ ht ↦
        (isOrdinal_omega.mem (hm (l+1))).mem_trans (ih.2 ht) (hinc l)⟩
  refine ⟨z, (mem_funsIn hw hI).mpr ⟨hz, hzf⟩, fun k i hi ↦ ?_, hb⟩
  have hi' := isOrdinal_omega.mem_trans hi (hm k)
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hi'
  rw [hsel _ hi' _ (hy (l+1)) _ (hm (l+1)) (he (l+1))]
  rcases Nat.le_total k (l+1) with h | h
  · exact (hcoh h).1 _ hi
  exact ((hcoh h).1 _ (hb l)).symm

/-- Realise an externally witnessed output in the model, meeting all the tests. -/
theorem Witness.realize (h : Witness (funsIn V ZFSet.omega I) f D r x n)
    (hI : I ∈ V) (hf : f ∈ funsIn V (funsIn V ZFSet.omega I) (omegaFunsIn V))
    (hD : D ∈ V) (hr : r ∈ omegaFunsIn V) :
    ∃ z ∈ funsIn V ZFSet.omega I, Same n x z ∧ apply f z = r ∧
      ∀ j ∈ ZFSet.omega, z ∈ apply D j := by
  have hx := funsIn_mem omega_mem hI
  obtain ⟨hfv, hff⟩ := (mem_funsIn hx omegaFunsIn_mem).mp hf
  obtain ⟨hrv, hrf⟩ := mem_omegaFunsIn.mp hr
  obtain ⟨g, hg, hgf, h0, hnext⟩ := h.path hx hfv hD hrv
  choose y hy m hm he using fun k ↦ ZFSet.mem_prod.mp
    (apply_mem_codomain hgf (zfNat_mem_omega k))
  have hstep (k : ℕ) := hnext _ (zfNat_mem_omega k)
    _ (hy k) _ (hm k) _ (hy (k+1)) _ (hm (k+1)) (he k) (he (k+1))
  obtain ⟨z, hz, hs, hb⟩ := diagonal hI hg hy hm he (fun k ↦ (hstep k).1)
    (fun k ↦ (hstep k).2.1)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h0.symm.trans (he 0))
  refine ⟨z, hz, hs 0, isFunc_ext (mem_omegaFunsIn.mp (apply_mem_codomain hff hz)).2 hrf ?_, ?_⟩
  · exact forall_mem_omega.mpr fun k ↦ (hstep k).2.2.2 _ hz (hs (k+1)) _ (hb k)
  exact forall_mem_omega.mpr fun k ↦ (hstep k).2.2.1 _ hz (hs (k+1))

/-- A decision applies to every externally witnessed output in the model. -/
theorem Advice.correct {Q : ForcingPoset V} {L G : ZFSet.{u}} {side : Prop}
    (h : Advice Q L A G f O D) (hr : r ∈ omegaFunsIn V)
    (hd : Decides (inputs Q) O x n side) (hw : Witness (inputs Q) f D r x n) :
    r ∈ A ↔ side := by
  have hD := ((mem_funsIn omega_mem (powersetIn_mem (inputs_mem Q))).mp h.tests).1
  obtain ⟨z, hz, hs, rfl, hall⟩ := hw.realize Q.P_mem h.output hD hr
  exact (h.approx.2.2 z hz hall).trans (hd z hz hs)

end TopologyByExample.Forcing.UniversalBaire
