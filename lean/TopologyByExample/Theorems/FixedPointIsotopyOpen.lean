/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopySpace
public import TopologyByExample.Theorems.FixedPointAvoidance
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# Open and dense conditions on coincidence sets

Compactness makes it an open condition on an isotopy that the endpoint
coincide with a given map only in a prescribed open region. When the
complement admits arbitrarily small perturbations avoiding any prescribed
map, the condition is also dense.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {X : Type*} [MetricSpace X] {f : X → X}

/-- The points where the endpoint of the isotopy agrees with the given map. -/
@[expose] def Isotopy.coincidences (F : Isotopy X) (f : X → X) : Set X :=
  {x | F.map 1 x = f x}

variable [CompactSpace X]

theorem Isotopy.isCompact_coincidences (F : Isotopy X) (hf : Continuous f) :
    IsCompact (F.coincidences f) :=
  (isClosed_eq (F.map 1).continuous hf).isCompact

theorem Isotopy.isOpen_coincidences_subset (hf : Continuous f) {U : Set X} (hU : IsOpen U) :
    IsOpen {F : Isotopy X | F.coincidences f ⊆ U} := by
  let P := {p : Isotopy X × X | p.2 ∉ U ∧ p.1.map 1 p.2 = f p.2}
  have hc : Continuous (fun p : Isotopy X × X ↦ p.1.map 1 p.2) :=
    (isometry_evaluations.continuous.comp continuous_fst).fst.eval
      (continuous_const.prodMk continuous_snd)
  have hP : IsClosed P :=
    (hU.isClosed_compl.preimage continuous_snd).inter (isClosed_eq hc (hf.comp continuous_snd))
  have he : {F : Isotopy X | F.coincidences f ⊆ U} = (Prod.fst '' P)ᶜ := by
    ext F
    constructor
    · rintro h ⟨⟨G, x⟩, ⟨hx, he⟩, rfl⟩
      exact hx (h he)
    · intro h x hx
      by_contra hn
      exact h ⟨(F, x), ⟨hn, hx⟩, rfl⟩
  rw [he]
  exact (isClosedMap_fst_of_compactSpace _ hP).isOpen_compl

/-- An avoidable set can be cleared by a small correction of any isotopy. -/
theorem IsotopyAvoidable.dense {K : Set X} (hK : IsotopyAvoidable K) (hf : Continuous f) :
    Dense {F : Isotopy X | ∀ x ∈ K, F.map 1 x ≠ f x} := by
  refine Metric.dense_iff.mpr fun F ε hε ↦ ?_
  obtain ⟨δ, hδ, hnear⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous F.continuous) ε hε
  obtain ⟨H, -, hd, hm⟩ := hK isOpen_univ (subset_univ _) ((F.map 1).symm.continuous.comp hf)
    (lt_min hδ hε)
  refine ⟨H.trans F, mem_ball.mpr ((Isotopy.dist_lt_iff hε).mpr ⟨fun t x ↦ ?_, fun t x ↦ ?_⟩),
    fun x hx he ↦ hm x hx ((F.map 1).eq_symm_apply.mpr he)⟩
  · apply hnear (a := (t, H.map t x)) (b := (t, x))
    rw [Prod.dist_eq, dist_self]
    exact max_lt hδ (lt_min_iff.mp (hd t x)).1
  · let y := (F.map t).symm x
    change dist ((H.map t).symm y) y < ε
    rw [dist_comm]
    simpa only [Homeomorph.apply_symm_apply] using (lt_min_iff.mp (hd t ((H.map t).symm y))).2

end TopologyByExample.FixedPointIndex
