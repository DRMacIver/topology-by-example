/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanLambda
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# A compact-test obstruction to separable extensions

If a family of pointed open sets, after arbitrary shrinking, still admits
compact tests of countable subfamilies, a separable regular first countable
extension would give a λ-set of size continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraceTests

open Set Cardinal Topology TopologicalSpace PsiPartitions CardinalCharacteristics

/-- After arbitrary shrinking of prescribed neighbourhoods one can select
continuum many indices on which compacta test every countable pattern. -/
def CompactTests (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (J : Type) (p : J → X) (U : J → Set X), (∀ j, IsOpen (U j) ∧ p j ∈ U j) ∧
    ∀ R : J → Set X, (∀ j, IsOpen (R j) ∧ p j ∈ R j) → ∃ a : ℝ → J,
      ∀ T : Set ℝ, T.Countable → ∃ K : Set X, K.Countable ∧ IsCompact K ∧
        (∀ i ∈ T, (K ∩ R (a i)).Nonempty) ∧ (∀ i ∉ T, Disjoint K (U (a i)))

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [RegularSpace Y]

private theorem shrink {e : X → Y} (he : IsEmbedding e)
    {x : X} {U : Set X} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set Y, IsOpen V ∧ e x ∈ V ∧ e ⁻¹' closure V ⊆ U := by
  obtain ⟨W, hw, rfl⟩ := he.isInducing.isOpen_iff.mp hu
  obtain ⟨F, hf, hc, hs⟩ := exists_mem_nhds_isClosed_subset (hw.mem_nhds (x := e x) hx)
  exact ⟨interior F, isOpen_interior, mem_interior_iff_mem_nhds.mpr hf,
    preimage_mono ((closure_minimal interior_subset hc).trans hs)⟩

theorem CompactTests.exists_lambdaSet [FirstCountableTopology Y] [SeparableSpace Y]
    (h : CompactTests X) {e : X → Y} (he : IsEmbedding e) :
    ∃ S : Set Bits, LambdaSet S ∧ #S = 𝔠 := by
  obtain ⟨J, p, U, hu, ht⟩ := h
  choose V ho hp hs using fun j ↦ shrink he (hu j).1 (hu j).2
  obtain ⟨a, ha⟩ := ht (fun j ↦ e ⁻¹' V j) fun j ↦ ⟨(ho j).preimage he.continuous, hp j⟩
  let : Nonempty Y := ⟨e (p (a 0))⟩
  rw [← mk_real]
  refine lambda_of_closures (V := fun i ↦ V (a i)) (fun i ↦ ho _) fun T hc ↦ ?_
  obtain ⟨K, hk, hkc, hi, hn⟩ := ha T hc
  refine ⟨e '' K, hk.image _, hkc.image he.continuous, fun i ↦ ⟨fun h ↦ ?_, ?_⟩⟩
  · obtain ⟨x, hx, hv⟩ := hi i h
    exact ⟨e x, mem_image_of_mem e hx, subset_closure hv⟩
  rintro ⟨_, ⟨x, hx, rfl⟩, hv⟩
  exact Classical.byContradiction fun h ↦ disjoint_left.mp (hn i h) hx (hs (a i) hv)

theorem CompactTests.no_embedding [FirstCountableTopology Y] [SeparableSpace Y]
    (h : CompactTests X) (hc : SmallLambdaLargeD) (e : X → Y) : ¬ IsEmbedding e := by
  intro he
  obtain ⟨S, hs, heq⟩ := h.exists_lambdaSet he
  exact hc.2.not_ge (dominatingNumber_le_continuum.trans (heq.ge.trans (hc.1 _ hs)))

end TopologyByExample.CompactTraceTests
