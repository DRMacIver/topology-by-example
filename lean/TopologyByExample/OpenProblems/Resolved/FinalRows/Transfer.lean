/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Hypothesis
public import TopologyByExample.Forcing.Preservation.Closed
import TopologyByExample.Forcing.Cardinals.FiniteMaps

/-!
# Preserving the matrix tests under countably closed forcing

Finite partial functions on old parameters are absolute. In a countably
closed extension the countable lists are also old, and accessibility is
unchanged because it refers only to finite patterns and integers. The
same argument for functions on countable domains handles the vertical
patterns.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {I J Y : ZFSet.{u}}

/-- The finite patterns are unchanged by passage to the extension. -/
theorem patterns_eq (hg : IsGeneric P G) (hy : Y ∈ M.carrier) :
    patterns (M.extend P hg).carrier Y = patterns M.carrier Y :=
  finPartialFunsIn_eq_of_subset (W := (M.extend P hg).carrier)
    (subset_genericExtension _ hg.one_mem) hy two_mem

/-- No countable subsets of old sets are added. -/
theorem countable_subsets_eq (hc : IsCountablyClosedIn M.carrier P) (hg : IsGeneric P G)
    (hi : I ∈ M.carrier) :
    cntSubsetsIn (M.extend P hg).carrier I = cntSubsetsIn M.carrier I := by
  have h := ((isCountablyClosedIn_iff_isSigmaClosed P).mp hc).sequences hg
  ext A
  rw [mem_cntSubsetsIn (h.subset hi), mem_cntSubsetsIn hi]
  constructor
  · rintro ⟨ha, hsub, hcnt⟩
    obtain ⟨hm, hm'⟩ := h.small omega_mem_aleph1In ha hi hsub hcnt
    exact ⟨hm, hsub, hm'⟩
  · exact fun ⟨ha, hsub, hcnt⟩ ↦ ⟨h.subset ha, hsub, h.up hcnt⟩

/-- Countable sets of row indices are unchanged. -/
theorem row_sets_eq (hc : IsCountablyClosedIn M.carrier P) (hg : IsGeneric P G) :
    cntSubsetsIn (M.extend P hg).carrier (aleph1In (M.extend P hg).carrier) =
      cntSubsetsIn M.carrier (aleph1In M.carrier) := by
  rw [countablyClosed_aleph1In_eq M P hc hg, countable_subsets_eq hc hg aleph1In_mem]

/-- The same lists qualify for tests in both models. -/
theorem lists_eq (hc : IsCountablyClosedIn M.carrier P) (hg : IsGeneric P G)
    (hy : Y ∈ M.carrier) :
    lists (M.extend P hg).carrier (patterns (M.extend P hg).carrier Y) =
      lists M.carrier (patterns M.carrier Y) := by
  rw [patterns_eq hg hy]
  unfold lists
  rw [countable_subsets_eq hc hg (prod_mem omega_mem (patterns_mem hy))]

/-- Countable families of qualifying lists are unchanged. -/
theorem families_eq (hc : IsCountablyClosedIn M.carrier P) (hg : IsGeneric P G)
    (hy : Y ∈ M.carrier) :
    cntSubsetsIn (M.extend P hg).carrier
        (lists (M.extend P hg).carrier (patterns (M.extend P hg).carrier Y)) =
      cntSubsetsIn M.carrier (lists M.carrier (patterns M.carrier Y)) := by
  rw [lists_eq hc hg hy, countable_subsets_eq hc hg (lists_mem (patterns_mem hy))]

/-- All finite assignments in the extension can already be tested in the ground. -/
theorem assignments_eq (hc : IsCountablyClosedIn M.carrier P) (hg : IsGeneric P G)
    (hy : Y ∈ M.carrier) :
    assignments (M.extend P hg).carrier Y = assignments M.carrier Y := by
  have h : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension _ hg.one_mem
  unfold assignments
  rw [countablyClosed_aleph1In_eq M P hc hg, lists_eq hc hg hy,
    finPartialFunsIn_eq_of_subset h aleph1In_mem (lists_mem (patterns_mem hy))]

/-- Each vertical bit pattern on a countable set of rows is old. -/
theorem vertical_eq (hc : IsCountablyClosedIn M.carrier P) (hg : IsGeneric P G)
    (hj : J ∈ cntSubsetsIn M.carrier (aleph1In M.carrier)) :
    funsIn (M.extend P hg).carrier (ZFSet.prod J ZFSet.omega) (zfNat 2) =
      funsIn M.carrier (ZFSet.prod J ZFSet.omega) (zfNat 2) := by
  obtain ⟨hj, -, hjc⟩ := (mem_cntSubsetsIn aleph1In_mem).mp hj
  have h := ((isCountablyClosedIn_iff_isSigmaClosed P).mp hc).sequences hg
  have hd := prod_mem hj omega_mem
  have hi := isCountableIn_prod hj omega_mem hjc isCountableIn_omega
  ext f
  rw [mem_funsIn (h.subset hd) (h.subset two_mem), mem_funsIn hd two_mem]
  exact ⟨fun ⟨hf, hu⟩ ↦ ⟨h.function omega_mem_aleph1In hd hi two_mem hf hu, hu⟩,
    fun ⟨hf, hu⟩ ↦ ⟨h.subset hf, hu⟩⟩

end TopologyByExample.Forcing.FinalRows
