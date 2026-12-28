/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovClopen
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Operators.KatetovCozero
import TopologyByExample.Theorems.Subspaces.Dense
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Tactic.TypeStar

/-!
# Connectedness and cuts of Katětov extensions

The ultrafilter extension of a set preserves and reflects
preconnectedness. It takes complements of singletons to complements
of the corresponding singletons, since no added point represents
a principal ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.KatetovExtension

variable {X : Type*} [TopologicalSpace X]

private theorem nonempty_lift {S U V : Set X}
    (h : (extendSet S ∩ (extendSet U ∩ extendSet V)).Nonempty) :
    (S ∩ (U ∩ V)).Nonempty := by
  obtain ⟨x | p, hs, hu, hv⟩ := h
  · exact ⟨x, hs, hu, hv⟩
  exact Filter.nonempty_of_mem (f := (p.representative : Filter X))
    (inter_mem hs (inter_mem hu hv))

/-- Extending an arbitrary subset preserves and reflects preconnectedness. -/
theorem isPreconnected_extendSet_iff (S : Set X) :
    IsPreconnected (extendSet S) ↔ IsPreconnected S := by
  constructor
  · intro h U V hu hv hc hU hV
    obtain ⟨u, hus, huu⟩ := hU
    obtain ⟨v, hvs, hvv⟩ := hV
    refine nonempty_lift (h _ _ (isOpen_extendSet hu) (isOpen_extendSet hv) ?_
      ⟨base u, hus, huu⟩ ⟨base v, hvs, hvv⟩)
    rintro (x | p) hx
    · exact hc hx
    exact Ultrafilter.union_mem_iff.mp
      (mem_of_superset (show S ∈ p.representative from hx) hc)
  intro h
  refine (h.image base embedding.continuous.continuousOn).subset_closure
    (by rintro _ ⟨x, hx, rfl⟩; exact hx) ?_
  rintro (x | p) hx
  · exact subset_closure (mem_image_of_mem _ hx)
  refine mem_closure_iff.mpr fun U hu hm ↦ ?_
  have ht := (p.mem_iff.mp (hu.2 p hm)).2
  obtain ⟨x, hxu, hxs⟩ := Filter.nonempty_of_mem (inter_mem ht (show S ∈ p.representative from hx))
  exact ⟨base x, hxu, mem_image_of_mem _ hxs⟩

private theorem extendSet_univ : extendSet (univ : Set X) = univ := by
  refine eq_univ_of_forall ?_
  rintro (x | p)
  · exact mem_univ x
  exact show univ ∈ p.representative from univ_mem

/-- Connectedness is preserved and reflected. -/
theorem connected_iff : PreconnectedSpace (KatetovExtension X) ↔ PreconnectedSpace X := by
  rw [preconnectedSpace_iff_univ, preconnectedSpace_iff_univ, ← extendSet_univ]
  exact isPreconnected_extendSet_iff _

private theorem puncture (x : X) : extendSet ({x}ᶜ : Set X) = {base x}ᶜ := by
  ext y
  cases y with
  | base z =>
    change z ≠ x ↔ base z ≠ base x
    simp
  | added p =>
    obtain ⟨U, hu, hx, hn⟩ := p.free x
    have hm : {x}ᶜ ∈ p.representative :=
      mem_of_superset (p.mem_iff.mp (p.exterior hu hn)).2
        (compl_subset_compl.mpr (singleton_subset_iff.mpr (subset_closure hx)))
    exact iff_of_true hm (by simp)

/-- The original cut points are precisely the cut points of the extension. -/
theorem hasCutPoint_iff : HasCutPoint (KatetovExtension X) ↔ HasCutPoint X := by
  constructor
  · intro h
    have : PreconnectedSpace X := connected_iff.mp inferInstance
    obtain ⟨x | p, hx⟩ := h.exists_point
    · rw [← puncture, isPreconnected_extendSet_iff] at hx
      exact ⟨x, hx⟩
    refine False.elim (hx ((isPreconnected_range embedding.continuous).subset_closure ?_ ?_))
    · rintro _ ⟨x, rfl⟩
      simp
    exact fun y _ ↦ dense y
  intro h
  have : PreconnectedSpace (KatetovExtension X) := connected_iff.mpr inferInstance
  obtain ⟨x, hx⟩ := h.exists_point
  refine ⟨base x, ?_⟩
  rwa [← puncture, isPreconnected_extendSet_iff]

/-- Constancy of all real-valued continuous maps is preserved and reflected. -/
theorem stronglyConnected_iff :
    StronglyConnectedSpace (KatetovExtension X) ↔ StronglyConnectedSpace X := by
  constructor
  · intro h
    constructor
    intro f x y
    let k (z : X) : I := ⟨min |f z - f x| 1,
      le_min (abs_nonneg _) zero_le_one, min_le_right _ _⟩
    have hk : Continuous k :=
      ((f.continuous.sub continuous_const).abs.min continuous_const).subtype_mk _
    obtain ⟨g, hg, he⟩ := extend_compact hk
    have hu : (g (base x)).val = (g (base y)).val :=
      h.apply_eq_apply ⟨fun z ↦ (g z).val, continuous_subtypeVal.comp hg⟩ _ _
    rw [he, he] at hu
    by_contra hn
    have hp : 0 < min |f y - f x| 1 :=
      lt_min (abs_pos.mpr (sub_ne_zero.mpr (Ne.symm hn))) zero_lt_one
    exact hp.ne (by simpa [k] using hu)
  intro h
  exact Subspaces.stronglyConnected_of_dense embedding.continuous dense

end TopologyByExample.KatetovExtension
