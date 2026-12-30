/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanLuzin.Tuples
public import TopologyByExample.Theorems.BooleanTrace.Single
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.NhdsWithin

/-!
# Hereditary Rothberger selection from ordinary open sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BooleanLuzin

open BooleanTrace LuzinPair

variable {A Y : Type} [TopologicalSpace A] [TopologicalSpace Y] {e : Y → A}

/-- Each neighbourhood has an ordinary open set mapping back inside
it and whose closure contains the specified point's image. -/
def HasOpenShadows (e : Y → A) : Prop :=
  ∀ U : Set Y, IsOpen U → ∀ y ∈ U, ∃ V : Set A, IsOpen V ∧ e y ∈ closure V ∧ e ⁻¹' V ⊆ U

/-- Products of ordinary open sets give the same conclusion on finite powers. -/
theorem HasOpenShadows.power (h : HasOpenShadows e) (n : ℕ) :
    HasOpenShadows (fun t : Fin n → Y ↦ e ∘ t) := by
  intro U hu t ht
  obtain ⟨W, hw, hs⟩ := isOpen_pi_iff'.mp hu t ht
  choose V hv hm he using fun i ↦ h _ (hw i).1 _ (hw i).2
  exact ⟨univ.pi V, isOpen_set_pi finite_univ (fun i _ ↦ hv i),
    mem_closure_pi.mpr (fun i _ ↦ hm i), fun _ hy ↦ hs fun i hi ↦ he i (hy i hi)⟩

private theorem choose_dense [SecondCountableTopology A] (h : HasOpenShadows e)
    {I : ℕ → Type} [∀ k, Nonempty (I k)] (U : ∀ k, I k → Set Y)
    (ho : ∀ k i, IsOpen (U k i)) :
    ∃ (f : ∀ k, I k) (V : Set A), IsOpen V ∧
      (∀ y, (∀ k, ∃ i, y ∈ U k i) → e y ∈ closure V) ∧
      ∀ y, e y ∈ V → ∃ k, y ∈ U k (f k) := by
  classical
  let T := {y | ∀ k, ∃ i, y ∈ U k i}
  by_cases hn : (e '' T).Nonempty
  · have : Nonempty (e '' T) := hn.to_subtype
    obtain ⟨u, hu⟩ := exists_dense_seq (e '' T)
    choose z hz he using fun k ↦ (u k).property
    choose f hf using fun k ↦ show ∃ i, z k ∈ U k i from hz k k
    choose V hv hm hs using fun k ↦ h _ (ho k _) _ (hf k)
    refine ⟨f, ⋃ k, V k, isOpen_iUnion hv, fun y hy ↦ ?_, fun y hy ↦ ?_⟩
    · have sub : range u ⊆ Subtype.val ⁻¹' closure (⋃ k, V k) := by
        rintro _ ⟨k, rfl⟩
        exact closure_mono (subset_iUnion V k) ((he k) ▸ hm k)
      exact closure_minimal sub (isClosed_closure.preimage continuous_subtypeVal)
        (hu ⟨e y, y, hy, rfl⟩)
    obtain ⟨k, hk⟩ := mem_iUnion.mp hy
    exact ⟨k, hs k hk⟩
  exact ⟨fun _ ↦ Classical.arbitrary _, ∅, isOpen_empty,
    fun y hy ↦ (hn ⟨_, y, hy, rfl⟩).elim, fun _ hy ↦ hy.elim⟩

/-- An injective labelling by a generic sequence suffices for hereditary
Rothberger selection in every finite power, provided the neighbourhoods
admit ordinary open sets as above. -/
theorem single_of_generic [SecondCountableTopology A] {x : OmegaOne → A}
    (hx : TailGeneric x) (he : Injective e) (hs : range e ⊆ range x)
    (h : HasOpenShadows e) (n : ℕ) : Single (Fin n → Y) := by
  refine single_power (fun m ↦ ?_) n
  intro I hi U ho
  obtain ⟨f, V, hv, hm, hf⟩ := choose_dense (h.power m) U ho
  obtain ⟨C, hc, hC⟩ := away_of_generic hx he hs (coborder_mem_residual hv.isLocallyClosed)
  refine ⟨f, C, hc, fun t ht ha hu ↦ hf t ?_⟩
  have hmem := hC t ht ha
  rw [coborder_eq_union_closure_compl] at hmem
  exact hmem.resolve_right (not_not.mpr (hm t hu))

end TopologyByExample.BooleanLuzin
