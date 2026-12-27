/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerBasis
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Finite support and countable tightness

The constant function at a high value is approximated by functions
which take that value on finitely many coordinates only.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace

variable {I A : Type} [LinearOrder A]

theorem first [Countable I] : FirstCountableTopology (Space I A) :=
  ⟨fun x ↦ (cylinders x).isCountablyGenerated⟩

theorem tight [Countable I] : CountablyTightSpace (Space I A) := by
  let _ := first (I := I) (A := A)
  exact CompactHausdorff.sequential_countablyTight

theorem countable_of_tight [Nontrivial A] (h : CountablyTightSpace (Space I A)) :
    Countable I := by
  classical
  let _ := nontrivial (A := A)
  obtain ⟨a, b, hab⟩ := exists_pair_lt (WithUpperSet A)
  let S (x : Space I A) := {i | b ≤ x i}
  let T := {x : Space I A | (S x).Finite}
  have hx : (fun _ ↦ b) ∈ closure T := by
    refine mem_closure_iff.mpr fun U ho hx ↦ ?_
    obtain ⟨F, hs⟩ := small (ho.mem_nhds hx)
    let y (i : I) := if i ∈ F then b else a
    refine ⟨y, hs fun i hi ↦ ?_, F.finite_toSet.subset ?_⟩
    · simp [y, hi]
    intro i hi
    by_contra hn
    change i ∉ F at hn
    exact hab.not_ge (by simpa [S, y, hn] using hi)
  obtain ⟨C, hC, hc, hy⟩ := h.out T _ hx
  apply countable_univ_iff.mp
  refine (hc.biUnion (t := fun x _ ↦ S x)
    (fun x hx ↦ (show (S x).Finite from hC hx).countable)).mono fun i _ ↦ ?_
  obtain ⟨y, hi, hy⟩ := mem_closure_iff.mp hy _ (coordinate i b) le_rfl
  exact mem_iUnion₂.mpr ⟨y, hy, hi⟩

theorem tight_iff [Nontrivial A] :
    CountablyTightSpace (Space I A) ↔ Countable I :=
  ⟨countable_of_tight, fun _ ↦ tight⟩

theorem first_iff [Nontrivial A] :
    FirstCountableTopology (Space I A) ↔ Countable I :=
  ⟨fun _ ↦ countable_of_tight (I := I) (A := A) CompactHausdorff.sequential_countablyTight,
    fun _ ↦ first⟩

end TopologyByExample.RayPowers
