/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.BranchProfile
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Pulling back separation of branch labels

λ-sets and Q-sets pull back along continuous injections between
subspaces. To pull back λ′, the map should also be defined at all
missing branches, though it only has to be injective on the labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped MeasureTheory

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149 CardinalCharacteristics

variable {T : Set Bits}

variable {Y : Set Bits}

/-- Pull back λ along a continuous injection between subspaces. -/
theorem lambda_of_injection (hl : LambdaSet Y) {p : T → Y}
    (hp : Continuous p) (hi : Injective p) : LambdaSet T := by
  intro S hs
  have h := (hl _ (hs.image p)).preimage hp
  rwa [hi.preimage_image] at h

/-- Pull back the Q-set property along a continuous injection. -/
theorem qSet_of_injection (hq : QSet Y) {p : T → Y}
    (hp : Continuous p) (hi : Injective p) : QSet T := by
  intro S
  have h := (hq (p '' S)).preimage hp
  rwa [hi.preimage_image] at h

/-- Pull back λ′ by a continuous map on Cantor space that acts as
an injection from one set of labels into the other. -/
theorem lambdaPrime_of_injection (hl : LambdaPrime Y) {p : Bits → Bits}
    (hp : Continuous p) (hm : MapsTo p T Y) (hi : InjOn p T) : LambdaPrime T := by
  refine lambdaPrime_iff_gdelta.mpr fun C hc ↦ ?_
  obtain ⟨G, hg, hs, he⟩ := lambdaPrime_iff_gdelta.mp hl _ (hc.image p)
  let D := {x ∈ T | p x ∈ p '' C ∧ x ∉ C}
  have hd : D.Countable := by
    have h : MapsTo p D (p '' C) := fun _ hx ↦ hx.2.1
    exact h.countable_of_injOn (hi.mono fun _ hx ↦ hx.1) (hc.image p)
  refine ⟨p ⁻¹' G ∩ Dᶜ, (hg.preimage hp).inter hd.isGδ_compl, fun x hx ↦
    ⟨hs (mem_image_of_mem p hx), fun h ↦ h.2.2 hx⟩, fun x hx h ↦ ?_⟩
  exact by_contra fun hn ↦ h.2 ⟨hx, he _ (hm hx) h.1, hn⟩

/-- The first α-property already forces the λ′ condition,
without any separation assumption on the punctured space. -/
theorem lambdaPrime_of_one (h : Space .one (branches T).compactum) : LambdaPrime T := by
  have : GDeltaSpace T := ⟨fun _ hc ↦ hc.isGδ⟩
  have hl : LambdaSet T := by
    intro S hs
    refine gdelta_of_borel (bounded_of_half (one_half h)) _ ?_
    rw [← BorelSpace.measurable_eq (α := T)]
    exact hs.measurableSet
  exact (two_iff hl).mp (one_two h)

/-- In particular all sets smaller than the bounding number are λ′. -/
theorem lambdaPrime_of_small (hs : #T < boundingNumber) : LambdaPrime T :=
  lambdaPrime_of_one (one_of_small hs)

end TopologyByExample.Alpha.Branch
