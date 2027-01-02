/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BorelConjecture.CodedFunctions
public import TopologyByExample.Forcing.OldReals.NumberPair
public import TopologyByExample.Forcing.OldReals.ProgramFormula
import TopologyByExample.Forcing.Model.Naturals

/-!
# Uniform definitions of primitive recursive functions

Each primitive recursive graph belongs to every transitive model. Its defining equations
form a single parameter-free description, since in the primitive recursion step the
equations determine the values at all pairs by induction on the second coordinate.
Applying this to bounded evaluation gives a uniform term for the table of all programs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

noncomputable section

universe u

namespace TopologyByExample.Forcing.OldReals

open TransitiveModel BorelIn TreePoset CaptureFormula

/-- The canonical graph is the width representing the given primitive recursive function. -/
private theorem code_mem {V : Set ZFSet.{u}} [TransitiveModel V] {f : ℕ → ℕ}
    (hf : Nat.Primrec f) : code f ∈ V := by
  obtain ⟨φ, hφ⟩ := CreatureQSet.exists_width_of_primrec (V := V) hf
  have he : φ = code f := by
    refine isFunc_ext hφ.func (isFunc_code f) (forall_mem_omega.mpr fun n ↦ ?_)
    rw [apply_code]
    exact apply_eq_of_mem (isFunction_of_isFunc hφ.func) (hφ.val n)
  exact he ▸ hφ.mem

/-- A uniform characterisation among total functions suffices to define the graph. -/
private theorem term_of_spec {f : ℕ → ℕ} (hf : Nat.Primrec f) (R : ZFSet.{u} → Prop)
    (hR : Uniform fun _ _ ρ ↦ R (ρ 0)) (h : ∀ a, R (code a) ↔ a = f) :
    Term.{u} fun _ _ _ ↦ code f := by
  refine Term.const (fun _ _ ↦ code_mem hf) ?_
  have hu : Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ omegaFunsIn V := by uform_auto
  refine (hu.and hR).of_iff fun V _ ρ _ ↦ ⟨?_, fun e ↦ ?_⟩
  · rintro ⟨ha, hr⟩
    obtain ⟨a, he, -⟩ := exists_code_in ha
    rw [he] at hr
    rw [he, (h a).mp hr]
  · rw [e]
    exact ⟨code_mem_iff.mpr (code_mem hf), (h f).mpr rfl⟩

/-- The values at paired inputs determine a function on all the natural numbers. -/
private theorem paired_eq {a : ℕ → ℕ} {f : ℕ → ℕ → ℕ} :
    (∀ m n, a (Nat.pair m n) = f m n) ↔ a = Nat.unpaired f := by
  refine ⟨fun h ↦ funext fun k ↦ ?_, fun e m n ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using h k.unpair.1 k.unpair.2
  · rw [e, Nat.unpaired, Nat.unpair_pair]

/-- The initial values and step equations characterise primitive recursion. -/
private theorem recursion_eq {a f g : ℕ → ℕ} :
    (∀ z, a (Nat.pair z 0) = f z ∧ ∀ y,
      a (Nat.pair z (y + 1)) = g (Nat.pair z (Nat.pair y (a (Nat.pair z y))))) ↔
    a = Nat.unpaired fun z n ↦ n.rec (f z) fun y i ↦ g (Nat.pair z (Nat.pair y i)) := by
  rw [← paired_eq]
  refine ⟨fun h z n ↦ ?_, fun h z ↦ ⟨h z 0, fun y ↦ ?_⟩⟩
  · induction n with
    | zero => exact (h z).1
    | succ n ih => rw [(h z).2, ih]
  · rw [h, h]

/-- Every primitive recursive function on `ω` is given by a uniform term for its graph. -/
public theorem term_code {f : ℕ → ℕ} (hf : Nat.Primrec f) :
    Term.{u} fun _ _ _ ↦ code f := by
  induction hf with
  | zero =>
    refine term_of_spec .zero (fun a ↦ ∀ x ∈ ZFSet.omega, apply a x = zfNat 0)
      (by uform_auto) fun a ↦ ?_
    simp only [forall_mem_omega, apply_code, zfNat_injective.eq_iff, funext_iff]
  | succ =>
    refine term_of_spec .succ (fun a ↦ ∀ x ∈ ZFSet.omega, apply a x = insert x x)
      (by uform_auto) fun a ↦ ?_
    rw [forall_mem_omega, funext_iff]
    exact forall_congr' fun n ↦ by
      rw [apply_code]
      exact zfNat_injective.eq_iff (b := n + 1)
  | left =>
    refine term_of_spec .left (fun a ↦ ∀ x ∈ ZFSet.omega, ∀ y ∈ ZFSet.omega,
      apply a (numPair x y) = x) (by uform_auto [term_numPair]) fun a ↦ ?_
    simp only [forall_mem_omega, numPair_zfNat, apply_code, zfNat_injective.eq_iff]
    exact paired_eq (f := fun x _ ↦ x)
  | right =>
    refine term_of_spec .right (fun a ↦ ∀ x ∈ ZFSet.omega, ∀ y ∈ ZFSet.omega,
      apply a (numPair x y) = y) (by uform_auto [term_numPair]) fun a ↦ ?_
    simp only [forall_mem_omega, numPair_zfNat, apply_code, zfNat_injective.eq_iff]
    exact paired_eq (f := fun _ y ↦ y)
  | @pair f g hf hg ihf ihg =>
    refine term_of_spec (hf.pair hg) (fun a ↦ ∀ x ∈ ZFSet.omega,
      apply a x = numPair (apply (code f) x) (apply (code g) x))
      (by uform_auto [term_numPair, ihf, ihg]) fun a ↦ ?_
    simp only [forall_mem_omega, apply_code, numPair_zfNat, zfNat_injective.eq_iff, funext_iff]
  | @comp f g hf hg ihf ihg =>
    refine term_of_spec (hf.comp hg) (fun a ↦ ∀ x ∈ ZFSet.omega,
      apply a x = apply (code f) (apply (code g) x))
      (by uform_auto [ihf, ihg]) fun a ↦ ?_
    simp only [forall_mem_omega, apply_code, zfNat_injective.eq_iff, funext_iff]
  | @prec f g hf hg ihf ihg =>
    refine term_of_spec (hf.prec hg) (fun a ↦ ∀ z ∈ ZFSet.omega,
      apply a (numPair z (zfNat 0)) = apply (code f) z ∧ ∀ y ∈ ZFSet.omega,
        apply a (numPair z (insert y y)) =
          apply (code g) (numPair z (numPair y (apply a (numPair z y)))))
      (by uform_auto [term_numPair, ihf, ihg]) fun a ↦ ?_
    have hs (y : ℕ) : insert (zfNat.{u} y) (zfNat y) = zfNat (y + 1) := rfl
    simp only [forall_mem_omega, hs, numPair_zfNat, apply_code, zfNat_injective.eq_iff]
    exact recursion_eq

open PartitionTight

/-- The table of all partial recursive functions is uniformly definable. -/
public theorem term_primSet : Term.{u} fun _ _ _ ↦ primSet := by
  refine Term.const (fun _ _ ↦ primSet_mem) (.eq_value (fun _ _ ↦ primSet_mem) ?_)
  have ht : Term.{u} fun _ _ _ ↦ BorelIn.code runBounded :=
    term_code (Primrec.nat_iff.mp primrec_runBounded)
  have hu : Uniform.{u} fun _ _ ρ ↦ ∃ c ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      ∃ m ∈ ZFSet.omega, ρ 0 = ZFSet.pair c (ZFSet.pair n m) ∧
        ∃ k ∈ ZFSet.omega, apply (BorelIn.code runBounded) (numPair k (numPair c n)) =
          insert m m := by uform_auto [term_numPair, ht]
  refine hu.of_iff fun V _ ρ _ ↦ ?_
  have hs (m : ℕ) : insert (zfNat.{u} m) (zfNat m) = zfNat (m + 1) := rfl
  simp only [exists_mem_omega, hs, numPair_zfNat, BorelIn.apply_code, zfNat_injective.eq_iff]
  constructor
  · rintro ⟨c, n, m, e, h⟩
    exact e ▸ program_iff.mpr h
  · intro h
    obtain ⟨-, c, n, m, e, -⟩ := ZFSet.mem_sep.mp h
    exact ⟨c, n, m, e, program_iff.mp (e ▸ h)⟩

end TopologyByExample.Forcing.OldReals
