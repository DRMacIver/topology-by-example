/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Finite

/-!
# Eventual membership and finite-to-one maps

Eventually staying in a nontrivial subset of the natural numbers
is Fσ-complete. Satisfying this for all complements of singletons
means being finite-to-one. That condition is Fσδ-complete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TallIdeal

namespace TopologyByExample.Alpha.Control

/-- Sequences of indices eventually staying in A. -/
def tails (A : Set ℕ) : Set Param := {u | ∀ᶠ n in atTop, u n ∈ A}

/-- Eventual membership is Fσ. -/
theorem tails_fSigma (A : Set ℕ) : FSigma (tails A) := by
  refine ⟨fun k ↦ ⋂ n ≥ k, (fun u : Param ↦ u n) ⁻¹' A, fun k ↦
    isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
      (isClosed_discrete _).preimage (continuous_apply n), ?_⟩
  ext u
  simp only [tails, mem_ofPred_eq, eventually_atTop, mem_iUnion, mem_iInter, mem_preimage]

/-- Two different values suffice to code the finite sets. -/
theorem tails_complete {A : Set ℕ} (ha : A.Nonempty) (hb : Aᶜ.Nonempty) :
    FSigmaComplete (tails A) := by
  obtain ⟨a, ha⟩ := ha
  obtain ⟨b, hb⟩ := hb
  let g (z : ℕ → Bool) (i : ℕ) := if z i then b else a
  have hr : Reduces finiteBits (tails A) := by
    refine ⟨g, continuous_pi fun i ↦ ?_, ?_⟩
    · exact (continuous_of_discreteTopology (f := fun z : Bool ↦ if z then b else a)).comp
        (continuous_apply i)
    ext z
    change (decode z).Finite ↔ ∀ᶠ n in atTop, g z n ∈ A
    rw [← Nat.cofinite_eq_atTop, eventually_iff, mem_cofinite]
    refine iff_of_eq (congrArg Set.Finite ?_)
    ext i
    cases he : z i <;> simp [decode, g, he, ha, show b ∉ A from hb]
  exact ⟨tails_fSigma _, fun C hc ↦ (finiteBits_complete.2 C hc).trans hr⟩

/-- Finite-to-one maps in Baire space. -/
def finiteToOne : Set Param := {u | ∀ i, {j | u j = i}.Finite}

/-- Equivalently each single value is eventually avoided. -/
theorem finiteToOne_iff {u : Param} :
    u ∈ finiteToOne ↔ ∀ i, ∀ᶠ j in atTop, u j ≠ i := by
  change (∀ i, {j | u j = i}.Finite) ↔ _
  refine forall_congr' fun i ↦ ?_
  rw [← Nat.cofinite_eq_atTop, eventually_iff, mem_cofinite]
  refine iff_of_eq (congrArg Set.Finite ?_)
  ext j
  simp

private def scan (z : ℕ × ℕ → Bool) (k : ℕ) : ℕ :=
  Nat.pairEquiv (if z (Nat.pairEquiv.symm k) then (0, (Nat.pairEquiv.symm k).1) else (1, k))

private theorem continuous_scan : Continuous scan := by
  refine continuous_pi fun k ↦ ?_
  let h (b : Bool) := Nat.pairEquiv (if b then (0, (Nat.pairEquiv.symm k).1) else (1, k))
  exact (continuous_of_discreteTopology (f := h)).comp (continuous_apply _)

private theorem scan_finiteToOne (z : ℕ × ℕ → Bool) : scan z ∈ finiteToOne ↔ z ∈ finiteRows := by
  constructor
  · intro hf i
    refine (hf (Nat.pairEquiv (0, i))).of_injOn
      (f := fun j ↦ Nat.pairEquiv (i, j)) ?_ ?_
    · intro j hj
      change z (i, j) = true at hj
      change scan z _ = _
      simp [scan, hj]
    exact fun _ _ _ _ h ↦ (Prod.mk.inj (Nat.pairEquiv.injective h)).2
  intro hf l
  obtain ⟨⟨b, i⟩, rfl⟩ := Nat.pairEquiv.surjective l
  refine (((hf i).image fun j ↦ Nat.pairEquiv (i, j)).insert i).subset ?_
  intro k hk
  obtain ⟨⟨r, j⟩, rfl⟩ := Nat.pairEquiv.surjective k
  have h := Nat.pairEquiv.injective hk
  simp only [Equiv.symm_apply_apply] at h
  split at h
  · rename_i hz
    obtain ⟨-, rfl⟩ := Prod.mk.inj h
    exact .inr ⟨j, hz, rfl⟩
  exact .inl (Prod.mk.inj h).2

/-- Finite-to-one maps form an Fσδ-complete set. Each marked entry
of a matrix outputs the label of its row, while unmarked entries get
distinct labels of a separate kind. -/
theorem finiteToOne_complete : FSigmaDeltaComplete finiteToOne := by
  have hr : Reduces finiteRows finiteToOne :=
    ⟨scan, continuous_scan, Set.ext fun z ↦ (scan_finiteToOne z).symm⟩
  refine ⟨⟨fun i ↦ tails {i}ᶜ, fun _ ↦ tails_fSigma _, ?_⟩,
    fun A ha ↦ (finiteRows_complete.2 A ha).trans hr⟩
  ext u
  rw [finiteToOne_iff, mem_iInter]
  rfl

end TopologyByExample.Alpha.Control
