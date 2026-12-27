/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableChainSpaces
public import TopologyByExample.Theorems.WeaklySigmaDiscreteOrder
public import TopologyByExample.Theorems.DeltaSetSpaceOrder
import Mathlib.Tactic.TypeStar

/-!
# Natural number ranks on Alexandrov chains

A strictly increasing rank in the natural numbers forces finite initial segments
and well-foundedness. In the other direction the Scott property supplies an
immediate predecessor at every nonleast point, allowing well-founded induction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.ChainSpace

variable {X : Type*} [TopologicalSpace X]

private theorem strict_rank [WeaklySigmaDiscreteSpace X] [LinearOrder X]
    (hc : ∀ x y : X, x ≤ y ↔ x ∈ closure {y}) : ∃ r : X → ℕ, StrictMono r := by
  obtain ⟨r, hr⟩ := WeaklySigmaDiscreteSpace.exists_rank (X := X)
  refine ⟨r, fun {x y} h ↦ ?_⟩
  exact lt_of_not_ge fun he ↦ h.ne ((hr _ _ ((hc x y).mp h.le)).2 he)

variable [T0Space X] [HereditarilyConnectedSpace X] [AlexandrovDiscrete X]

/-- The closure of each point embeds into a finite initial segment of the natural numbers. -/
theorem finite_closure_of_weaklySigmaDiscrete [WeaklySigmaDiscreteSpace X] (x : X) :
    (closure {x}).Finite := by
  obtain ⟨_, -, hc, -⟩ := exists_linearOrder X
  obtain ⟨r, hr⟩ := strict_rank hc
  exact ((finite_Iic (r x)).preimage hr.injective.injOn).subset fun y hy ↦
    hr.monotone ((hc y x).mpr hy)

/-- Weakly σ-discrete Alexandrov chains are Δ-spaces. -/
theorem delta_of_weaklySigmaDiscrete [WeaklySigmaDiscreteSpace X] : DeltaSetSpace X :=
  DeltaSetSpace.of_finite_closure finite_closure_of_weaklySigmaDiscrete

/-- In a weakly σ-discrete Alexandrov chain a point of least rank is least. -/
theorem noetherian_of_weaklySigmaDiscrete [WeaklySigmaDiscreteSpace X] :
    NoetherianSpace X := by
  obtain ⟨_, ho, hc, -⟩ := exists_linearOrder X
  obtain ⟨r, hr⟩ := strict_rank hc
  have : WellFoundedLT X := (InvImage.wf r wellFounded_lt).mono (fun _ _ h ↦ hr h)
  exact noetherianSpace ho

/-- Well-founded induction on immediate predecessors makes each point closure finite. -/
theorem finite_closure_of_noetherian_scott [NoetherianSpace X] [ScottTopologySpace X]
    (x : X) : (closure {x}).Finite := by
  obtain ⟨_, ho, hc, -⟩ := exists_linearOrder X
  have wf : WellFounded (fun a b : X ↦ a < b) := wellFoundedLT ho inferInstance
  induction x using wf.induction with
  | _ x ih =>
    by_cases hx : IsMin x
    · exact (finite_singleton x).subset fun y hy ↦ hx.eq_of_le ((hc y x).mpr hy)
    obtain ⟨p, hp⟩ := (scottTopologySpace_iff ho).mp inferInstance x hx
    refine ((ih p hp.lt).insert x).subset fun y hy ↦ ?_
    rcases ((hc y x).mpr hy).eq_or_lt with he | he
    · exact Or.inl he
    exact Or.inr ((hc y p).mp (hp.le_of_lt he))

/-- Noetherian Alexandrov chains with the Scott topology are Δ-spaces. -/
theorem delta_of_noetherian_scott [NoetherianSpace X] [ScottTopologySpace X] :
    DeltaSetSpace X :=
  DeltaSetSpace.of_finite_closure finite_closure_of_noetherian_scott

end TopologyByExample.ChainSpace
