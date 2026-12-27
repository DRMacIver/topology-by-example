/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaStripTopology
public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaStripSeparation
import TopologyByExample.Theorems.CylinderNoncuts
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.ComplexDynamics.RealJuliaBand

/-!
# Exactly which points cut the real Julia graph

Deleting a point of positive height leaves a dense family of
intervals attached to the base. Deleting a singly coded point at
the base cannot separate the quotient either. At exactly the
double points a precritical curve separates the strip.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.RealJuliaStrip

variable {L : ℝ} (hL : 0 < L)

/-- The real coordinate in the strip represents the full complex
Julia point on this ray. -/
theorem ofReal_coordinates (t : I) (s : ℕ → Bool) :
    ((coordinates hL (t, s)).val.2 : ℂ) = realJuliaPoint (parameter hL t) s := by
  let b := parameter hL t
  have hz := (filledJuliaSet_subset_realJuliaBand b.property (realJuliaPoint_spec b s).1).1
  exact Complex.ext rfl (by rw [Complex.ofReal_im, hz])

/-- With no visit to zero a point in the interval fibre has a
unique label, so deleting it cannot disconnect the strip. -/
theorem isPreconnected_compl_base_of_ne_zero {s : ℕ → Bool}
    (hs : ∀ n, (quadraticMap (parameter hL 0).val)^[n]
      (realJuliaPoint (parameter hL 0) s) ≠ 0) :
    IsPreconnected ({coordinates hL (0, s)}ᶜ : Set (realJuliaStrip L)) := by
  have := contractibleSpace hL
  apply (isMappingCylinder hL).isPreconnected_compl_base
  intro b hb
  have he : realJuliaPoint (parameter hL 0) s = realJuliaPoint (parameter hL 0) b := by
    rw [← ofReal_coordinates, ← ofReal_coordinates, hb]
  funext n
  by_contra hn
  exact hs n (realJuliaPoint_eq_iff.mp he n (Ne.symm hn))

/-- Removal disconnects the strip precisely at pairs representing
orbits which eventually hit zero. -/
theorem not_isPreconnected_compl_iff (hL : 0 < L) (p : realJuliaStrip L) :
    ¬IsPreconnected ({p}ᶜ : Set (realJuliaStrip L)) ↔
      ∃ n : ℕ, (quadraticMap p.val.1)^[n] p.val.2 = 0 := by
  refine ⟨?_, fun ⟨_, hn⟩ ↦ not_isPreconnected_compl_of_hits_zero hL hn⟩
  obtain ⟨⟨t, s⟩, rfl⟩ := surjective_coordinates hL p
  intro h
  by_cases ht : t = 0
  · subst t
    by_contra! hn
    apply h
    apply isPreconnected_compl_base_of_ne_zero
    intro n
    rw [← ofReal_coordinates]
    exact hn n
  · have : PerfectSpace (ℕ → Bool) := perfectSpace_pi_of_infinite
    have : ContractibleSpace (cylinderBase (coordinates hL)) :=
      (isMappingCylinder hL).contractibleSpace_iff.mp (contractibleSpace hL)
    exact (h ((isMappingCylinder hL).isPreconnected_compl_positive ht)).elim

/-- A point on the base cuts the graph exactly when there is a
second sign code for it. -/
theorem cut_iff_double_label (s : ℕ → Bool) :
    ¬IsPreconnected ({coordinates hL (0, s)}ᶜ : Set (realJuliaStrip L)) ↔
      ∃! u, s ≠ u ∧ coordinates hL (0, s) = coordinates hL (0, u) := by
  rw [not_isPreconnected_compl_iff hL, ofReal_coordinates]
  refine (existsUnique_other_realJuliaCode_iff (parameter hL 0) s).symm.trans ?_
  apply existsUnique_congr
  intro u
  apply and_congr_right
  intro _
  constructor
  · intro he
    exact Subtype.ext (Prod.ext rfl (congrArg Complex.re he))
  · intro he
    rw [← ofReal_coordinates, ← ofReal_coordinates, he]

end TopologyByExample.RealJuliaStrip
