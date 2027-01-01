/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaReplacement.Products
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Simultaneous replacement in products

The α₄ cardinal bound guarantees α₁ for the product of all the
auxiliary coordinates whenever any α-property holds on the original
product. For α₁.₅ the binary and general product formulas finish
the argument. In particular the comparison allows arbitrary powers
and an additional fixed partner.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Replacement

variable {I : Type} {B C : I → Type*} [∀ i, TopologicalSpace (B i)]
  [∀ i, TopologicalSpace (C i)] [∀ i, NontrivialTopology (B i)] {k : Kind}

/-- Any positive product has room for the auxiliary coordinates. -/
theorem auxiliary (hx : Space k (∀ i, B i)) : Space .one (I → ℕ → Bool) := by
  have : ∀ i, Nontrivial (B i) := fun i ↦ nontrivial _
  have h₄ : Space .four (∀ i, B i) :=
    (Arity.four_or_three hx).elim (fun e ↦ e ▸ hx) three_four
  exact one_pi_of_small ((mk_subtype_le _).trans_lt (Arity.small_of_four h₄))
    (fun _ ↦ firstCountable)

/-- Four stable levels only need non-indiscreteness on the original side. -/
theorem stable_pi (h : ∀ i, Replacement (B i) (C i)) (hk : k ≠ .half) :
    Space k (∀ i, C i) ↔ Space k (∀ i, B i) :=
  ⟨(Simulates.pi fun i ↦ (h i).into).space hk,
    fun hx ↦ (distribute h).space hk (Companion.prod_one hk hx (auxiliary hx))⟩

variable [∀ i, NontrivialTopology (C i)]

/-- Replace all factors, with repetitions allowed. -/
theorem profiles (h : ∀ i, Replacement (B i) (C i)) (k : Kind) :
    Space k (∀ i, C i) ↔ Space k (∀ i, B i) := by
  by_cases hk : k = .half
  case neg => exact stable_pi h hk
  subst k
  have : ∀ i, Nontrivial (B i) := fun i ↦ nontrivial _
  have : ∀ i, Nontrivial (C i) := fun i ↦ nontrivial _
  rw [half_pi_iff, half_pi_iff, stable_pi h (show Kind.one ≠ .half from nofun)]
  exact or_congr Iff.rfl (exists_congr fun i ↦ and_congr (h i).half
    (not_congr (sequences fun j : {j // j ≠ i} ↦ h j)))

/-- The agreement persists under multiplication by any space. -/
theorem products (h : ∀ i, Replacement (B i) (C i)) (Z : Type*) [TopologicalSpace Z]
    (k : Kind) : Space k (Z × ∀ i, C i) ↔ Space k (Z × ∀ i, B i) := by
  rcases isEmpty_or_nonempty Z with he | he
  · exact iff_of_true ⟨fun p ↦ isEmptyElim p.1⟩ ⟨fun p ↦ isEmptyElim p.1⟩
  let z := Classical.arbitrary Z
  by_cases hk : k = .half
  · subst k
    have : ∀ i, Nontrivial (B i) := fun i ↦ nontrivial _
    have : ∀ i, Nontrivial (C i) := fun i ↦ nontrivial _
    rw [half_prod_iff, half_prod_iff, profiles h, profiles h, sequences h]
  have hf := Simulates.pi fun i ↦ (h i).into
  refine ⟨((Simulates.refl Z).prod hf).space hk, fun hs ↦ ?_⟩
  have hx : Space k (∀ i, B i) := of_embedding (isEmbedding_prodMkRight z)
  exact (stable_prod (auxiliary hx) hf (distribute h) hk).mpr hs

/-- In particular, a single replacement works at every exponent. -/
theorem powers {X K : Type*} [TopologicalSpace X] [TopologicalSpace K] [NontrivialTopology X]
    [NontrivialTopology K] (h : Replacement X K) (I : Type) (Z : Type*) [TopologicalSpace Z]
    (k : Kind) : Space k (Z × (I → K)) ↔ Space k (Z × (I → X)) :=
  products (fun _ ↦ h) Z k

end TopologyByExample.Alpha.Replacement
