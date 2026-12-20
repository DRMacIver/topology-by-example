/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeCutPoint
public import TopologyByExample.Theorems.PolishSpacesAtlasBase
import Mathlib.Topology.Separation.Connected

/-!
# Doubling away from a dispersion point

Two copies of a space with a dispersion point are glued away from that point.
For a rigid space use different points, so that interchanging the two sides would
require a forbidden self-homeomorphism. Otherwise use the same point, allowing the
interchange. In either case the two dispersion points together suffice, but the
space is no longer biconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

universe u

namespace TopologyByExample

namespace DispersionDouble

variable {X : Type u} [TopologicalSpace X]

/-- Two gluing points away from a dispersion point, distinct exactly in the rigid case. -/
def Admissible (a b : X) : Prop :=
  (∃ p : X, IsTotallyDisconnected ({p}ᶜ : Set X) ∧ a ≠ p ∧ b ≠ p) ∧
    (a ≠ b ↔ RigidSpace X)

theorem exists_admissible [T1Space X] [HasDispersionPoint X] [Nontrivial X] :
    ∃ z : X × X, Admissible z.1 z.2 := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  obtain ⟨a, ha⟩ := exists_ne p
  by_cases h : RigidSpace X
  · let : Infinite X := PreconnectedSpace.infinite
    obtain ⟨b, hb⟩ := ((finite_singleton p).insert a).exists_notMem
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hb
    exact ⟨(a, b), ⟨p, hp, ha, hb.2⟩, iff_of_true (Ne.symm hb.1) h⟩
  · exact ⟨(a, a), ⟨p, hp, ha, ha⟩, iff_of_false (not_not.mpr rfl) h⟩

open Classical in
/-- Keep the original space outside the hypotheses for doubling. -/
def bundle (X : Type u) [TopologicalSpace X] : Σ Y : Type u, TopologicalSpace Y :=
  if h : T1Space X ∧ HasDispersionPoint X ∧ Nontrivial X then
    let := h.1
    let := h.2.1
    let := h.2.2
    let z := (exists_admissible (X := X)).choose
    ⟨WedgeAt X X z.1 z.2, inferInstance⟩
  else ⟨X, inferInstance⟩

end DispersionDouble

/-- Two copies identified at points other than their dispersion points. -/
def DispersionDouble (X : Type u) [TopologicalSpace X] : Type u :=
  (DispersionDouble.bundle X).1

namespace DispersionDouble

instance (X : Type u) [TopologicalSpace X] : TopologicalSpace (DispersionDouble X) :=
  (bundle X).2

variable {X : Type u} [TopologicalSpace X] [T1Space X] [HasDispersionPoint X]

/-- It suffices to check a property on every admissible choice of gluing points. -/
theorem transfer (P : ∀ Y : Type u, [TopologicalSpace Y] → Prop) (hn : ¬Subsingleton X)
    (h : ∀ a b : X, Admissible a b → P (WedgeAt X X a b)) : P (DispersionDouble X) := by
  let : Nontrivial X := not_subsingleton_iff_nontrivial.mp hn
  change @P (bundle X).1 (bundle X).2
  have he := exists_admissible (X := X)
  rw [bundle, dite_eq_left (show T1Space X ∧ HasDispersionPoint X ∧ Nontrivial X from
    ⟨inferInstance, inferInstance, inferInstance⟩)]
  exact h _ _ he.choose_spec

/-- The double is completely metrizable if the original space is. -/
theorem completelyMetrizable [IsCompletelyMetrizableSpace X] (hn : ¬Subsingleton X) :
    IsCompletelyMetrizableSpace (DispersionDouble X) :=
  transfer IsCompletelyMetrizableSpace hn fun _ _ _ ↦
    (WedgeAt.isCompletelyMetrizableSpace_iff isClosed_singleton isClosed_singleton).2
      ⟨inferInstance, inferInstance⟩

/-- The gluing point cuts the double. -/
theorem cut (hn : ¬Subsingleton X) : HasCutPoint (DispersionDouble X) := by
  let : Nontrivial X := not_subsingleton_iff_nontrivial.mp hn
  refine transfer HasCutPoint hn fun a b _ ↦ ?_
  exact { toPreconnectedSpace := WedgeAt.preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩
          exists_point := ⟨.glue, WedgeAt.not_isPreconnected_compl_glue
            isClosed_singleton isClosed_singleton⟩ }

/-- Punctiformity is preserved. -/
theorem punctiform [PunctiformSpace X] (hn : ¬Subsingleton X) :
    PunctiformSpace (DispersionDouble X) :=
  transfer PunctiformSpace hn fun _ _ _ ↦
    PolishSpaces.wedgeAt_punctiform_iff.2 ⟨inferInstance, inferInstance⟩

/-- Countable dispersion is preserved. -/
theorem countableDispersion [HasCountableDispersionSet X] (hn : ¬Subsingleton X) :
    HasCountableDispersionSet (DispersionDouble X) :=
  transfer HasCountableDispersionSet hn fun _ _ _ ↦
    (PolishSpaces.wedgeAt_hasCountableDispersionSet_iff isClosed_singleton
      isClosed_singleton).2 ⟨inferInstance, inferInstance⟩

/-- The fixed-point property is preserved. -/
theorem fixedPoint [FixedPointProperty X] (hn : ¬Subsingleton X) :
    FixedPointProperty (DispersionDouble X) :=
  transfer FixedPointProperty hn fun _ _ _ ↦
    PolishSpaces.wedgeAt_fixedPointProperty_iff.2 ⟨inferInstance, inferInstance⟩

/-- In the symmetric case, interchanging the two summands moves points. -/
theorem not_rigid (hn : ¬Subsingleton X) (hr : ¬RigidSpace X) :
    ¬RigidSpace (DispersionDouble X) := by
  let : Nontrivial X := not_subsingleton_iff_nontrivial.mp hn
  refine transfer (fun Y ↦ ¬RigidSpace Y) hn fun a b h ↦ ?_
  obtain rfl := not_ne_iff.mp (mt h.2.mp hr)
  obtain ⟨x, hx⟩ := exists_ne a
  intro hR
  have he := hR.out WedgeAt.swapHomeomorph
  have := DFunLike.congr_fun he (.left ⟨x, hx⟩)
  contradiction

end DispersionDouble

end TopologyByExample
