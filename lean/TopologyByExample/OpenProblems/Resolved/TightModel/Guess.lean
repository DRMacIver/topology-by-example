/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Diamond
public import TopologyByExample.OpenProblems.Resolved.TightModel.Chain

/-!
# Diamond for ordinal labels

Shelah's argument in *Diamonds* gives diamond for countable alphabets at
cofinality ω in ω₂ when the power set of ω₁ has size ℵ₂. We encode the
graph of a function and close cuts under the pairing function to allow
arbitrary ordinal labels.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

/-- Diamond at a specified stationary set, in the form guessing a partition
and a function whose values are in the indexing order. -/
def LabelDiamond {J : Type} [LinearOrder J] (S : Set J) : Prop :=
  ∃ d : J → J → Bool × J, ∀ f : J → Bool × J,
    IsStationary {a | a ∈ S ∧ ∀ b < a, d a b = f b}

local notation "J" => RudinDowker.Index 1

/-- Ordinal-valued guesses on ω₂ follow from cardinal arithmetic at ω₁. -/
theorem labelDiamond_two (h : (2 : Cardinal.{0}) ^ ℵ₁ = ℵ_ 2) {S : Set J}
    (hs : IsStationary S) (hc : ∀ a ∈ S, CountableCut a) : LabelDiamond S := by
  classical
  obtain ⟨d, hd⟩ := diamond_large (L := Bool × Bool) h hs hc
  have hj : ℵ₀ ≤ #J := by rw [RudinDowker.cardinal_index 1]; exact aleph0_le_aleph _
  have hp : #(J × J) ≤ #J := by rw [mk_prod, lift_id, mul_eq_self hj]
  obtain ⟨p⟩ := (Cardinal.le_def _ _).mp hp
  let D (a b : J) := {c : J | c < a ∧ (d a (p (b, c))).2 = true}
  let g (a b : J) := if h : (D a b).Nonempty then h.choose else b
  refine ⟨fun a b ↦ ((d a b).1, g a b), fun f ↦ ?_⟩
  let R := range (fun b ↦ p (b, (f b).2))
  have h₁ := IsClub.diag large_cof_ne (fun b ↦ isClub_Ioi (f b).2)
  have h₂ := IsClub.diag large_cof_ne (fun b ↦
    IsClub.diag large_cof_ne (fun c ↦ isClub_Ioi (p (b, c))))
  intro C hC
  obtain ⟨a, ⟨ha, he⟩, hac, hf, hpair⟩ := hd (fun b ↦ ((f b).1, decide (b ∈ R)))
    (hC.inter large_cof_ne (h₁.inter large_cof_ne h₂))
  refine ⟨a, ⟨ha, fun b hb ↦ ?_⟩, hac⟩
  have hm : (f b).2 ∈ D a b := by
    refine ⟨hf b hb, ?_⟩
    rw [he _ (hpair b hb _ (hf b hb))]
    exact decide_eq_true (show p (b, (f b).2) ∈ R from mem_range_self b)
  have hn : (D a b).Nonempty := ⟨_, hm⟩
  have hx := hn.choose_spec.2
  rw [he _ (hpair b hb _ hn.choose_spec.1)] at hx
  obtain ⟨c, hc⟩ := of_decide_eq_true hx
  obtain ⟨rfl, heq⟩ := Prod.mk.inj (p.injective hc)
  refine Prod.ext ?_ ?_
  · change (d a c).1 = _
    rw [he c hb]
  change g a c = _
  rw [show g a c = _ from dite_eq_left hn]
  exact heq.symm

end TopologyByExample.TightReflection
