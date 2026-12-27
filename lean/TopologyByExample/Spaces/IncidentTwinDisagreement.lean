/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinClopen
public import Mathlib.Topology.MetricSpace.PiNat

/-!
# Locally constant tests by first disagreement

For keys given by sequences in a discrete alphabet, the first
different letter gives a clopen separator. The chosen test
persists on a whole neighbourhood of an ordered pair.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.UrysohnSeparators

open Set Filter Topology PiNat

variable {X A : Type*} [TopologicalSpace X] [TopologicalSpace A] [DiscreteTopology A]
  (k : X → ℕ → A)

/-- Match the first point at the first index where the keys disagree. -/
def letter (x y : X) : Set X :=
  {z | k z (firstDiff (k x) (k y)) = k x (firstDiff (k x) (k y))}

theorem letter_clopen (hk : Continuous k) (x y : X) : IsClopen (letter k x y) :=
  (show IsClopen ({k x (firstDiff (k x) (k y))} : Set A) from
    ⟨isClosed_discrete _, isOpen_discrete _⟩).preimage ((continuous_apply _).comp hk)

omit [TopologicalSpace X] [TopologicalSpace A] [DiscreteTopology A] in
theorem letter_separates {x y : X} (he : k x ≠ k y) :
    x ∈ letter k x y ∧ y ∉ letter k x y := ⟨rfl, (apply_firstDiff_ne he).symm⟩

theorem letter_local (hk : Continuous k) (p : Pairs X) (he : k p.val.1 ≠ k p.val.2) :
    ∀ᶠ q in 𝓝 p, letter k q.val.1 q.val.2 = letter k p.val.1 p.val.2 := by
  let m := firstDiff (k p.val.1) (k p.val.2)
  have hh (f : Pairs X → X) (hf : Continuous f) :
      ∀ᶠ q in 𝓝 p, k (f q) ∈ cylinder (k (f p)) (m + 1) :=
    (hk.comp hf).continuousAt.preimage_mem_nhds
      ((isOpen_cylinder _ _ _).mem_nhds (self_mem_cylinder _ _))
  filter_upwards [hh _ (continuous_fst.comp continuous_subtypeVal),
    hh _ (continuous_snd.comp continuous_subtypeVal)] with q h₁ h₂
  have h₃ : ∀ i < m + 1, k q.val.1 i = k p.val.1 i := mem_cylinder_iff.mp h₁
  have h₄ : ∀ i < m + 1, k q.val.2 i = k p.val.2 i := mem_cylinder_iff.mp h₂
  have hn : k q.val.1 m ≠ k q.val.2 m := by
    rw [h₃ m (Nat.lt_succ_self _), h₄ m (Nat.lt_succ_self _)]
    exact apply_firstDiff_ne he
  have hm : firstDiff (k q.val.1) (k q.val.2) = m := by
    refine le_antisymm (le_of_not_gt fun h ↦ hn (apply_eq_of_lt_firstDiff h)) ?_
    apply (mem_cylinder_iff_le_firstDiff (fun e ↦ hn (congrFun e m)) _).mp
    exact mem_cylinder_iff.mpr fun i h ↦ (h₃ i (Nat.lt_succ_of_lt h)).trans
      ((apply_eq_of_lt_firstDiff h).trans (h₄ i (Nat.lt_succ_of_lt h)).symm)
  unfold letter
  rw [hm, h₃ m (Nat.lt_succ_self _)]

/-- A continuous injection into a sequence space over a discrete alphabet
gives continuous Urysohn separation. -/
theorem strong_of_code (hk : Continuous k) (hi : Function.Injective k) : Strong X := by
  have ht := T2Space.of_injective_continuous hi hk
  exact strong_of_clopen (fun p ↦ letter k p.val.1 p.val.2)
    (fun p ↦ letter_clopen k hk _ _) (fun p ↦ letter_separates k (hi.ne p.property))
    (fun p ↦ letter_local k hk p (hi.ne p.property))

end TopologyByExample.UrysohnSeparators
