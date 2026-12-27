/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.HomotopyGroup
public import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# Countability of homotopy groups of open sets

For maps from a compact space to an open subset of a real topological vector
space, a sufficiently close map can be joined to the given one by straight
segments. This works relative to any set of agreement. In second countable spaces
it puts a countable bound on the number of relative homotopy classes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace Function
open scoped unitInterval Topology

namespace TopologyByExample

namespace OpenHomotopy

variable {K E : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [ContinuousAdd E]
    [ContinuousSMul ℝ E] {U : Set E}

/-- Nearby maps into an open set are homotopic relative to their set of agreement. -/
theorem neighbourhood (hU : IsOpen U) (f : C(K, U)) :
    ∃ V : Set C(K, U), IsOpen V ∧ f ∈ V ∧
      ∀ g ∈ V, ∀ S : Set K, EqOn f g S → f.HomotopicRel g S := by
  let F (p : C(K, U) × I × K) :=
    (1 - p.2.1.val) • (f p.2.2).val + p.2.1.val • (p.1 p.2.2).val
  have hF : Continuous F := by unfold F; fun_prop
  have hs : ({f} : Set C(K, U)) ×ˢ (univ : Set (I × K)) ⊆ F ⁻¹' U := by
    rintro ⟨g, t, x⟩ ⟨rfl : g = f, -⟩
    simpa only [mem_preimage, F, ← add_smul, sub_add_cancel, one_smul] using (g x).property
  obtain ⟨V, W, hv, -, hfv, hw, ht⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ (hU.preimage hF) hs
  refine ⟨V, hv, hfv (mem_singleton f), fun g hg S hS ↦ ?_⟩
  exact ⟨{
    toFun := fun p ↦ ⟨F (g, p), ht ⟨hg, hw (mem_univ _)⟩⟩
    continuous_toFun := (hF.comp (continuous_const.prodMk continuous_id)).subtype_mk _
    map_zero_left := fun x ↦ Subtype.ext (by simp [F])
    map_one_left := fun x ↦ Subtype.ext (by simp [F])
    prop' := fun t x hx ↦ Subtype.ext (show F (g, t, x) = (f x).val by
      simp only [F, hS hx, ← add_smul, sub_add_cancel, one_smul])
  }⟩

variable [SecondCountableTopology E]

/-- Countability of any invariant of such maps depending only on the relative
homotopy class, when the maps agree on the specified subset. -/
theorem countable_of_homotopicRel [SecondCountableTopology K]
    (hU : IsOpen U) {S : Set K} {A : Set C(K, U)}
    (he : ∀ f g : A, EqOn f.val g.val S)
    {D : Type*} (q : A → D) (hq : Surjective q)
    (hh : ∀ f g : A, f.val.HomotopicRel g.val S → q f = q g) : Countable D := by
  obtain ⟨B, hb, hd⟩ := TopologicalSpace.exists_countable_dense A
  have := hb.to_subtype
  suffices Surjective (fun f : B ↦ q f.val) from this.countable
  intro d
  obtain ⟨f, rfl⟩ := hq d
  obtain ⟨V, hv, hf, h⟩ := neighbourhood hU f.val
  obtain ⟨g, hg', hg⟩ := hd.inter_open_nonempty _ (hv.preimage continuous_subtypeVal) ⟨f, hf⟩
  exact ⟨⟨g, hg⟩, (hh f g (h g.val hg' S (he f g))).symm⟩

/-- All homotopy groups of an open set in a second countable real
topological vector space are countable. The cube may have countably many axes. -/
theorem countable_homotopyGroup (hU : IsOpen U) (x : U) (N : Type*) [Countable N] :
    Countable (HomotopyGroup N U x) := by
  exact countable_of_homotopicRel hU (A := GenLoop N U x) (S := Cube.boundary N)
    (fun f g y hy ↦ (f.property y hy).trans (g.property y hy).symm)
    (Quotient.mk (GenLoop.Homotopic.setoid N x)) Quotient.mk_surjective
    (fun _ _ h ↦ Quotient.sound h)

/-- In particular this holds for the ordinary fundamental group. -/
theorem countable_fundamentalGroup (hU : IsOpen U) (x : U) :
    Countable (FundamentalGroup U x) := by
  have := countable_homotopyGroup hU x (Fin 1)
  exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).surjective.countable

end OpenHomotopy

end TopologyByExample
