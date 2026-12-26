/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.SparseTwin047
import all TopologyByExample.Theorems.ScottRanks
import TopologyByExample.Theorems.CompactBlockers

/-!
# Small compact neighbourhoods in Scott spaces

Suppose that saturations of compact sets of cardinality below the continuum
give neighbourhood bases. Shrinking twice and applying the finite transversal
theorem to principal lower sets gives neighbourhood bases of saturations of
finite sets. In a d-space this suffices for sobriety.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.SmallScott

variable {X : Type*} [TopologicalSpace X] [ScottTopologySpace X]

/-- If the saturation of a small compact set is a neighbourhood of a compact
set, the saturation of some finite subset still covers the latter. -/
theorem finite_approximation {M K : Set X} (hm : IsCompact M) (hs : #M < continuum)
    (hk : IsCompact K) (hi : K ⊆ interior (saturation M)) :
    ∃ T : Set X, T.Finite ∧ T ⊆ M ∧ K ⊆ saturation T := by
  let F (y : K) := closure ({y.val} : Set X)
  have visits (s : ℕ → K) : ∃ x ∈ M, ∃ᶠ n in atTop, x ∈ F (s n) := by
    obtain ⟨d, hd, h⟩ := SecondScott.lower_bound hk isOpen_interior hi
      (fun n ↦ (s n).val) (fun n ↦ (s n).property)
    obtain ⟨x, hx, hxd⟩ := mem_saturation_iff.mp (interior_subset hd)
    refine ⟨x, hx, frequently_atTop.mpr fun n ↦ ?_⟩
    obtain ⟨j, hj, hdj⟩ := h n
    exact ⟨j, hj, hxd.trans hdj⟩
  obtain ⟨T, ht, htm, htk⟩ :=
    compact_finite_transversal hm hs F (fun _ ↦ isClosed_closure) visits
  exact ⟨T, ht, htm, fun y hy ↦ mem_saturation_iff.mpr (htk ⟨y, hy⟩)⟩

/-- For a Scott dcpo it suffices that each point has a neighbourhood base of
saturations of compact sets with fewer than continuum many points. -/
theorem soberSpace_of_basis [DSpace X]
    (h : ∀ {U : Set X}, IsOpen U → ∀ {x : X}, x ∈ U →
      ∃ M : Set X, IsCompact M ∧ #M < continuum ∧ M ⊆ U ∧ x ∈ interior (saturation M)) :
    SoberSpace X := by
  apply CountableScott.soberSpace_of_approx
  intro U ho x hx
  obtain ⟨M, hm, hs, hu, hi⟩ := h ho hx
  obtain ⟨N, hn, -, hn', hx'⟩ := h isOpen_interior hi
  have he : saturation N ⊆ interior (saturation M) :=
    fun _ hy ↦ hy _ ⟨isOpen_interior, hn'⟩
  obtain ⟨T, ht, htm, htk⟩ := finite_approximation hm hs (IsCompact.saturation hn) he
  exact ⟨T, ht, htm.trans hu, interior_mono htk hx'⟩

/-- A locally compact Scott dcpo of cardinality less than the continuum is sober. -/
theorem soberSpace [DSpace X] [LocallyCompactSpace X] (h : #X < continuum) :
    SoberSpace X := by
  apply soberSpace_of_basis
  intro U ho x hx
  obtain ⟨M, hn, hs, hm⟩ := LocallyCompactSpace.local_compact_nhds x _ (ho.mem_nhds hx)
  exact ⟨M, hm, (mk_subtype_le _).trans_lt h, hs,
    interior_mono (subset_saturation M) (mem_interior_iff_mem_nhds.mpr hn)⟩

end TopologyByExample.SmallScott
