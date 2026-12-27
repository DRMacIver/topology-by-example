/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaLifts

/-!
# Reflecting closures into countable sectors

Iterate the choice of dense lifts. On the limiting coordinate set every
finite open test already occurs at a finite stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X J : Type*} [TopologicalSpace X] {b : A → X}

/-- At the limit the projection of each closure is contained in the
closure of the part supported on the union. -/
theorem reflect_limit {C : ℕ → Set A} (hm : Monotone C) (hc : (⋃ n, C n).Countable)
    {D : Set (sigmaSet b)}
    (h : ∀ n, read (C n) '' D ⊆ closure (read (C n) '' (D ∩ sector b (C (n + 1))))) :
    read (⋃ n, C n) '' closure D ⊆ closure (fill b hc ⁻¹' D) := by
  let E := ⋃ n, C n
  rintro _ ⟨x, hx, rfl⟩
  rw [mem_closure_iff]
  intro U hu hxU
  obtain ⟨F, W, hw, hf⟩ := isOpen_pi_iff.mp hu _ hxU
  have hev : ∀ᶠ n in atTop, ∀ i ∈ F, i.val ∈ C n := by
    apply (Finset.eventually_all _).mpr
    intro i _
    obtain ⟨k, hk⟩ := mem_iUnion.mp i.property
    exact (eventually_ge_atTop k).mono fun _ h' ↦ hm h' hk
  obtain ⟨n, hn⟩ := hev.exists
  let e (i : F) : C n := ⟨i.val.val, hn i.val i.property⟩
  let V := ⋂ i : F, (fun u : C n → X ↦ u (e i)) ⁻¹' W i.val
  have hv : IsOpen V := isOpen_iInter_of_finite fun i ↦
    (hw i.val i.property).1.preimage (continuous_apply (e i))
  have hxV : read (C n) x ∈ V := mem_iInter.mpr fun i ↦ (hw i.val i.property).2
  have hd := image_closure_subset_closure_image (continuous_read (C n)) ⟨x, hx, rfl⟩
  obtain ⟨_, hy, y, ⟨hyD, hyS⟩, rfl⟩ := mem_closure_iff.mp
    (closure_minimal (h n) isClosed_closure hd) V hv hxV
  refine ⟨read E y, hf (fun i hi ↦ mem_iInter.mp hy ⟨i, hi⟩), ?_⟩
  exact show fill b hc (read E y) ∈ D from
    (fill_read hc (sector_mono (subset_iUnion C (n + 1)) hyS)).symm ▸ hyD

/-- One countable sector reflects the closures of countably many sets. -/
theorem reflects [SecondCountableTopology X] [Countable J] (D : J → Set (sigmaSet b))
    {S : Set A} (hs : S.Countable) :
    ∃ E : Set A, ∃ he : E.Countable, S ⊆ E ∧
      ∀ j, read E '' closure (D j) ⊆ closure (fill b he ⁻¹' D j) := by
  let Family := {C : Set A // C.Countable}
  have step (C : Family) : ∃ E : Family, C.val ⊆ E.val ∧
      ∀ j, read C.val '' D j ⊆ closure (read C.val '' (D j ∩ sector b E.val)) := by
    obtain ⟨E, he, hf⟩ := lifts D C.val C.property
    exact ⟨⟨E, he⟩, hf⟩
  choose F hF using step
  let L (n : ℕ) := F^[n] ⟨S, hs⟩
  let C (n : ℕ) := (L n).val
  have hn (n : ℕ) : C (n + 1) = (F (L n)).val :=
    congrArg Subtype.val (Function.iterate_succ_apply' _ _ _)
  have hm : Monotone C := monotone_nat_of_le_succ fun n ↦ by
    rw [hn]
    exact (hF (L n)).1
  refine ⟨_, countable_iUnion (fun n ↦ (L n).property), subset_iUnion C 0,
    fun j ↦ reflect_limit hm _ fun n ↦ ?_⟩
  rw [hn]
  exact (hF (L n)).2 j

end TopologyByExample.HomogeneousSigma
