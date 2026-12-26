/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.EarlyOps
public import TopologyByExample.Forcing.Capture.Signs.Small.Reindex
public import TopologyByExample.Forcing.Capture.Signs.Small.VariableCode
public import TopologyByExample.Forcing.Capture.Signs.Small.FieldCode

/-!
# Lists of selected variables

Collect the variables at the selected positions of a common basis.
A single measurable array suffices. Use the pair of the original
parameter and the position as its parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Germ

open CaptureVertices Partition

variable {A E P U r w c f g h x y z t v k a d η : ZFSet.{u}}

open Language Walsh

variable {m : Language.{u}} {W b n j i e u : ZFSet.{u}}

variable {G : ZFSet.{u} → ℕ → ℕ → ℕ}
  {F : ZFSet.{u} → ℕ → ℕ → Series ℕ}

/-- Bundle an arbitrary configuration and a natural number. -/
def joinArg (t : ZFSet.{u}) (j : ℕ) := ZFSet.pair t (zfNat j)

theorem arg_mem (a : Algebra S B) (ht : t ∈ S) (j : ℕ) : joinArg t j ∈ S :=
  a.pair ht (a.nat (zfNat_mem_omega _))

/-- A single array recording all the selections. -/
def Positions (S v f : ZFSet.{u}) (G : ZFSet.{u} → ℕ → ℕ → ℕ) :=
  ∀ t ∈ S, ∀ i j, seq f (joinArg t j) i = seq v t (G t i j)

/-- Table all values taken from a given basis according to an arithmetic rule. -/
theorem positions (hω : ZFSet.omega ∈ m.tests) (hv : Array m.space m.tests v)
    (h : m.Fn fun t _ (p : ℕ × ℕ) ↦ G t p.1 p.2) :
    ∃ f, Array m.space m.tests f ∧ Positions m.space v f G := by
  obtain ⟨R, hr, he⟩ := Arith.eval h m.blank
  have a := m.alg
  let P t l y := ∃ i ∈ ZFSet.omega, R (unpack t).1
    (ZFSet.pair (ZFSet.pair l (unpack t).2) i) ∧ row v (ZFSet.pair (unpack t).1 i) y
  let Q t l y := ((unpack t).2 ∈ ZFSet.omega ∧ P t l y) ∨
    ((unpack t).2 ∉ ZFSet.omega ∧ y = ∅)
  have hq : Ternary m.space m.tests Q := by
    unfold Q P
    trace_def a [hr, binary_row a hv.mem]
  have hp t (ht : t ∈ m.space) (i j : ℕ) y :
      P (joinArg t j) (zfNat i) y ↔ seq v t (G t i j) = y := by
    simp only [P, joinArg, unpack_pair]
    constructor
    · rintro ⟨k, hk, hR, hh⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      have eq : G t i j = k := (he t ht ((i,j),k)).mp hR
      rw [eq]
      exact (hv.at_iff ht hk).mp hh
    exact fun hh ↦ ⟨_, zfNat_mem_omega _, (he t ht ((i,j), G t i j)).mpr rfl,
      (hv.at_iff ht (zfNat_mem_omega _)).mpr hh⟩
  have hl : Listing m.space m.tests Q := by
    refine ⟨hq, fun t ht l hl ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hl
    have h₁ := (a.projections ht).1
    by_cases h₂ : (unpack t).2 ∈ ZFSet.omega
    · obtain ⟨j, hj⟩ := mem_omega_iff.mp h₂
      have hh (y) : Q t (zfNat i) y ↔ seq v (unpack t).1 (G (unpack t).1 i j) = y := by
        rw [← hp _ h₁]
        simp only [Q, zfNat_mem_omega, true_and, not_true_eq_false, false_and, or_false,
          P, joinArg, unpack_pair, hj]
      exact ⟨_, ⟨hv.seq_mem h₁ _, (hh _).mpr rfl⟩, fun _ h ↦ ((hh _).mp h.2).symm⟩
    exact ⟨∅, ⟨a.empty, .inr ⟨h₂, rfl⟩⟩, fun _ h ↦ (h.2.resolve_left fun e ↦ h₂ e.1).2⟩
  obtain ⟨f, hf, hh⟩ := array_of_listing a hω hl
  refine ⟨f, hf, fun t ht i j ↦ ?_⟩
  have h' := hh _ (arg_mem a ht j) _ (zfNat_mem_omega i)
  have h₂ : (unpack (joinArg t j)).2 ∈ ZFSet.omega := by
    rw [joinArg, unpack_pair]
    exact zfNat_mem_omega _
  exact ((hp t ht i j _).mp ((h'.resolve_right fun h ↦ h.1 h₂).2)).symm

/-- The variable list selected from an input field on a common basis. -/
def select (F : ZFSet.{u} → ℕ → ℕ → Series ℕ) (t : ZFSet.{u}) (i j : ℕ) :=
  selectVar id (F t i) j

theorem selections [Numerical m]
    (h : m.Expansion fun t _ (p : ℕ × ℕ) ↦ F t p.1 p.2) :
    m.Fn fun t _ (p : ℕ × ℕ) ↦ select F t p.1 p.2 :=
  Expansion.selectVar (F := fun t _ ↦ F t) (u := fun _ _ _ ↦ id) h Simple.id.snd.fn

end Germ

end TopologyByExample.Forcing.CaptureSmall
