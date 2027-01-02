/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Language.Products
public import TopologyByExample.Forcing.Logic.FunctionSpaces
public import TopologyByExample.Forcing.Sequence.BinaryAll

/-!
# Function spaces and binary strings on a transitive model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Language

open TransitiveModel ZFFormula
open scoped MembershipModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

open MembershipModel.Topology

variable {w x y n X Y A B τ U V g f D : Obj M}

/-- The k-th von Neumann numeral in the transitive model. -/
abbrev numeral (M : Set ZFSet.{u}) [TransitiveZF M] (k : ℕ) : Obj M :=
  ⟨zfNat k, trans omega_mem (zfNat_mem_omega k)⟩

theorem same : x = y ↔ x.val = y.val := Subtype.ext_iff

theorem zero : (view M).IsZero x ↔ x = numeral M 0 := by
  rw [same]
  let ρ := fun _ : Nat ↦ x
  exact ((view M).eval_isEmpty 0 ρ).symm.trans
    ((MembershipModel.eval_ofClass _ _ ρ).trans (realize_isEmpty trans x.property))

theorem next (k : ℕ) : (view M).Next (numeral M k) x ↔ x = numeral M (k + 1) := by
  rw [same]
  let ρ := MembershipModel.cons (numeral M k) fun _ ↦ x
  exact ((view M).eval_isSucc 0 1 ρ).symm.trans
    ((MembershipModel.eval_ofClass _ _ ρ).trans
      (realize_isSucc (x := 0) (y := 1) trans (numeral M k).property x.property))

theorem two : (view M).Two x ↔ x = numeral M 2 := by
  unfold MembershipModel.Two
  simp only [zero, exists_eq_left, next]

/-- The model's set of functions from X to Y. -/
abbrev functions (X Y : Obj M) : Obj M :=
  ⟨funsIn M X.val Y.val, funsIn_mem X.property Y.property⟩

theorem functionSpace : (view M).FunctionSpace X Y A ↔ A = functions X Y :=
  ⟨fun h ↦ ext fun _ ↦ (h _).trans fun_iff, by
    rintro rfl
    exact fun _ ↦ fun_iff.symm⟩

theorem binaryString : (view M).FiniteString (omega M) (numeral M 2) x ↔ x.val ∈ rndBinSeqs := by
  rw [rndBinSeqs, mem_finSeqs]
  exact ex_mem (a := omega M) fun _ _ ↦ maps

theorem ex_string {P : Obj M → Prop} {Q : ZFSet.{u} → Prop}
    (h : ∀ x, (view M).FiniteString (omega M) (numeral M 2) x → (P x ↔ Q x.val)) :
    (∃ x, (view M).FiniteString (omega M) (numeral M 2) x ∧ P x) ↔
      ∃ x ∈ rndBinSeqs, Q x :=
  ex_in rndBinSeqs_mem (fun _ ↦ binaryString) h

end TopologyByExample.Forcing.Language
