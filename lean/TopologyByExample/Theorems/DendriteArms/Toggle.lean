/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteArms.Prune
public import TopologyByExample.Theorems.DendriteArms.Invariant

/-!
# Recognizing a change of arms under pruning

At the base of the pruning we can reverse the existence of a simple
arm. At every other retained branch that test is unchanged. If the base
belongs to a finite invariant set, the original and pruned dendrites
therefore cannot be homeomorphic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteIsolation

namespace TopologyByExample.DendriteArms

variable {X : Type} [TopologicalSpace X] {p : X} {D₀ : Direction p} {t : X}
  [DendriteC2.Tree X]

/-- Pruning with no restored arc removes every simple direction at the base. -/
theorem no_arm (D₀ : Direction p) [DendriteC2.Tree (prune D₀ p)] :
    ¬ HasArm (base D₀ p) := by
  intro ha
  obtain ⟨x, hx, he⟩ := (hasArm_iff _).mp ha
  have hn : x.val ≠ p := fun e ↦ hx (Subtype.ext e)
  have hD : x.val ∈ (dir hn).val := side_self hn
  have hk : Keep D₀ (dir hn) := by
    by_contra h
    have hu := on_tip h hD x.property
    rw [arcHull_self] at hu
    exact hn hu
  obtain ⟨y, hy, hb⟩ := hk.1
  let w : prune D₀ p := ⟨y, hk.subset p hy⟩
  exact he w ((side_subtype _ _ _).mp hy) (retained_branch (u := base D₀ p)
    (D := dir hn) hy (hk.subset p) hb)

/-- Restoring a nondegenerate arc in a pruned direction creates a simple arm. -/
theorem has_arm (ht : t ∈ D₀.val) [DendriteC2.Tree (prune D₀ t)] :
    HasArm (base D₀ t) := by
  apply (hasArm_iff _).mpr
  let w : prune D₀ t := ⟨t, .inr (right_mem_arcHull _ _)⟩
  refine ⟨w, fun e ↦ Direction.ne ht (congrArg Subtype.val e), fun x hx ↦ ?_⟩
  have hd : x.val ∈ D₀.val := by
    rw [Direction.eq_side ht]
    exact (side_subtype _ _ _).mpr hx
  exact trimmed_nonbranch (u := base D₀ t) hd
    (t := t) (fun _ h ↦ on_tip (fun hk ↦ hk.2 rfl) h)

/-- The test at a different retained branch is unchanged. -/
theorem other_arm [DendriteC2.Tree (prune D₀ t)]
    (hb : base D₀ t ∈ branches (prune D₀ t)) {x : prune D₀ t}
    (hx : x ∈ branches (prune D₀ t)) (hn : x.val ≠ p) : HasArm x ↔ HasArm x.val := by
  have hd : x.val ∈ (dir hn).val := side_self hn
  have hk : Keep D₀ (dir hn) := by
    by_contra h
    exact trimmed_nonbranch (u := base D₀ t) hd (t := t) (fun _ he ↦ on_tip h he) hx
  exact retained_arm hd (hk.subset t) hb

/-- An injection cannot preserve a two-valued test on a finite invariant
set except for a single value of the image. -/
theorem no_single_change {Y : Type*} {F : Set Y} (hf : F.Finite) {f : Y → Y}
    (hi : Injective f) (hm : MapsTo f F F) {p : Y} (hp : p ∈ F) (P : Y → Prop)
    (hs : ∀ x ∈ F, f x ≠ p → (P x ↔ P (f x)))
    (hc : ∀ x ∈ F, f x = p → (P x ↔ ¬ P p)) : False := by
  let S := {x ∈ F | P x ↔ P p}
  have hn (x : Y) (hx : x ∈ S) : f x ≠ p := by
    intro h
    exact iff_not_self (hx.2.symm.trans (hc x hx.1 h))
  have hms : MapsTo f S S := fun x hx ↦
    ⟨hm hx.1, (hs x hx.1 (hn x hx)).symm.trans hx.2⟩
  have hb := ((hf.subset (show S ⊆ F from fun _ hx ↦ hx.1)).injOn_iff_bijOn_of_mapsTo hms).mp
    hi.injOn
  obtain ⟨x, hx, he⟩ := hb.surjOn (show p ∈ S from ⟨hp, Iff.rfl⟩)
  exact hn x hx he

/-- A change of the simple-arm test at the base rules out a homeomorphism. -/
theorem no_homeomorph [DendriteC2.Tree (prune D₀ t)]
    (hb : base D₀ t ∈ branches (prune D₀ t)) (hc : HasArm (base D₀ t) ↔ ¬ HasArm p)
    {F : Set X} (hf : F.Finite) (hs : F ⊆ branches X)
    (hinv : Invariant (branches X) F) (hp : p ∈ F) : ¬ Nonempty (X ≃ₜ prune D₀ t) := by
  rintro ⟨e⟩
  let f := Subtype.val ∘ e
  have hfc : Continuous f := continuous_subtypeVal.comp e.continuous
  have hfi : Injective f := Subtype.val_injective.comp e.injective
  have hfm := hinv f hfc hfi fun _ hx ↦ branch_embedding hfc hfi hx
  apply no_single_change hf hfi hfm hp HasArm
  · intro x hx hn
    exact (hasArm_homeomorph e _).symm.trans (other_arm hb
      ((branch_homeomorph e _).mpr (hs hx)) hn)
  intro x _ he
  have h : e x = base D₀ t := Subtype.ext he
  rw [← hasArm_homeomorph e x, h]
  exact hc

end TopologyByExample.DendriteArms
