/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Coideal
public import TopologyByExample.Forcing.Laver.AgreementThin
import all TopologyByExample.Forcing.Laver.AgreementThinPartition

/-!
# Thinning coordinates inside a selective coideal

A member of a selective coideal contains a member on which a family of uniformly separated
functions avoids given lists of size at most `b`, except for at most `b` functions of the family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel Filter AgreementThin

variable {N : Set ZFSet.{u}} [TransitiveModel N] {H X A S : ZFSet.{u}} (hH : Coideal N H)

include hH

/-- One of finitely many classes covering a member of the coideal contains a member. -/
theorem Coideal.exists_class {α : Type*} [Finite α] (hS : S ∈ H) (c : ℕ → α)
    (E : α → ZFSet.{u}) (hE : ∀ a, E a ∈ N) (hc : ∀ i, zfNat i ∈ S → zfNat i ∈ E (c i)) :
    ∃ a, S ∩ E a ∈ H := by
  by_contra hno
  have key (U : Set α) (hU : U.Finite) :
      ∃ Y ∈ H, Y ⊆ S ∧ ∀ a ∈ U, ∀ k ∈ Y, k ∉ E a := by
    induction U, hU using Set.Finite.induction_on with
    | empty => exact ⟨S, hS, fun _ h ↦ h, by simp⟩
    | @insert a U _ _ ih =>
      obtain ⟨Y, hY, hYS, h⟩ := ih
      rcases hH.split Y hY _ (hE a) with h' | h'
      · refine (hno ⟨a, hH.up _ h' _ (inter_mem (hH.trans_mem hS) (hE a)) (fun k hk ↦ ?_)
          fun k hk ↦ (hH.inf S hS).1 (ZFSet.mem_inter.mp hk).1⟩).elim
        exact ZFSet.mem_inter.mpr ⟨hYS (ZFSet.mem_inter.mp hk).1, (ZFSet.mem_inter.mp hk).2⟩
      · refine ⟨_, h', fun k hk ↦ hYS (ZFSet.mem_sdiff.mp hk).1, ?_⟩
        rintro b (rfl | hb) k hk
        · exact (ZFSet.mem_sdiff.mp hk).2
        · exact h b hb k (ZFSet.mem_sdiff.mp hk).1
  obtain ⟨Y, hY, hYS, h⟩ := key Set.univ Set.finite_univ
  obtain ⟨k, hk, -⟩ := (hH.inf Y hY).2 _ ZFSet.omega_zero
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp ((hH.inf Y hY).1 hk)
  exact h (c i) trivial _ hk (hc i (hYS hk))

/-- Thinning a member at one precision to a member of one colour. -/
theorem homogeneous (hX : X ∈ N) (hA : A ∈ N) (hsub : X ⊆ omegaFunsIn N)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i) (hS : S ∈ H) (n : ℕ) :
    ∃ T ∈ H, T ⊆ S ∧ ∀ m ∈ T, ∀ l ∈ T, Same X A (zfNat n) m l := by
  obtain ⟨c, hc⟩ := finite_colour hsub hbd n A
  have hnat (i : ℕ) : zfNat.{u} i ∈ N := trans omega_mem (zfNat_mem_omega i)
  let α := Set.range c
  let j (a : α) : ℕ := a.property.choose
  have hj (a : α) : c (j a) = a.val := a.property.choose_spec
  have hd (a : α) : Definable1 N (fun m ↦ Same X A (zfNat n) m (zfNat (j a))) :=
    (((delta0_same hX hA 1 2 0).spec (hnat (j a))).spec (hnat n)).toDefinable
  obtain ⟨a, ha⟩ := hH.exists_class hS (α := α) (fun i ↦ ⟨c i, i, rfl⟩)
    (fun a ↦ ZFSet.sep (fun m ↦ Same X A (zfNat n) m (zfNat (j a))) S)
    (fun a ↦ sep_mem_of_definable (hd a) (hH.trans_mem hS))
    fun i hi ↦ ZFSet.mem_sep.mpr ⟨hi, hc _ _ (hj ⟨c i, i, rfl⟩).symm⟩
  refine ⟨_, ha, fun _ h ↦ (ZFSet.mem_inter.mp h).1, fun m hm l hl x hx ↦ ?_⟩
  have hs {m} (hm : m ∈ S ∩ ZFSet.sep (fun m ↦ Same X A (zfNat n) m (zfNat (j a))) S) :=
    (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hm).2).2 x hx
  exact (hs hm).trans (hs hl).symm

/-- Thinning a member of the coideal so that all but few functions of a separated family avoid
lists of bounded size. -/
theorem thin {b : ZFSet.{u}} (hX : X ∈ N) (hsub : X ⊆ omegaFunsIn N)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hS : S ∈ H) (hA : A ∈ N) (hb : b ∈ ZFSet.omega)
    (hw : ∀ m ∈ S, HasInjectionIn N (apply A m) b) :
    ∃ T ∈ H, T ⊆ S ∧ ∃ C ∈ N, C ⊆ X ∧ HasInjectionIn N C b ∧
      ∀ x ∈ X, x ∉ C → ∃ m ∈ ZFSet.omega, ∀ k ∈ T, m ⊆ k → apply x k ∉ apply A k := by
  have hHN := hH.mem
  have hs : Definable3 N (Same X A) := (delta0_same hX hA 0 1 2).toDefinable
  obtain ⟨f, hf, h0, hstep⟩ := exists_omega_chain_of_step hHN hS
    (Step := fun n p q ↦ q ⊆ p ∧ ∀ m ∈ q, ∀ l ∈ q, Same X A n m l) (by zfdef [hs])
    fun n hn p hp ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨T, hT, h⟩ := homogeneous hH hX hA hsub hbd hp n
      exact ⟨T, hT, h⟩
  obtain ⟨hfN, hff⟩ := (mem_funsIn omega_mem hHN).mp hf
  have hst (n : ℕ) := hstep n
  obtain ⟨T, hT, hT0, hTd⟩ := hH.diag f hfN hff fun n ↦ (hst n).1
  have hTi := hH.inf T hT
  have hdec (i j : ℕ) (h : i ≤ j) : apply f (zfNat j) ⊆ apply f (zfNat i) := by
    induction j, h using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ j _ ih => exact fun _ h ↦ ih ((hst j).1 h)
  have hdiag (n : ℕ) : ∃ N : ℕ, ∀ i ≥ N, zfNat i ∈ T → ∀ j ≥ N, zfNat j ∈ T →
      Same X A (zfNat n) (zfNat i) (zfNat j) := by
    obtain ⟨m, hm, hnm⟩ := hTi.2 _ (zfNat_mem_omega n)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hTi.1 hm)
    have hnm := zfNat_mem_iff.mp hnm
    have h {i : ℕ} (hi : m + 1 ≤ i) (hiT : zfNat i ∈ T) : zfNat i ∈ apply f (zfNat (n + 1)) :=
      hdec _ _ (by omega) (hTd m hm _ hiT (zfNat_mem_iff.mpr hi))
    exact ⟨m + 1, fun i hi hiT j hj hjT ↦ (hst n).2 _ (h hi hiT) _ (h hj hjT)⟩
  have hTS : T ⊆ S := h0 ▸ hT0
  have hC : frequent X A T ⊆ N := fun _ h ↦ trans hX h.1
  obtain ⟨C, hcm, he, hc⟩ := realise_bounded hC hb
    fun _ ↦ width hsub hsep hTi hdiag (fun _ hm ↦ hw _ (hTS hm))
  refine ⟨T, hT, hTS, C, hcm, fun _ h ↦ ((he _).mp h).1, hc, fun x hx hxC ↦ ?_⟩
  have hv : ¬ ∃ᶠ i : ℕ in atTop, zfNat i ∈ T ∧ apply x (zfNat i) ∈ apply A (zfNat i) :=
    fun h ↦ hxC ((he x).mpr ⟨hx, h⟩)
  obtain ⟨n, hn⟩ := eventually_atTop.mp (not_frequently.mp hv)
  refine ⟨_, zfNat_mem_omega n, fun m hm hnm hhit ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hTi.1 hm)
  exact hn i (zfNat_subset_iff.mp hnm) ⟨hm, hhit⟩

end TopologyByExample.Forcing.CreatureTower
