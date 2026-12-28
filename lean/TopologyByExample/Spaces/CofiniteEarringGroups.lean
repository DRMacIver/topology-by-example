/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle004
public import TopologyByExample.Spaces.ThreeColourDelta
public import TopologyByExample.Theorems.RigidCountableHomotopy

/-!
# Point closures and loops for cofinite bouquets

The coarsening retains finite point closures and the fundamental groups
of the shrinking bouquet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.CofiniteEarring

open FiniteCircleEarring.Space

private def below (x : Space) : Set Space :=
  match x.val with
  | hub | tip _ => {x}
  | left n | right n => {x, ⟨hub⟩, ⟨tip n⟩}

private theorem finite_below (x : Space) : (below x).Finite := by
  rcases x with ⟨_ | _ | _ | _⟩ <;> simp [below]

private theorem closure_subset_below (x : Space) : closure {x} ⊆ below x := by
  have hm : x ∈ below x := by
    rcases x with ⟨_ | _ | _ | _⟩ <;> simp [below]
  refine closure_minimal (singleton_subset_iff.mpr hm) (isOpen_compl_iff.mp ?_)
  refine ⟨⟨fun n h ↦ ?_, fun _ ↦ ?_⟩, fun _ ↦ ?_⟩
  · rcases x with ⟨_ | m | m | m⟩ <;>
      simp [below] at h ⊢ <;> grind
  · rw [← preimage_compl, compl_compl]
    exact (finite_below x).preimage (show Function.Injective Space.mk from
      fun _ _ h ↦ congrArg Space.val h).injOn
  · rw [compl_compl]
    exact finite_below x

theorem t0Space : T0Space Space := by
  apply (t0Space_iff_or_notMem_closure _).mpr
  intro x y h
  by_contra! hh
  have h₁ := closure_subset_below y hh.1
  have h₂ := closure_subset_below x hh.2
  rcases x with ⟨_ | _ | _ | _⟩ <;> rcases y with ⟨_ | _ | _ | _⟩ <;>
    simp [below] at h h₁ h₂ <;> contradiction

theorem deltaSet : DeltaSetSpace Space :=
  DeltaSetSpace.of_countable_finite_closures fun x ↦
    (finite_below x).subset (closure_subset_below x)

private def shrink : C(FiniteCircleEarring.Space, Space) where
  toFun := Space.mk
  continuous_toFun := continuous_def.mpr fun _ h ↦ h.1

/-- The topology of the original bouquet is finer. -/
theorem original_deltaSet : DeltaSetSpace FiniteCircleEarring.Space :=
  DeltaSetSpace.of_injective shrink.continuous (fun _ _ h ↦ congrArg Space.val h) deltaSet

/-- The interval and square are locally path connected, so both loops and
homotopies lift to the finer topology. -/
private theorem bijective (x : FiniteCircleEarring.Space) :
    Function.Bijective (FundamentalGroup.map shrink x) := by
  have : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  constructor
  · rintro ⟨p⟩ ⟨q⟩
    refine Quotient.inductionOn₂ p q fun s t h ↦ ?_
    have he : (s.map shrink.continuous).Homotopic (t.map shrink.continuous) :=
      Quotient.exact (congrArg CategoryTheory.End.asHom h)
    obtain ⟨H⟩ := he
    have hs : s.Homotopic t := ⟨{
      toFun := fun z ↦ (H z).val
      continuous_toFun := lift H.toContinuousMap
      map_zero_left := fun z ↦ congrArg Space.val (H.apply_zero z)
      map_one_left := fun z ↦ congrArg Space.val (H.apply_one z)
      prop' := fun z u hu ↦ congrArg Space.val (H.prop' z u hu)
    }⟩
    exact congrArg CategoryTheory.End.of (Quotient.sound hs)
  rintro ⟨p⟩
  refine Quotient.inductionOn p fun s ↦ ?_
  let t : Path x x := {
    toFun := fun z ↦ (s z).val
    continuous_toFun := lift s.toContinuousMap
    source' := congrArg Space.val s.source
    target' := congrArg Space.val s.target
  }
  exact ⟨FundamentalGroup.fromPath ⟦t⟧, rfl⟩

theorem not_fg : ¬FinitelyGeneratedFundamentalGroupSpace Space := by
  intro h
  apply FiniteCircleEarring.not_fg
  refine ⟨fun x ↦ ?_⟩
  have := h.out (shrink x)
  let e := MulEquiv.ofBijective _ (bijective x)
  exact Group.fg_of_surjective (f := e.symm.toMonoidHom) e.symm.surjective

end TopologyByExample.CofiniteEarring
