/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Restriction

/-!
# Star-compact good ultrafilter spaces with prescribed compact images

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints LinkedFilters

variable {t : Scale}

open StarCover

variable {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K] (M : Matrix t K)

theorem star_compact (hk : #K ≤ t.κ) : StarCompact (Space M) := by
  exact star_of_full M IsClosedEmbedding.id (realize M) (inducing M) hk

omit [CompactSpace K] in
theorem onto : Surjective (fun x ↦ (eval M x).1) := by
  intro k
  obtain ⟨x, hx, -⟩ := realize M k ∅
    ((le_aleph0_iff_set_countable.mpr countable_empty).trans t.bound_infinite) (fun _ ↦ false)
  exact ⟨x, hx⟩

/-- Every nonempty compact Hausdorff space is a
continuous open image of a Tychonoff star-compact space with every countable
set closed. The inverse image of every closed subset is star-compact. -/
theorem compact_image [Nonempty K] :
    ∃ (X : Type) (_ : TopologicalSpace X), CompletelyRegularSpace X ∧ T2Space X ∧
      CountableSetsClosed X ∧ StarCompact X ∧
      ∃ f : X → K, Continuous f ∧ IsOpenMap f ∧ Surjective f ∧
        ∀ C : Set K, IsClosed C → StarCompact (f ⁻¹' C) := by
  let t : Scale :=
    ⟨Order.succ (max ℵ₀ #K), isRegular_succ (le_max_left _ _),
      (le_max_left _ _).trans_lt (Order.lt_succ _)⟩
  have hk : #K ≤ t.κ := (le_max_right _ _).trans (Order.le_succ _)
  obtain ⟨N⟩ := matrix t (hk.trans (t.stage_le_bound.trans t.many_atoms.le))
  exact ⟨Space N, inferInstance, (tychonoff N).1, (tychonoff N).2, closed_countable N,
    star_compact N hk, _, (eval_continuous N).fst,
    Full.open_fst (realize N) t.bound_infinite (inducing N), onto N,
    fun _ ↦ star_preimage N hk⟩

end

end TopologyByExample.StarUltrafilters
