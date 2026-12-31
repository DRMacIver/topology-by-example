/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Formula.Terms
public import TopologyByExample.Forcing.SequentialModels.CodedOrder

/-!
# A formula for a coded order

A listing describes the original order. Read the conditions and their
comparison relation from it, using the largest element on the extra
conditions that encode membership.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single.Formula

open TransitiveModel TreePoset CaptureFormula NamedOrder

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {κ s r : ZFSet.{u}} {Q : ForcingPoset V}
variable {a b : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem listing : Uniform.{u} fun _ _ ρ ↦ Lists (ρ 0) (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun _ _ ρ ↦ ZFSet.IsFunc (ρ 0) (ran (ρ 1)) (ρ 1) ∧
      ρ 2 ∈ ran (ρ 1) ∧ (∀ y ∈ ran (ρ 1), y ⊆ ran (ρ 1)) ∧
      (∀ y ∈ ran (ρ 1), y ≠ ρ 2 → ∃ z ∈ ran (ρ 1), y ∈ z) ∧
      ∀ y ∈ ran (ρ 1), ρ 2 ∉ y := by uform_auto
  exact h.of_iff fun _ _ _ _ ↦ ⟨fun ⟨a, b, c, d, e⟩ ↦ ⟨a, b, c, d, e⟩,
    fun h ↦ ⟨h.func, h.root, h.closed, h.above, h.below⟩⟩

theorem term_coded (ha : Term a) (hb : Term b) :
    Term fun V _ ρ ↦ coded (a V ρ) (b V ρ) := by
  have h : Term.{u} fun _ _ ρ ↦ coded (ρ 0) (ρ 1) := by
    refine Term.of_mem (fun _ _ _ h ↦ coded_mem (h 1) (h 0)) ?_
    have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ∅ ∨
        (∃ ξ ∈ ρ 2, ρ 0 = ZFSet.pair ξ ξ) ∨ ∃ ξ ∈ ρ 2, ∃ η ∈ ρ 2,
          ρ 0 = ZFSet.pair ξ η ∧ ∃ y ∈ ran (ρ 1), ∃ z ∈ ran (ρ 1),
            ZFSet.pair ξ y ∈ ρ 1 ∧ ZFSet.pair η z ∈ ρ 1 ∧ y ∈ z := by uform_auto
    exact h.of_iff fun _ _ _ _ ↦ mem_coded.symm
  exact h.substitute (.cons ha (.last hb))

/-- Reading a condition from the field and the top of the original order. -/
@[expose] def Reads (P o s κ a p : ZFSet.{u}) : Prop :=
  (∃ ξ ∈ κ, a = ZFSet.pair ξ ξ ∧ ZFSet.pair ξ p ∈ s) ∨
    (¬∃ ξ ∈ κ, a = ZFSet.pair ξ ξ ∧ ∃ y ∈ P, ZFSet.pair ξ y ∈ s) ∧ p = o

theorem reads : Uniform.{u} fun _ _ ρ ↦ Reads (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold Reads
  uform_auto

/-- The order obtained by reading the listed order on a domain of pairs. -/
@[expose] def Encoded (V : Set ZFSet.{u}) (P L o κ s r : ZFSet.{u}) : Prop :=
  Lists κ s {ZFSet.pair (zfNat 0) P, ZFSet.pair (zfNat 1) L, ZFSet.pair (zfNat 2) o} ∧
    ∀ z ∈ V, z ∈ r ↔ ∃ a ∈ coded s κ, ∃ b ∈ coded s κ, z = ZFSet.pair a b ∧
      ∃ p ∈ P, ∃ q ∈ P, Reads P o s κ a p ∧ Reads P o s κ b q ∧ ZFSet.pair p q ∈ L

theorem encoded : Uniform.{u} fun V _ ρ ↦ Encoded V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold Encoded
  uform_auto [listing, term_coded, reads]

theorem encoded_iff (hκ : κ ∈ V) (hs : s ∈ V) (hr : r ∈ V) :
    Encoded V Q.P Q.le Q.one κ s r ↔ Lists κ s (code Q) ∧ r = codedOrder Q s κ := by
  have h (z) : z ∈ codedOrder Q s κ ↔
      ∃ a ∈ coded s κ, ∃ b ∈ coded s κ, z = ZFSet.pair a b ∧
        ∃ p ∈ Q.P, ∃ q ∈ Q.P, Reads Q.P Q.one s κ a p ∧ Reads Q.P Q.one s κ b q ∧
          ZFSet.pair p q ∈ Q.le := by
    rw [codedOrder, ZFSet.mem_pairSep]
    refine exists_congr fun a ↦ and_congr_right fun ha ↦ exists_congr fun b ↦
      and_congr_right fun hb ↦ and_congr_right fun _ ↦ exists_congr fun p ↦
        and_congr_right fun hp ↦ exists_congr fun q ↦ and_congr_right fun hq ↦ ?_
    rw [mem_standsMap, mem_standsMap, and_iff_right ha, and_iff_right hb, and_iff_right hp,
      and_iff_right hq]
    exact Iff.rfl
  exact and_congr_right fun _ ↦ ⟨fun hr' ↦ ZFSet.ext fun z ↦
    ⟨fun hz ↦ (h z).mpr ((hr' _ (trans hr hz)).mp hz),
      fun hz ↦ (hr' _ (trans (codedOrder_mem hκ hs) hz)).mpr ((h z).mp hz)⟩,
    fun he z _ ↦ he ▸ h z⟩

end TopologyByExample.Forcing.PointProduct.Single.Formula
