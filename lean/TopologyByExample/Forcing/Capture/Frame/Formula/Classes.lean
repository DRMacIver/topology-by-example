/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Localization
public import TopologyByExample.Forcing.CreatureQSet.Primitive
import all TopologyByExample.Forcing.CreatureQSet.Numbers

/-!
# Coding the ground classes of bounds and widths

We keep the codes in two fixed ground sets, so a single formula can
quantify over exactly the original bounds at every intermediate stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFormula

open TransitiveModel



open PartitionForcing CreatureQSet Capture.Trace
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {S B U A C K H E Y e f α β γ X : ZFSet.{u}} {b c : ℕ → ℕ}

/-- The universal quantifier on the natural numbers in the model. -/
theorem all_nat {P : ZFSet.{u} → Prop} :
    (∀ x ∈ ZFSet.omega.{u}, P x) ↔ ∀ n : ℕ, P (zfNat n) :=
  ⟨fun h n ↦ h _ (zfNat_mem_omega n), fun h x hx ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    exact h n⟩

/-- A code for a class of functions on the natural numbers. -/
structure ClassCode (M : Set ZFSet.{u}) (P : (ℕ → ℕ) → Prop) (C : ZFSet.{u}) : Prop where
  /-- The class belongs to the ground model. -/
  mem : C ∈ M
  /-- Its members are precisely the codes of functions in the class. -/
  iff : ∀ ⦃b γ⦄, Width M b γ → (γ ∈ C ↔ P b)

/-- Each function of the model has an external description. -/
theorem width_of_mem (h : γ ∈ omegaFunsIn M) : ∃ c, Width M c γ := by
  obtain ⟨hm, hf⟩ := mem_omegaFunsIn.mp h
  choose c hc using fun n ↦ mem_omega_iff.mp (apply_mem_codomain hf (zfNat_mem_omega n))
  exact ⟨c, hm, hf, fun n ↦ hc n ▸ pair_apply_mem (isFunction_of_isFunc hf)
    ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega n)⟩

variable {P : (ℕ → ℕ) → Prop}

/-- A definable condition on codes gives an internal class. -/
theorem class_of_def {Q : ZFSet.{u} → Prop} (hd : Definable1 M Q)
    (he : ∀ ⦃b γ⦄, Width M b γ → (Q γ ↔ P b)) : ∃ C, ClassCode M P C ∧ C ⊆ omegaFunsIn M := by
  refine ⟨_, ⟨sep_mem_of_definable hd omegaFunsIn_mem, fun b γ h ↦ ?_⟩, ZFSet.sep_subset⟩
  exact ZFSet.mem_sep.trans ((and_iff_right (mem_omegaFunsIn.mpr ⟨h.mem, h.func⟩)).trans (he h))

/-- The functions bounded by towers of some fixed height form an internal class. -/
theorem bounds (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ C, ClassCode M (Bound M) C ∧ C ⊆ omegaFunsIn M := by
  have hprim : Primrec₂ fun a n ↦ tower a (Num.P n) :=
    Num.primrec_tower.comp .fst ((Primrec.nat_iff.mpr Num.primrec_P).comp .snd)
  obtain ⟨T, ht, hT⟩ := exists_graph_of_primrec (V := M) hprim
  let Q (γ : ZFSet.{u}) := ∃ a ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
    m ⊆ n → ∃ k ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, ZFSet.pair n k ∈ γ ∧
      ZFSet.pair (ZFSet.pair a n) l ∈ T ∧ k ⊆ l
  refine class_of_def (Q := Q) (by unfold Q; zfdef) fun b γ h ↦ ?_
  rw [Bound, and_iff_right (show ∃ φ, Width M b φ from ⟨γ, h⟩)]
  simp only [Q, exists_nat, all_nat, zfNat_subset_iff, Width.pair_iff h, hT,
    Filter.eventually_atTop]
  simp

/-- The admissible widths form an internal class. -/
theorem budgets (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ C, ClassCode M (Budget M) C ∧ C ⊆ omegaFunsIn M := by
  have hpow : Primrec₂ fun k a : ℕ ↦ k ^ a := Primrec₂.unpaired'.mp Nat.Primrec.pow
  obtain ⟨T, ht, hT⟩ := exists_graph_of_primrec (V := M) hpow
  obtain ⟨π, hπ⟩ := exists_width_of_primrec (V := M) Num.primrec_P
  have hm := hπ.mem
  have h1 := nat_mem (V := M) 1
  let Q (γ : ZFSet.{u}) :=
    (∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
      ∃ l ∈ ZFSet.omega, ZFSet.pair n l ∈ γ ∧ k ⊆ l) ∧
    (∀ n ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, ZFSet.pair n l ∈ γ ∧ zfNat 1 ⊆ l) ∧
    ∃ a ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
      ∃ k ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, ∃ p ∈ ZFSet.omega, ZFSet.pair n k ∈ γ ∧
        ZFSet.pair (ZFSet.pair k a) l ∈ T ∧ ZFSet.pair n p ∈ π ∧ p ⊆ l
  refine class_of_def (Q := Q) (by unfold Q; zfdef) fun c γ h ↦ ?_
  have hb : Budget M c ↔ Grows c ∧ (∀ n, 1 ≤ c n) ∧ Wide c :=
    ⟨fun h ↦ ⟨h.grows, h.one, h.wide⟩, fun hh ↦ ⟨⟨γ, h⟩, hh.1, hh.2.1, hh.2.2⟩⟩
  rw [hb]
  simp only [Q, exists_nat, all_nat, zfNat_subset_iff, Width.pair_iff h,
    Width.pair_iff hπ, hT, Grows, Wide, Filter.eventually_atTop]
  simp

end TopologyByExample.Forcing.CaptureFormula
