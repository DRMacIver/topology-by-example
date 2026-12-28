/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Family
public import TopologyByExample.Forcing.Cichon.Reflection.Frame

/-!
# Entries of internal graphs under Mostowski collapse

The graph entries are ordered pairs of ordered pairs with natural numbers.
They commute with collapse on visible indices. Boolean values prescribed on
entries extend to an arbitrary Boolean predicate on sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open Preparation

/-- The product containing all graph entries on the index set I. -/
def table (I : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod I ZFSet.omega) ZFSet.omega

theorem table_mem {M : Set ZFSet.{u}} [TransitiveModel M] {I : ZFSet.{u}} (hI : I ∈ M) :
    table I ∈ M :=
  TransitiveModel.prod_mem (TransitiveModel.prod_mem hI TransitiveModel.omega_mem)
    TransitiveModel.omega_mem

theorem Hull.entry_mem (s : Hull.{u}) {i : ZFSet.{u}} (hi : i ∈ s.carrier) (n k : ℕ) :
    entry i n k ∈ s.carrier :=
  s.pair_mem (s.pair_mem hi (s.nat_mem n)) (s.nat_mem k)

theorem Hull.entry_eq (s : Hull.{u}) {i : ZFSet.{u}} (hi : i ∈ s.carrier) (n k : ℕ) :
    s.π (entry i n k) = entry (s.π i) n k := by
  rw [entry, entry, s.pair (s.pair_mem hi (s.nat_mem n)) (s.nat_mem k),
    s.pair hi (s.nat_mem n), s.nat, s.nat]

/-- A single embedding of possible entry indices into the ambient ZFC universe. -/
def graphCode : ZFSet.{u} × ℕ × ℕ ↪ ZFSet.{u} where
  toFun z := entry z.1 z.2.1 z.2.2
  inj' := by
    rintro ⟨i, n, k⟩ ⟨j, m, l⟩ h
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h
    obtain ⟨h₃, h₄⟩ := ZFSet.pair_inj.mp h₁
    exact Prod.ext h₃ (Prod.ext (zfNat_injective h₄) (zfNat_injective h₂))

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- The truth values of the whole graph of an indexed family of real names. -/
def graphValue (F : ZFSet.{u} → RealName B) : ZFSet.{u} → B :=
  Function.extend graphCode (fun z => (F z.1 z.2.1).val z.2.2) (fun _ => ⊥)

theorem graphValue_entry (F : ZFSet.{u} → RealName B) (i : ZFSet.{u}) (n k : ℕ) :
    graphValue F (entry i n k) = (F i n).val k :=
  graphCode.injective.extend_apply _ _ (i, n, k)

variable [Nontrivial B]

theorem Frame.collapse_mem (t : Frame B) {x : ZFSet.{u}} (hx : x ∈ t.s.carrier) :
    t.s.π x ∈ t.N :=
  subset_genericExtension t.P t.generic.one_mem (t.s.mem_model hx)

end TopologyByExample.Forcing.Reflection
