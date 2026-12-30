/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Criterion
public import TopologyByExample.Theorems.StarUltrafilters.Cellularity
public import TopologyByExample.Theorems.StarUltrafilters.Separation

/-!
# Star-compactness for closed subspaces retaining full projections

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

variable {t : Scale} {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    (M : Matrix t K)

/-- Closedness keeps the limits of families with disjoint supports.
The full projections can use a new compact first factor. -/
theorem star_of_full {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace Y]
    {f : X → Space M} (hf : IsClosedEmbedding f) {e : X → Y × (t.Column → Bool)}
    (h : Full e t.bound) (hi : IsInducing e) (hy : #Y ≤ t.κ) : StarCompact X := by
  rcases isEmpty_or_nonempty X with he | hn
  · exact fun _ _ _ ↦ ⟨∅, empty_subset _, finite_empty, eq_univ_of_forall isEmptyElim⟩
  refine criterion t (u := fun x ↦ (forget M (f x)).val)
    (fun x ↦ (forget M (f x)).carried)
    (h.cellularity t.bound_infinite hi t.unc.le hy) ?_ ?_
  · intro U ho hc S hs
    apply h.small_star t.bound_infinite hi ho hc
    exact (mk_le_of_injective (show Injective
      (fun x : {x : X | S ∈ (forget M (f x)).val} ↦
        (⟨forget M (f x.val), x.property⟩ : {q : Point t | S ∈ q.val})) from
        fun _ _ he ↦ Subtype.ext (hf.injective
          ((forget M).injective (congrArg Subtype.val he))))).trans (Point.small_on S hs)
  intro p hp q S hs hc hd
  obtain ⟨x, hx⟩ := Point.limit hp (fun i ↦ forget M (f (q i))) hs hc hd
  have ht : Tendsto (f ∘ q) (p : Filter t.Stage) (𝓝 ((forget M).symm x)) :=
    tendsto M (by rw [Equiv.apply_symm_apply]; exact hx)
  obtain ⟨y, hy⟩ := hf.isClosed_range.mem_of_tendsto ht
    (Eventually.of_forall fun i ↦ mem_range_self (q i))
  exact ⟨y, hf.isInducing.tendsto_nhds_iff.mpr (by rw [hy]; exact ht)⟩

/-- Restrict the compact coordinate to any closed set, keeping every bit. -/
theorem star_preimage (hk : #K ≤ t.κ) {C : Set K} (hc : IsClosed C) :
    StarCompact ((fun x ↦ (eval M x).1) ⁻¹' C) := by
  let X := (fun x ↦ (eval M x).1) ⁻¹' C
  let e (x : X) : C × (t.Column → Bool) := (⟨(eval M x).1, x.property⟩, (eval M x).2)
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc.isCompact
  have he : IsInducing e := by
    have hi : IsInducing (Prod.map (Subtype.val : C → K) (id : (t.Column → Bool) → _)) :=
      IsInducing.subtypeVal.prodMap IsInducing.id
    exact hi.of_comp_iff.mp ((inducing M).comp IsInducing.subtypeVal)
  have h : Full e t.bound := by
    intro c F hF b
    obtain ⟨x, hx, he⟩ := realize M c.val F hF b
    exact ⟨⟨x, show (eval M x).1 ∈ C from hx.symm ▸ c.property⟩, Subtype.ext hx, he⟩
  exact star_of_full M (hc.preimage (eval_continuous M).fst).isClosedEmbedding_subtypeVal
    h he ((mk_set_le _).trans hk)

end

end TopologyByExample.StarUltrafilters
