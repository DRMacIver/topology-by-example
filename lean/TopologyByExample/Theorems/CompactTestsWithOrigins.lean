/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactTests

/-!
# Separation tests for a point with several copies

A nonisolated point can split into several points that no regular open set separates.
Nevertheless, if the original space is Hausdorff and its compact sets isolate the point,
every compact subspace after the split is Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.WithOrigins

variable {X : Type*} [TopologicalSpace X] {p : X} {I : Type*}

/-- Countable sets are closed if they are closed before the split. -/
theorem countableSetsClosed [CountableSetsClosed X] :
    CountableSetsClosed (WithOrigins X p I) :=
  ⟨fun _ h ↦ isClosed_iff.mpr fun i ↦
    CountableSetsClosed.out _ (h.preimage (chart_injective i))⟩

/-- A finite split preserves compactness of closures of countable sets. -/
theorem omegaBounded [Finite I] (h : ∀ s : Set X, s.Countable → IsCompact (closure s))
    (s : Set (WithOrigins X p I)) (hs : s.Countable) : IsCompact (closure s) := by
  refine (isCompact_sheets (h _ (hs.image proj))).of_isClosed_subset isClosed_closure
    (closure_minimal ?_ (isClosed_sheets isClosed_closure))
  intro x hx
  obtain ⟨y, i, rfl⟩ := exists_mk x
  exact mem_iUnion.mpr ⟨i, y, subset_closure ⟨_, hx, rfl⟩, rfl⟩

/-- If compact subsets of the original Hausdorff space isolate the split point, then every
compact subspace of the resulting space is Hausdorff. -/
theorem kOneHausdorff [T2Space X]
    (h : ∀ K : Set X, IsCompact K → ∃ U, IsOpen U ∧ p ∈ U ∧ ∀ x ∈ K, x ∈ U → x = p) :
    CompactTests.KOneHausdorff (WithOrigins X p I) := by
  refine ⟨fun K hk ↦ ⟨fun x y hxy ↦ ?_⟩⟩
  have hf : Continuous (fun z : K ↦ proj z.val) := continuous_proj.comp continuous_subtypeVal
  by_cases he : proj x.val = proj y.val
  · obtain ⟨a, i, hi⟩ := exists_mk x.val
    obtain ⟨b, j, hj⟩ := exists_mk y.val
    rw [← hi, ← hj, proj_mk, proj_mk] at he
    subst b
    have ha : a = p := by
      by_contra hn
      exact hxy (Subtype.ext (hi.symm.trans ((mk_eq_mk_of_ne hn i j).trans hj)))
    subst a
    obtain ⟨U, hU, hp, hs⟩ := h _ (hk.image continuous_proj)
    have ho : IsOpen ({x} : Set K) := by
      have : {x} = (Subtype.val : K → WithOrigins X p I) ⁻¹' (chart i '' U) := by
        ext z
        constructor
        · rintro rfl
          exact ⟨p, hp, hi⟩
        · rintro ⟨w, hw, hz⟩
          have hw' := hs w ⟨z.val, z.property, by rw [← hz, chart_apply, proj_mk]⟩ hw
          subst w
          exact Subtype.ext (hz.symm.trans hi)
      rw [this]
      exact ((isOpenMap_chart i) _ hU).preimage continuous_subtypeVal
    exact ⟨{x}, {x}ᶜ, ho, isClosed_singleton.isOpen_compl, rfl, Ne.symm hxy,
      disjoint_compl_right⟩
  · obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation he
    exact ⟨_, _, hU.preimage hf, hV.preimage hf, hx, hy, hd.preimage _⟩

end TopologyByExample.WithOrigins
