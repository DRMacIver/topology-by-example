/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportCopies
public import TopologyByExample.Theorems.SparseCubeModel
public import TopologyByExample.Theorems.SierpinskiRationals
import Mathlib.Topology.Metrizable.Urysohn

/-!
# The rationals as the finite subsets of the marked coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.RankedSupports

namespace Copies

/-- The possible restrictions to the marked coordinates. -/
abbrev Trace := {y : strip → Bool // {i | y i = true}.Finite}

/-- Zero trace, used to clear the marked coordinates. -/
def blank : Trace := ⟨fun _ ↦ false, by simp⟩

instance : Nonempty Trace := ⟨blank⟩

instance : Countable Trace := by
  classical
  let f : Trace → Finset strip := fun y ↦ y.property.toFinset
  have hi : Injective f := by
    intro x y he
    refine Subtype.ext (funext fun d ↦ Bool.eq_iff_iff.mpr ?_)
    simpa only [f, Finite.mem_toFinset, mem_ofPred_eq] using
      (show d ∈ f x ↔ d ∈ f y from he ▸ Iff.rfl)
  exact hi.countable

private def model : SparseCube.Model Trace strip Bool where
  f := Subtype.val
  embedding := IsEmbedding.subtypeVal
  small x := x.property.countable.mono fun _ hd ↦ Bool.eq_true_of_not_eq_false hd
  finite y hy := by
    have hf : {d | y d = true}.Finite :=
      hy.subset fun _ hd ↦ (show _ = true from hd).trans_ne (by decide : true ≠ false)
    exact ⟨⟨y, hf⟩, rfl⟩

/-- Every nonempty basic set leaves infinitely many bits free. -/
theorem no_isolated (x : Trace) : ¬IsOpen ({x} : Set Trace) := by
  intro ho
  obtain ⟨F, hf⟩ := model.free ho (singleton_nonempty _)
  obtain ⟨d, hd⟩ := F.finite_toSet.exists_notMem
  obtain ⟨y, hy, he⟩ := hf d hd (!model.f x d)
  rw [mem_singleton_iff.mp hy] at he
  exact (Bool.not_eq_self _).mp he.symm

/-- The finite traces form a countable metrizable space with no isolated points. -/
theorem rational : Nonempty (Trace ≃ₜ ℚ) := by
  have : Countable strip := (countable_range mark).to_subtype
  have : SecondCountableTopology Bool := inferInstance
  have : SecondCountableTopology (strip → Bool) := inferInstance
  have : SecondCountableTopology Trace := model.embedding.isInducing.secondCountableTopology
  have : MetrizableSpace Trace := metrizableSpace_of_t3_secondCountable Trace
  exact SierpinskiRationals.nonempty_homeomorph_rat no_isolated

end Copies

end TopologyByExample.RankedSupports
