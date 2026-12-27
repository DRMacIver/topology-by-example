/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteRays.CentralLayout

/-!
# Placing two simple arms on distinct branch sites

Each extra direction contains a rationally ordered arm. Two arms
with different projections are mutually incomparable, and so represent
two independent extra directions after taking the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteCombs

namespace TopologyByExample.DendriteRays

variable {X : Type} [TopologicalSpace X] [DendriteC2.Tree X]
  {r z p q a b x y : X}

/-- A branch point supplies an entire rational chain in an extra direction. -/
theorem place_arm (r z : X) (h : p ∈ branches X) :
    ∃ g : ℚ → X, Placed r g ∧ ∀ v, Wing r p z (g v) := by
  obtain ⟨u, hu⟩ := Wing.of_branch r z h
  obtain ⟨g, hg, he⟩ := DendriteArms.place_interval ℚ
    (show Strict r p u from ⟨hu.left, hu.ne.symm⟩)
  refine ⟨g, hg, fun i ↦ ?_⟩
  obtain ⟨hi, hi'⟩ := he i
  exact hu.move (side_swap (forward (via hi hi'.le) hi.ne.symm))

/-- Placing arms at distinct attachment sites preserves all comparisons. -/
theorem place_threads {c : Prop} (u : Fingers c → X) (hu : Injective u)
    (hz : ∀ i, Under r (u i) z) (hb : ∀ i, u i ∈ branches X) :
    ∃ g : Threads c → X, Placed r g ∧ ∀ x, Wing r (u x.1) z (g x) := by
  choose f hf he using fun i ↦ place_arm r z (hb i)
  refine ⟨fun x ↦ f x.1 x.2, ?_, fun x ↦ he _ _⟩
  rintro ⟨i, s⟩ ⟨j, t⟩
  change (⟨i, s⟩ : Threads c) ≤ ⟨j, t⟩ ↔ Under r (f i s) (f j t)
  constructor
  · intro h
    obtain rfl : i = j := (Sigma.le_def.mp h).choose
    exact (hf _ _ _).mp (Sigma.mk_le_mk_iff.mp h)
  intro h
  have hm := same_projection ((he i s).outside (hz i)) h
  rw [(he _ _).median_eq (hz _), (he _ _).median_eq (hz _)] at hm
  obtain rfl := hu hm
  exact Sigma.mk_le_mk_iff.mpr ((hf _ _ _).mpr h)

/-- Two branch points strictly inside a gap suffice to place the side
recording either value of the prescribed bit. -/
theorem bit_layout (c : Prop) (ha : Strict r a p) (h : Strict r p q)
    (hb : Strict r q b) (hz : Under r b z) (hp : p ∈ branches X) (hq : q ∈ branches X) :
    ∃ P : Layout r z (center (arms c)), P.Inside a b := by
  let u (i : Fingers c) := if i.val then q else p
  have hu : Injective u := by
    intro i j he
    apply Subtype.ext
    cases hi : i.val <;> cases hj : j.val <;> simp [u, hi, hj, h.ne, h.ne.symm] at he ⊢
  have hh (i) : Under r (u i) z := by
    unfold u
    split
    · exact hb.le.trans hz
    exact h.le.trans (hb.le.trans hz)
  have he (i) : u i ∈ branches X := by unfold u; split <;> assumption
  obtain ⟨g, hg, hw⟩ := place_threads u hu hh he
  refine center_layout (T := arms c) ha h.le hb hz hg ?_
  intro x
  have hs := hw x
  unfold u at hs
  split at hs
  · exact .inr hs
  exact .inl hs

end TopologyByExample.DendriteRays
