/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Characterization
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55

/-!
# The transitive weak-ball question and the reflexive rotation problem

The statement of TBE-OP-4950 is equivalent to an affirmative answer to
Mazur's rotation problem for separable reflexive real Banach spaces.
The equivalence leaves both universal statements undecided.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace
open TopologyByExample.Banach TopologyByExample.Banach.Rotation
open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.Solutions.TbeOp2409
open scoped TopologyByExample.Banach.Oscillation.Strong

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4950

/-- The reflexive case of Mazur's rotation problem. -/
def ReflexiveRotation : Prop :=
  ∀ (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V] [SeparableSpace V],
    IsReflexive V → SphereTransitive V → InnerProductSpaceable V

variable (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Identify the two presentations of the full group with pointwise convergence. -/
def fullGroup : (V ≃ₗᵢ[ℝ] V) ≃ₜ LinIsoOp V := IsoSOT.isoSOTHomeomorph V

theorem reflexiveRotation_of_extension
    (h : MegrelishviliTransitiveReflexiveSphereMaximalCompactificationWeakBall) :
    ReflexiveRotation := by
  intro E _ _ _ hr ht
  apply (sphereExtension_iff ht hr).mp
  have hb : IsReflexiveBanach E := ⟨hr.completeSpace, isReflexive_iff_forall_exists.mp hr⟩
  have hs := h E hb inferInstance (E ≃ₗᵢ[ℝ] E) (fullGroup E)
    inferInstance (fun _ ↦ rfl) (fun _ _ _ ↦ rfl)
  have hact : ∀ x y : Sphere E, ∃ g : E ≃ₗᵢ[ℝ] E, Rotation.rotate g x = y := by
    intro x y
    obtain ⟨g, hg⟩ := ht x.val y.val x.property y.property
    exact ⟨g, Subtype.ext hg⟩
  exact fun f hf ↦ hs hact f hf

theorem extension_of_reflexiveRotation (h : ReflexiveRotation) :
    MegrelishviliTransitiveReflexiveSphereMaximalCompactificationWeakBall := by
  intro E _ _ hb _ G _ _ e _ h₁ _
  dsimp only
  intro ht f hf
  let k := e.trans (fullGroup E).symm
  have ht' : SphereTransitive E := by
    intro x y hx hy
    obtain ⟨g, hg⟩ := ht ⟨x, hx⟩ ⟨y, hy⟩
    exact ⟨k g, congrArg Subtype.val hg⟩
  apply sphereExtension_of_innerProductSpaceable (h E
    (isReflexive_iff_forall_exists.mpr hb.2) ht') f
  refine ⟨hf.1, hf.2.1, fun ε hε ↦ ?_⟩
  obtain ⟨U, ho, hu, he⟩ := hf.2.2 ε hε
  refine ⟨k '' U, k.isOpenMap U ho, ⟨1, hu, DFunLike.ext _ _ (h₁)⟩, ?_⟩
  rintro _ ⟨g, hg, rfl⟩ x
  exact he g hg x

/-- Equivalence of the two universal statements in ZFC. -/
theorem iff_reflexiveRotation :
    MegrelishviliTransitiveReflexiveSphereMaximalCompactificationWeakBall ↔
      ReflexiveRotation :=
  ⟨reflexiveRotation_of_extension, extension_of_reflexiveRotation⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4950
