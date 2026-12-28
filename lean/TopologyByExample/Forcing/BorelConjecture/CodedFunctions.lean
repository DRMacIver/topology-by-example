/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Ambient.Ordinals
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Model.PairingNaturals
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Order.Interval.Set.Infinite
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.Naturals

/-!
# Functions on the natural numbers inside a transitive model

We write functions on `ω` in a transitive model as sets `code a` for functions `a : ℕ → ℕ`.

* `exists_code_in`: every function on `ω` in the model is of this form;
* `choose_fun`: a definable total relation on the natural numbers contains a function of the model;
* `exists_repeating`: some function of the model takes every value infinitely often;
* `exists_bound_of_countable`: a countable family of functions has an eventual bound.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BorelIn

open TransitiveModel

/-- The graph of a function on the natural numbers. -/
@[expose] noncomputable def code (a : ℕ → ℕ) : ZFSet.{u} :=
  funGraph ZFSet.omega (fun n ↦ zfNat (a (Function.invFun zfNat n.val)))

theorem isFunc_code (a : ℕ → ℕ) : ZFSet.IsFunc ZFSet.omega ZFSet.omega (code.{u} a) :=
  isFunc_funGraph (fun _ ↦ zfNat_mem_omega _)

theorem apply_code (a : ℕ → ℕ) (n : ℕ) : apply (code.{u} a) (zfNat n) = zfNat (a n) := by
  unfold code
  rw [apply_funGraph _ (zfNat_mem_omega n)]
  exact congrArg (fun i ↦ zfNat (a i)) (Function.leftInverse_invFun zfNat_injective n)

theorem pair_code {a : ℕ → ℕ} {i n : ℕ} :
    ZFSet.pair (zfNat.{u} i) (zfNat n) ∈ code a ↔ a i = n := by
  have hf := isFunc_code.{u} a
  rw [← zfNat_injective.{u}.eq_iff, ← apply_code]
  refine ⟨apply_eq_of_mem (isFunction_of_isFunc hf), fun he ↦ ?_⟩
  rw [← he]
  exact pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega i)

theorem code_injective : Function.Injective code.{u} := fun a b h ↦ by
  funext n
  apply zfNat_injective.{u}
  rw [← apply_code, ← apply_code, h]

private theorem exists_code {f : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) :
    ∃ a : ℕ → ℕ, f = code a := by
  choose a ha using fun n ↦ mem_omega_iff.mp (apply_mem_codomain hf (zfNat_mem_omega n))
  refine ⟨a, (funGraph_apply_eq hf).symm.trans (.trans ?_ (funGraph_apply_eq (isFunc_code a)))⟩
  apply congrArg (funGraph ZFSet.omega)
  funext n
  obtain ⟨k, hk⟩ := mem_omega_iff.mp n.property
  rw [hk, apply_code, ha]

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem code_mem_iff {a : ℕ → ℕ} : code a ∈ omegaFunsIn M ↔ code a ∈ M :=
  mem_omegaFunsIn.trans (and_iff_left (isFunc_code a))

theorem exists_code_in {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn M) :
    ∃ a : ℕ → ℕ, f = code a ∧ code.{u} a ∈ M := by
  obtain ⟨h, h'⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨a, rfl⟩ := exists_code h'
  exact ⟨a, rfl, h⟩

/-- A definable total relation on the natural numbers contains a function of the model. -/
theorem choose_fun {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 M P)
    (h : ∀ i : ℕ, ∃ n : ℕ, P (zfNat i) (zfNat n)) :
    ∃ a : ℕ → ℕ, code.{u} a ∈ M ∧ ∀ i, P (zfNat i) (zfNat (a i)) := by
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable (omega_mem (M := M)) omega_mem hP
    (forall_mem_omega.mpr fun i ↦ exists_mem_omega.mpr (h i))
  obtain ⟨a, rfl⟩ := exists_code hf
  exact ⟨a, hF, fun i ↦ apply_code a i ▸ hs _ (zfNat_mem_omega i)⟩

/-- An injection of a set into `ω`, as a function with values in `ℕ`. -/
theorem exists_index {A e : ZFSet.{u}} (he : IsInjection A ZFSet.omega e) :
    ∃ r : ZFSet.{u} → ℕ, (∀ x ∈ A, ∀ n : ℕ, ZFSet.pair x (zfNat n) ∈ e ↔ r x = n) ∧
      ∀ x ∈ A, ∀ y ∈ A, r x = r y → x = y := by
  have h (x) (hx : x ∈ A) : ∃ n : ℕ, ZFSet.pair x (zfNat n) ∈ e := by
    obtain ⟨n, hn, -⟩ := he.1.2 x hx
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (he.1.1 hn)).2
    exact ⟨k, hn⟩
  classical
  let r (x : ZFSet.{u}) := if hx : x ∈ A then (h x hx).choose else 0
  have hr (x) (hx : x ∈ A) : ZFSet.pair x (zfNat (r x)) ∈ e := by
    simp only [r, hx, dite_true]
    exact (h x hx).choose_spec
  refine ⟨r, fun x hx n ↦ ⟨fun hn ↦ ?_, fun hn ↦ hn ▸ hr x hx⟩, fun x hx y hy hxy ↦ ?_⟩
  · exact zfNat_injective ((isFunction_of_isFunc he.1).2 _ _ _ (hr x hx) hn)
  · exact he.2 x hx y hy _ (zfNat_mem_omega _) (hr x hx) (hxy ▸ hr y hy)

/-- A pairing function in the model. -/
theorem exists_pairing (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ e ∈ M, ∃ p : ℕ → ℕ → ℕ, (∀ i j n : ℕ,
      ZFSet.pair (ZFSet.pair (zfNat i) (zfNat j)) (zfNat n) ∈ e ↔ p i j = n) ∧
      ∀ i j k l, p i j = p k l → i = k ∧ j = l := by
  obtain ⟨e, he, hi⟩ := hasInjectionIn_omega_prod_omega (M := M)
  obtain ⟨r, hr, hri⟩ := exists_index hi
  have hm (i j : ℕ) : ZFSet.pair (zfNat.{u} i) (zfNat j) ∈ ZFSet.prod ZFSet.omega ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega j⟩
  refine ⟨e, he, fun i j ↦ r (ZFSet.pair (zfNat i) (zfNat j)), fun i j n ↦ hr _ (hm i j) n,
    fun i j k l h ↦ ?_⟩
  have := ZFSet.pair_inj.mp (hri _ (hm i j) _ (hm k l) h)
  exact ⟨zfNat_injective this.1, zfNat_injective this.2⟩

/-- Some function of the model takes every value infinitely often. -/
theorem exists_repeating (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ v : ℕ → ℕ, code.{u} v ∈ M ∧ ∀ k N, ∃ n, N ≤ n ∧ v n = k := by
  obtain ⟨e, he, p, hp, hpi⟩ := exists_pairing M
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  let P (m k : ZFSet.{u}) := ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
    ∀ q ∈ ZFSet.prod ZFSet.omega ZFSet.omega, q = ZFSet.pair i j → ZFSet.pair q m ∈ e → i = k
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ i ∈ ρ 2, ∀ j ∈ ρ 2, ∀ q ∈ ρ 3,
        q = ZFSet.pair i j → ZFSet.pair q (ρ 0) ∈ ρ 4 → i = ρ 1) :=
      PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.ball 5 ((PureDelta0.isPair 2 1 0).imp
        ((PureDelta0.pair_mem 0 3 7).imp (PureDelta0.eq 2 4)))))
    exact (h.toDefinable2 (M := M) [ZFSet.omega, ZFSet.prod ZFSet.omega ZFSet.omega, e]
      (by simp [hW, he, prod_mem hW hW])).of_iff fun _ _ ↦ Iff.rfl
  have hPn (m k : ℕ) : P (zfNat m) (zfNat k) ↔ ∀ i j, p i j = m → i = k := by
    simp only [P, forall_mem_omega, zfNat_injective.eq_iff]
    refine forall_congr' fun i ↦ forall_congr' fun j ↦ ⟨fun h hm ↦ ?_, fun h q _ hq hm ↦ ?_⟩
    · exact h _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega j⟩) rfl
        ((hp i j m).mpr hm)
    · subst hq
      exact h ((hp i j m).mp hm)
  obtain ⟨v, hv, hvs⟩ := choose_fun hP fun m ↦ by
    simp only [hPn]
    by_cases h : ∃ i j, p i j = m
    · obtain ⟨i, j, rfl⟩ := h
      exact ⟨i, fun _ _ h ↦ (hpi _ _ _ _ h).1⟩
    · exact ⟨0, fun i j hm ↦ (h ⟨i, j, hm⟩).elim⟩
  refine ⟨v, hv, fun k N ↦ ?_⟩
  have hinj : Function.Injective (p k) := fun i j h ↦ (hpi _ _ _ _ h).2
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := (Set.infinite_range_of_injective hinj).exists_gt N
  exact ⟨p k j, hj.le, ((hPn _ _).mp (hvs (p k j)) k j rfl).symm⟩

/-- A countable family of functions has an eventual bound. -/
theorem exists_bound_of_countable {D : ZFSet.{u}} (hD : D ∈ M) (hc : IsCountableIn M D)
    (hs : D ⊆ omegaFunsIn M) :
    ∃ b : ℕ → ℕ, code.{u} b ∈ M ∧ ∀ a, code a ∈ D → ∃ N, ∀ n, N ≤ n → a n ≤ b n := by
  obtain ⟨e, he, hei⟩ := hc
  obtain ⟨r, hr, hri⟩ := exists_index hei
  let P (n k : ZFSet.{u}) := ∀ x ∈ D, ∀ m ∈ ZFSet.omega, m ⊆ n → ZFSet.pair x m ∈ e →
    ∀ l ∈ ZFSet.omega, ZFSet.pair n l ∈ x → l ⊆ k
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ x ∈ ρ 2, ∀ m ∈ ρ 3, m ⊆ ρ 0 →
        ZFSet.pair x m ∈ ρ 4 → ∀ l ∈ ρ 3, ZFSet.pair (ρ 0) l ∈ x → l ⊆ ρ 1) :=
      PureDelta0.ball 2 (PureDelta0.ball 4 ((PureDelta0.subset 0 2).imp
        ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.ball 5
          ((PureDelta0.pair_mem 3 0 2).imp (PureDelta0.subset 0 4))))))
    exact (h.toDefinable2 (M := M) [D, ZFSet.omega, e]
      (by simp [omega_mem (M := M), he, hD])).of_iff fun _ _ ↦ Iff.rfl
  have hPn (n k : ℕ) : P (zfNat n) (zfNat k) ↔
      ∀ a, code a ∈ D → r (code a) ≤ n → a n ≤ k := by
    simp only [P, forall_mem_omega, zfNat_subset_iff]
    constructor
    · exact fun h a ha hn ↦ h _ ha _ hn ((hr _ ha _).mpr rfl) _ (pair_code.mpr rfl)
    · intro h x hx m hm hxm l hl
      obtain ⟨a, rfl, -⟩ := exists_code_in (hs hx)
      rw [← pair_code.mp hl]
      exact h a hx (((hr _ hx _).mp hxm).trans_le hm)
  obtain ⟨b, hb, hbs⟩ := choose_fun hP fun n ↦ by
    simp only [hPn]
    have hf : {a : ℕ → ℕ | code a ∈ D ∧ r (code a) ≤ n}.Finite := by
      refine Set.Finite.of_finite_image ((Set.finite_Iic n).subset
        (Set.image_subset_iff.mpr fun a ha ↦ ha.2)) (f := fun a ↦ r (code a)) ?_
      exact fun a ha b hb hab ↦ code_injective (hri _ ha.1 _ hb.1 hab)
    obtain ⟨k, hk⟩ := (hf.image fun a ↦ a n).bddAbove
    exact ⟨k, fun a ha hn ↦ hk ⟨a, ⟨ha, hn⟩, rfl⟩⟩
  exact ⟨b, hb, fun a ha ↦ ⟨r (code a), fun n hn ↦ (hPn _ _).mp (hbs n) a ha hn⟩⟩

/-- Eventual domination of functions on the natural numbers. -/
@[expose] def Dominated (a b : ℕ → ℕ) : Prop := ∃ N, ∀ n, N ≤ n → a n ≤ b n

theorem Dominated.trans {a b c : ℕ → ℕ} : Dominated a b → Dominated b c → Dominated a c :=
  fun ⟨m, hm⟩ ⟨n, hn⟩ ↦ ⟨max m n, fun k hk ↦
    (hm k ((le_max_left _ _).trans hk)).trans (hn k ((le_max_right _ _).trans hk))⟩

theorem eventuallyLe_code {a b : ℕ → ℕ} :
    EventuallyLe (code.{u} a) (code b) ↔ Dominated a b := by
  simp only [EventuallyLe, forall_mem_omega, exists_mem_omega, apply_code, zfNat_subset_iff,
    Dominated]

end TopologyByExample.Forcing.BorelIn
