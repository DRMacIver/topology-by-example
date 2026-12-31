/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedTree.Labels
public import TopologyByExample.Spaces.CompactHausdorffBatch8QSetCompacta
import Mathlib.Data.Nat.Pairing

/-!
# Coding marked injections by branches of the binary tree

Encode the partial inverse of each label by interleaving the binary expansions
assigned to its values and to a symbol for a missing entry. For a mark of value
`n` the first `n` bits already agree with those of any ancestor past that mark.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.MarkedTree.Labels

open Cardinal Set MrowkaQSetConstruction

private theorem small : #(Option Height) ≤ #(ℕ → Bool) := by
  rw [mk_option, card_height, add_one_eq aleph0_lt_aleph_one.le, mk_arrow, mk_nat, mk_bool]
  simpa only [lift_id, two_power_aleph0] using aleph_one_le_continuum.{0}

private def encode : Option Height ↪ (ℕ → Bool) := Classical.choice small

variable (T : Labels)

private def inv (e : Height) (n : ℕ) : Option Height := by
  classical
  exact if h : ∃ i < e, T.val e i = n then some h.choose else none

private theorem inv_eq {e i : Height} {n : ℕ} :
    T.inv e n = some i ↔ i < e ∧ T.val e i = n := by
  classical
  unfold inv
  split
  next h =>
    obtain ⟨hi, hv⟩ := h.choose_spec
    refine ⟨fun he ↦ Option.some.inj he ▸ And.intro hi hv, fun h' ↦ ?_⟩
    exact congrArg some (T.inj e hi h'.1 (hv.trans h'.2.symm))
  next h => exact iff_of_false (by simp) (fun h' ↦ h ⟨i, h'⟩)

/-- A binary sequence giving all values of the partial inverse. -/
def code (e : Height) (k : ℕ) : Bool := encode (T.inv e k.unpair.1) k.unpair.2

theorem code_injective : Function.Injective T.code := by
  have hne (a e : Height) (ha : a < e) : T.code a ≠ T.code e := by
    intro he
    have h : T.inv a (T.val e a) = T.inv e (T.val e a) := by
      refine encode.injective (funext fun k ↦ ?_)
      simpa only [code, Nat.unpair_pair] using congrFun he (Nat.pair (T.val e a) k)
    exact lt_irrefl a ((T.inv_eq.mp (h.trans (T.inv_eq.mpr ⟨ha, rfl⟩))).1)
  intro a e he
  exact le_antisymm (le_of_not_gt fun h ↦ hne e a h he.symm)
    (le_of_not_gt fun h ↦ hne a e h he)

variable {T} {a e i : Height} {n : ℕ}

private theorem Mark.inv_eq (h : T.Mark e i n) (ha : T.Prefix a e) (hi : i < a)
    {m : ℕ} (hm : m < n) : T.inv a m = T.inv e m := by
  have he (j : Height) : T.inv a m = some j ↔ T.inv e m = some j := by
    rw [T.inv_eq, T.inv_eq]
    exact ⟨fun h' ↦ ⟨h'.1.trans_le ha.1, (ha.2 _ h'.1).symm.trans h'.2⟩, fun h' ↦ by
      have hj : j < a := (h.2.2 j h'.1 (h'.2 ▸ hm)).trans hi
      exact ⟨hj, (ha.2 j hj).trans h'.2⟩⟩
  cases hv : T.inv a m with
  | some j => exact ((he j).mp hv).symm
  | none =>
    cases hw : T.inv e m with
    | some j => exact hv.symm.trans ((he j).mpr hw)
    | none => rfl

theorem Mark.word_eq (h : T.Mark e i n) (ha : T.Prefix a e) (hi : i < a) :
    branchPrefix (T.code a) n = branchPrefix (T.code e) n := by
  refine (branchPrefix_eq_iff _ _ _ _).mpr ⟨rfl, fun k hk ↦ ?_⟩
  unfold code
  rw [h.inv_eq ha hi ((Nat.unpair_left_le k).trans_lt hk)]

end TopologyByExample.MarkedTree.Labels
