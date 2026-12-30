/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Colours

/-!
# Star-compact subspaces defined by common ultrafilter tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints LinkedFilters

open StarCover

variable {t : Scale} {K : Type} [TopologicalSpace K] [T2Space K] [CompactSpace K]
    (M : Matrix t K)

/-- Insist on membership of every set in a family of tests. This need
not cut out a closed set in the topology from the columns. -/
def block (C : Set (Set t.Atom)) := {x : Space M | ∀ B ∈ C, B ∈ (forget M x).val}

/-- The inducing map restricted to a block. -/
def onBlock (C : Set (Set t.Atom)) (x : block M C) := eval M x.val

omit [CompactSpace K] in
theorem block_full {C : Set (Set t.Atom)} {A : Set t.Atom} (ha : ∀ B ∈ C, A ⊆ B)
    (h : Full (fun a : A ↦ (M.first a.val, M.bit a.val)) t.bound) :
    Full (onBlock M C) t.bound := by
  intro k F hf b
  obtain ⟨a, hk, he⟩ := h k F hf b
  let x := (forget M).symm (Point.principal a.val)
  have hx : x ∈ block M C := by
    intro B hb
    rw [show (forget M) x = Point.principal a.val from Equiv.apply_symm_apply _ _]
    exact ha B hb a.property
  refine ⟨⟨x, hx⟩, ?_, ?_⟩
  · change (eval M x).1 = k
    rw [eval_principal]
    exact hk
  change ∀ j ∈ F, (eval M x).2 j = b j
  rw [eval_principal]
  exact he

/-- The defining tests persist under sums, giving the needed limits
without a closedness hypothesis. -/
theorem block_star (hk : #K ≤ t.κ) {C : Set (Set t.Atom)} (h : Full (onBlock M C) t.bound) :
    StarCompact (block M C) := by
  let D := block M C
  have hi : IsInducing (onBlock M C) := (inducing M).comp IsInducing.subtypeVal
  rcases isEmpty_or_nonempty D with he | hn
  · exact fun _ _ _ ↦ ⟨∅, empty_subset _, finite_empty, eq_univ_of_forall isEmptyElim⟩
  refine criterion t (u := fun x : D ↦ (forget M x.val).val)
    (fun x ↦ (forget M x.val).carried)
    (h.cellularity t.bound_infinite hi t.unc.le hk) ?_ ?_
  · intro U ho hc S hs
    apply h.small_star t.bound_infinite hi ho hc
    exact (mk_le_of_injective (show Injective
      (fun x : {x : D | S ∈ (forget M x.val).val} ↦
        (⟨forget M x.val.val, x.property⟩ : {q : Point t | S ∈ q.val})) from
        fun _ _ he ↦ Subtype.ext (Subtype.ext
          ((forget M).injective (Subtype.mk.inj he))))).trans (Point.small_on S hs)
  intro p hp q S hs hc hd
  obtain ⟨x, hx⟩ := Point.limit hp (fun i ↦ forget M (q i).val) hs hc hd
  have hm : (forget M).symm x ∈ D := by
    intro B hb
    rw [Equiv.apply_symm_apply, hx]
    exact mem_sum.mpr (Filter.mem_of_superset (f := (p : Filter t.Stage)) univ_mem
      (fun i _ ↦ (q i).property B hb))
  exact ⟨⟨_, hm⟩, IsInducing.subtypeVal.tendsto_nhds_iff.mpr
    (tendsto M (by rw [Equiv.apply_symm_apply]; exact hx))⟩

end

end TopologyByExample.StarUltrafilters
