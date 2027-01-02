/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Groupwise.Product
public import TopologyByExample.Theorems.Transversal.Product.Powers
import TopologyByExample.Theorems.UniverseProperties.ReapingGroupwiseDensity
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Full transversals in powers

On powers of at least two copies the unrestricted dichotomy on the
base is necessary even for the disjoint test. The same holds at
constant points. Give the exact tests when the bound 𝔟 entails
the bound 𝔤 or the base allows cofinite capture on every row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal

variable {I : Type} {X : Type*} [TopologicalSpace X] {x : X}

private theorem constant_pred_lt {p : Prop} {κ : Cardinal} (h : ℵ₀ < κ) :
    #{_i : I | p} < κ ↔ (p → #I < κ) := by
  by_cases hp : p
  · simp [hp]
  simp [hp, aleph0_pos.trans h]

private theorem power_groupwise {p q : Prop} (hp : q → p)
    (hg : #I < boundingNumber → q → #I < groupwiseDensityNumber)
    (hb : #{_i : I | p} < boundingNumber) :
    #{_i : I | q} < groupwiseDensityNumber :=
  (constant_pred_lt aleph0_lt_groupwiseDensityNumber).mpr fun hq ↦
    hg ((constant_pred_lt aleph0_lt_boundingNumber).mp hb (hp hq)) hq

/-- The unrestricted condition on the base is already necessary at
a constant point of a power with at least two coordinates. -/
theorem FullAt.unrestricted_of_power [Nontrivial I] (h : FullAt (fun _ : I ↦ x)) :
    UnrestrictedFullAt x := by
  classical
  intro s hs ht
  obtain ⟨b, hb, -, hbt⟩ := tendsto_of_infinite (hs 0).2.2 (hs 0).2.1
  let i := Classical.arbitrary I
  obtain ⟨j, hj⟩ := exists_ne i
  let e := Homeomorph.piSplitAt i (fun _ ↦ X)
  have hp : FullAt (e (fun _ ↦ x)) := h.restrict e.symm.injective
    (converges_image_iff e.symm.isEmbedding (e.symm_apply_apply _))
  exact hp.unrestricted_of_prod (b := fun n _ ↦ b n)
    (fun _ _ he ↦ hb (congrFun he ⟨j, hj⟩)) (tendsto_pi_nhds.mpr fun _ ↦ hbt) s hs ht

/-- The unrestricted test at constant points of nonempty powers. -/
theorem unrestrictedFullAt_power_iff_of_groupwise [Nonempty I]
    (hg : #I < boundingNumber → ¬AllRowsAt x → #I < groupwiseDensityNumber) :
    UnrestrictedFullAt (fun _ : I ↦ x) ↔ UnrestrictedFullAt x ∧
      (𝓝 x ≠ ⊤ → #I < boundingNumber) := by
  have hp : ¬AllRowsAt x → 𝓝 x ≠ ⊤ := fun h he ↦ h (allRowsAt_of_nhds_top he)
  exact (unrestrictedFullAt_pi_iff_of_groupwise (fun _ : I ↦ x) (power_groupwise hp hg)).trans
    (and_congr (forall_const I) (constant_pred_lt aleph0_lt_boundingNumber))

/-- The disjoint test at a constant point needs the same conditions
as the unrestricted test when there are at least two coordinates. -/
theorem fullAt_power_iff_of_groupwise [Nontrivial I]
    (hg : #I < boundingNumber → ¬AllRowsAt x → #I < groupwiseDensityNumber) :
    FullAt (fun _ : I ↦ x) ↔ UnrestrictedFullAt x ∧
      (𝓝 x ≠ ⊤ → #I < boundingNumber) := by
  refine ⟨fun h ↦ ⟨h.unrestricted_of_power, ?_⟩,
    fun h ↦ ((unrestrictedFullAt_power_iff_of_groupwise hg).mpr h).fullAt⟩
  exact (constant_pred_lt aleph0_lt_boundingNumber).mp
    (lt_of_not_ge fun hn ↦ (Grid.failure_pi_at (fun _ : I ↦ x) hn).1 h)

/-- The unrestricted power criterion for a nonempty index set. -/
theorem unrestrictedFull_power_iff_of_groupwise [Nonempty I]
    (hg : #I < boundingNumber → (¬∀ x : X, AllRowsAt x) → #I < groupwiseDensityNumber) :
    UnrestrictedFullTransversalDichotomy (I → X) ↔
      UnrestrictedFullTransversalDichotomy X ∧
      (NontrivialTopology X → #I < boundingNumber) := by
  rcases isEmpty_or_nonempty X with he | he
  · exact ⟨fun _ ↦ ⟨⟨fun x ↦ isEmptyElim x⟩,
      fun ht ↦ (not_nontrivial_iff.mpr inferInstance ht).elim⟩,
      fun _ ↦ ⟨fun x ↦ isEmptyElim (x (Classical.arbitrary I))⟩⟩
  have hp : (¬∀ x : X, AllRowsAt x) → NontrivialTopology X :=
    fun h ↦ not_indiscrete_iff.mp fun _ ↦ h fun _ ↦
      allRowsAt_of_nhds_top (IndiscreteTopology.nhds_eq _)
  exact (unrestrictedFull_pi_iff_of_groupwise (Y := fun _ : I ↦ X)
    (power_groupwise hp hg)).trans
    (and_congr (forall_const I) (constant_pred_lt aleph0_lt_boundingNumber))

/-- In powers with at least two coordinates the ordinary and
unrestricted tests have the same criterion. -/
theorem full_power_iff_of_groupwise [Nontrivial I]
    (hg : #I < boundingNumber → (¬∀ x : X, AllRowsAt x) → #I < groupwiseDensityNumber) :
    FullTransversalDichotomy (I → X) ↔
      UnrestrictedFullTransversalDichotomy X ∧
      (NontrivialTopology X → #I < boundingNumber) := by
  refine ⟨fun h ↦ ⟨h.unrestricted_of_power, ?_⟩,
    fun h ↦ ((unrestrictedFull_power_iff_of_groupwise hg).mpr h).full⟩
  rcases isEmpty_or_nonempty X with he | he
  · exact fun ht ↦ (not_nontrivial_iff.mpr inferInstance ht).elim
  exact (constant_pred_lt aleph0_lt_boundingNumber).mp
    (lt_of_not_ge fun hn ↦ (Grid.failure_pi (Y := fun _ : I ↦ X) hn).1 h)

/-- Below both 𝔟 and 𝔤 the base alone determines the answer. -/
theorem full_power_iff_below_groupwise [Nontrivial I]
    (hb : #I < boundingNumber) (hg : #I < groupwiseDensityNumber) :
    FullTransversalDichotomy (I → X) ↔ UnrestrictedFullTransversalDichotomy X :=
  (full_power_iff_of_groupwise (X := X) fun _ _ ↦ hg).trans (and_iff_left fun _ ↦ hb)

end TopologyByExample.Alpha
