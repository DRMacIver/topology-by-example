/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Generated
public import TopologyByExample.Forcing.Capture.Frame.Base.Localization

/-!
# Uniform lists for arrays

For each configuration we are given an array. Rows are indexed by letters
and columns by natural numbers. In each column the values come from an
initial segment of the natural numbers. First add requests for the individual
answers, then require that all departures from those answers be listed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}

open PartitionForcing CreatureQSet
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X H U L I W Y J Z : ZFSet.{u}} {b c r : ℕ → ℕ}
  {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
variable {g e d z i l u₀ j t s : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}
  {Γ Δ : ZFSet.{u} → ZFSet.{u} → Prop} {v : ZFSet.{u} → Prop}

/-- An array of questions, with one bit per possible value. -/
def entry (e z l j x : ZFSet.{u}) : Prop := row e (ZFSet.pair z (ZFSet.pair j x)) l

/-- A measurable family of arrays on a bounded alphabet, allowing missing entries. -/
structure Matrix (S B : ZFSet.{u}) (b : ℕ → ℕ) (e : ZFSet.{u})
    (D : ZFSet.{u} := ZFSet.omega) : Prop where
  /-- The array is given by one test. -/
  test : e ∈ B
  /-- Every entry belongs to the prescribed finite set. -/
  bound : ∀ z ∈ S, ∀ l ∈ D, ∀ n : ℕ, ∀ x ∈ ZFSet.omega,
    entry e z l (zfNat n) x → x ∈ zfNat (b n)
  /-- Entries are single-valued. -/
  unique : ∀ z ∈ S, ∀ l ∈ D, ∀ j ∈ ZFSet.omega, ∀ x ∈ ZFSet.omega,
    ∀ y ∈ ZFSet.omega, entry e z l j x → entry e z l j y → x = y

/-- All differences from the assigned values are on the list. -/
def Fits (e : ZFSet.{u}) (v : ZFSet.{u} → Prop) (L z l : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega, ∀ x ∈ ZFSet.omega, entry e z l j x →
    row L j x ∨ v (ZFSet.pair z (ZFSet.pair j x))

/-- All differences from the limit values are on the list. -/
def Listed (U e L z l : ZFSet.{u}) : Prop :=
  Fits e (fun y ↦ Large U (row e y)) L z l

/-- Each configuration has a filter set on which all departures from the limits are
covered by one common list. -/
def Lists (M : Set ZFSet.{u}) [TransitiveModel M] (V : Set ZFSet.{u}) (S B U : ZFSet.{u})
    (D : ZFSet.{u} := ZFSet.omega) : Prop :=
  ∀ c, Budget M c → ∀ b, Bound M b → ∀ e, Matrix S B b e D →
    ∃ L, Slim V ZFSet.omega c L ∧ ∀ z ∈ S, Large U (Listed U e L z)

/-- The extension property used to add a uniform list requirement. The individual
answers already follow from the given scheme. -/
def AddsLists (M : Set ZFSet.{u}) [TransitiveModel M] (V : Set ZFSet.{u}) (S B : ZFSet.{u})
    (P : (ZFSet.{u} → Prop) → Prop) (D : ZFSet.{u} := ZFSet.omega) : Prop :=
  ∀ c, Budget M c → ∀ b, Bound M b → ∀ e, Matrix S B b e D →
    ∀ Γ, Scheme S B P Γ → ∀ v, Unary S B v → Refines S Γ (fun z l ↦ row e z l ↔ v z) D →
      ∃ L, Slim V ZFSet.omega c L ∧ ∀ t s, Small S t → Small S s →
        P fun l ↦ (∀ u ∈ t, Γ u l) ∧ ∀ u ∈ s, Fits e v L u l

omit [TransitiveModel V] in
/-- The single combined request is measurable. -/
theorem fits_binary (F : Frame V S X B) (he : e ∈ B) (hv : Unary S B v) (hl : L ∈ B) :
    Binary S B (Fits e v L) := by
  have h := F.alg
  have hω := F.naturals
  unfold Fits entry
  trace_def h [binary_row h he, binary_row h hl, hv]

/-- A list of the width represented by a real, expressed in the model. -/
@[nolint unusedArguments]
def Sized (V : Set ZFSet.{u}) [TransitiveModel V] (γ L : ZFSet.{u}) : Prop :=
  (∀ p ∈ L, ∃ n ∈ ZFSet.omega, ∃ x ∈ ZFSet.omega, p = ZFSet.pair n x) ∧
    ∀ n ∈ ZFSet.omega, ∀ a ∈ ZFSet.omega, row γ n a →
      ∃ y ∈ V, y ⊆ ZFSet.omega ∧ (∀ x ∈ ZFSet.omega, x ∈ y ↔ row L n x) ∧ HasInjectionIn V y a

/-- The two ways of measuring list size agree. -/
theorem sized_iff {γ : ZFSet.{u}} (hc : Width V c γ) (hl : L ∈ V) :
    Sized V γ L ↔ Slim V ZFSet.omega c L := by
  have hω := omega_mem (M := V)
  constructor
  · rintro ⟨hs, hh⟩
    have hsub : L ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := fun _ hp ↦ ZFSet.mem_prod.mpr (hs _ hp)
    refine ⟨hl, hsub, fun n ↦ ?_⟩
    obtain ⟨y, -, -, hy, hi⟩ := hh _ (zfNat_mem_omega n) _ (zfNat_mem_omega _) (hc.val n)
    exact (Set.encard_le_encard fun _ hx ↦
      (hy _ (ZFSet.pair_mem_prod.mp (hsub hx)).2).mpr hx).trans
        ((size_le_of_injection hi).trans_eq (size_zfNat _))
  · intro h
    refine ⟨fun _ hp ↦ ZFSet.mem_prod.mp (h.sub hp), fun i hi a _ ha ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    obtain rfl := hc.eq ha
    have hm := slice_sep_mem hl hω (trans hω hi)
    refine ⟨_, hm, ZFSet.sep_subset, fun _ hx ↦ ZFSet.mem_sep.trans (and_iff_right hx), ?_⟩
    rw [hasInjectionIn_iff_size hm (trans hω (zfNat_mem_omega _))
      (size_zfNat _ ▸ ENat.natCast_ne_top _), size_zfNat, size, ← slice_eq_sep h.sub]
    exact h.bound n

end Trace

end TopologyByExample.Forcing.Capture
