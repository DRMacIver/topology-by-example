/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerIncrements

/-!
# Codes for the binary tree

The code uses only even integers. The other integers will either stay
outside the chain or ensure that a labelling map is onto.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Tree

open Set Filter Function PsiPartitions


/-- A binary string with its length. -/
abbrev Node := Σ n : ℕ, Fin n → Bool

/-- Encode the strings using a subset of the even numbers. -/
def code (t : Node) : ℕ :=
  letI := Encodable.ofCountable Node
  2 * Encodable.encode t

theorem code_injective : Injective code := by
  let := Encodable.ofCountable Node
  intro s t he
  apply Encodable.encode_injective
  exact Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2) he

theorem code_ne_odd (t : Node) (k : ℕ) : code t ≠ 2 * k + 1 := by
  unfold code
  omega

theorem finite_levels (k : ℕ) : {t : Node | t.1 < k}.Finite := by
  let E (n : ℕ) : Set Node := range (fun t : Fin n → Bool ↦ ⟨n, t⟩)
  have he (n : ℕ) : (E n).Finite := finite_range _
  apply ((finite_Iio k).biUnion fun n _ ↦ he n).subset
  rintro ⟨n, t⟩ h
  exact mem_biUnion (show n ∈ Iio k from h) (show (⟨n, t⟩ : Node) ∈ E n from ⟨t, rfl⟩)

/-- The node comprising the first n bits of r. -/
def node (r : Bits) (n : ℕ) : Node := ⟨n, fun k ↦ r k⟩

/-- Code of the node just before bit n. -/
def before (r : Bits) (n : ℕ) : ℕ := code (node r n)

theorem length_eq {r s : Bits} {m n : ℕ} (h : before r m = before s n) : m = n :=
  congrArg Sigma.fst (code_injective h)

theorem before_injective (r : Bits) : Injective (before r) :=
  fun _ _ he ↦ length_eq he

theorem before_eq {r s : Bits} {n : ℕ} :
    before r n = before s n ↔ ∀ k < n, r k = s k := by
  refine ⟨fun h k hk ↦ ?_, fun h ↦ ?_⟩
  · have he := code_injective h
    have hu : (fun j : Fin n ↦ r j) = fun j : Fin n ↦ s j :=
      eq_of_heq (Sigma.mk.inj he).2
    exact congrFun hu ⟨k, hk⟩
  have he : (fun j : Fin n ↦ r j) = fun j : Fin n ↦ s j := funext fun j ↦ h j j.isLt
  unfold before node
  rw [he]

theorem avoid_finite (r : Bits) {E : Set ℕ} (he : E.Finite) :
    ∀ᶠ n in atTop, before r n ∉ E := by
  obtain ⟨k, hk⟩ := (he.preimage (before_injective r).injOn).bddAbove
  exact (eventually_gt_atTop k).mono fun _ hn h ↦ hn.not_ge (hk h)

theorem avoid_branch {r s : Bits} (h : r ≠ s) :
    ∀ᶠ n in atTop, before r n ∉ range (before s) := by
  obtain ⟨k, hk⟩ := Function.ne_iff.mp h
  filter_upwards [eventually_gt_atTop k] with n hn
  rintro ⟨m, hm⟩
  obtain rfl := length_eq hm
  exact hk (before_eq.mp hm.symm k hn)

end TopologyByExample.GammaTowers.Tree
