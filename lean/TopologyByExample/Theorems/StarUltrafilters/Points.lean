/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Bounds
public import TopologyByExample.Theorems.StarUltrafilters.Sum

/-!
# Good ultrafilters with small supports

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

/-- A point is a good ultrafilter carried by at most κ atoms. -/
@[ext] structure Point (t : Scale) where
  /-- The ultrafilter on atoms. -/
  val : Ultrafilter t.Atom
  good : Good val t.Stage
  carried : ∃ S : Set t.Atom, #S ≤ t.κ ∧ S ∈ val

namespace Point

/-- Each atom gives a point. -/
def principal (a : t.Atom) : Point t where
  val := pure a
  good := pure_good _
  carried := ⟨{a}, (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans
    t.unc.le, rfl⟩

/-- Principal ultrafilters are points. -/
instance : Nonempty (Point t) := Nonempty.map principal (inferInstance : Nonempty t.Atom)

theorem small_on (S : Set t.Atom) (hs : #S ≤ t.κ) :
    #{q : Point t | S ∈ q.val} ≤ t.bound := by
  let f (q : {q : Point t | S ∈ q.val}) := {U : Set S | Subtype.val '' U ∈ q.val.val}
  have hf : Injective f := by
    intro q r h
    refine Subtype.ext (Point.ext (Ultrafilter.eq_of_le ?_))
    intro B hb
    have hr : Subtype.val ⁻¹' B ∈ f r := by
      change Subtype.val '' (Subtype.val ⁻¹' B : Set S) ∈ r.val.val
      rw [image_preimage_eq_inter_range, Subtype.range_val]
      exact inter_mem (f := (r.val.val : Filter t.Atom)) hb r.property
    rw [← h] at hr
    exact mem_of_superset (f := (q.val.val : Filter t.Atom)) hr (image_preimage_subset _ _)
  refine (mk_le_of_injective hf).trans ?_
  rw [mk_set, mk_set]
  exact power_le_power_left two_ne_zero (power_le_power_left two_ne_zero hs)

/-- Disjointly supported limits along a good ultrafilter are still points. -/
theorem limit {p : Ultrafilter t.Stage} (hp : Good p t.Stage) (q : t.Stage → Point t)
    {S : t.Stage → Set t.Atom} (hs : ∀ i, S i ∈ (q i).val) (hc : ∀ i, #(S i) ≤ t.κ)
    (hd : Pairwise (Function.onFun Disjoint S)) :
    ∃ x : Point t, x.val = p.bind (fun i ↦ (q i).val) := by
  have hv : ⋃ i, S i ∈ p.bind (fun i ↦ (q i).val) := by
    refine mem_sum.mpr (Filter.mem_of_superset (f := (p : Filter t.Stage)) univ_mem ?_)
    exact fun i _ ↦ mem_of_superset (f := ((q i).val : Filter t.Atom))
      (hs i) (subset_iUnion S i)
  exact ⟨⟨_, sum_good hp (fun i ↦ (q i).good) hs hd,
    _, small_union t.unc.le t.mk_stage.le hc, hv⟩, rfl⟩

end Point

end

end TopologyByExample.StarUltrafilters
