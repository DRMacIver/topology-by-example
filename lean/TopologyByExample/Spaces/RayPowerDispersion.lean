/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerActions
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Nontrivial connected pairs after countable deletions

Assign one coordinate to each deleted point. A spare coordinate
then distinguishes two comparable surviving points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace WithUpperSet Function

variable {I A : Type} [Infinite I] [LinearOrder A] [Nontrivial A]

theorem no_dispersion : ¬ HasCountableDispersionSet (Space I A) := by
  classical
  rintro ⟨D, hd, ht⟩
  have := inhabited (I := I) (A := A)
  obtain ⟨d, hs⟩ := countable_iff_exists_subset_range.mp hd
  let i := Infinite.natEmbedding I
  choose g hg using fun n ↦ exists_ne (ofUpperSet (d n (i (n + 1))))
  obtain ⟨a, b, hab⟩ := exists_pair_lt A
  let x (c : A) := extend i (fun n ↦ toUpperSet (Nat.casesOn n c g))
    (fun _ ↦ toUpperSet a)
  have hx (c) : x c ∈ Dᶜ := by
    intro h
    obtain ⟨n, he⟩ := hs h
    apply hg n
    simpa [x, i.injective.extend_apply] using congrArg ofUpperSet (congrFun he.symm (i (n + 1)))
  have hle : x a ≤ x b := by
    intro j
    by_cases hj : ∃ n, i n = j
    · obtain ⟨n, rfl⟩ := hj
      simp only [x, i.injective.extend_apply]
      cases n
      · exact hab.le
      · exact le_rfl
    · simp [x, extend_apply' _ _ _ hj]
  have hc : IsPreconnected ({x b, x a} : Set (Space I A)) :=
    (isPreconnected_singleton (x := x b)).subset_closure (by simp)
      (insert_subset (subset_closure (mem_singleton _))
        (singleton_subset_iff.mpr (specializes.mpr hle).mem_closure))
  have he : x a = x b :=
    ht _ (insert_subset (hx b) (singleton_subset_iff.mpr (hx a))) hc (by simp) (by simp)
  exact hab.ne (by simpa [x, i.injective.extend_apply] using congrFun he (i 0))

end TopologyByExample.RayPowers
