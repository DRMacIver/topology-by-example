/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermDense
public import TopologyByExample.Cardinals.Basic

/-!
# Bounds on finite sets and supports of permutations

The finitary subgroup is dense. Taking a small set of finitary
permutations that still approximates a given permutation bounds
the size of its support by the tightness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal Cardinals

variable {I J : Type} {κ : Cardinal.{0}}

theorem small_union (hk : ℵ₀ ≤ κ) {S : Set I} (hs : #S ≤ κ) (f : I → Set J)
    (hf : ∀ i ∈ S, #(f i) ≤ κ) : #(⋃ i ∈ S, f i) ≤ κ :=
  (mk_biUnion_le f S).trans (mul_le_of_le hk hs (ciSup_le' fun i ↦ hf i i.property))

theorem finite_subsets (hk : ℵ₀ ≤ κ) {S : Set I} (hs : #S ≤ κ) :
    #{F : Finset I | (F : Set I) ⊆ S} ≤ κ := by
  classical
  let T := {F : Finset I | (F : Set I) ⊆ S}
  let g (F : T) : Finset S := F.val.subtype (· ∈ S)
  have hg (F : T) : (g F).map (Function.Embedding.subtype _) = F.val :=
    Finset.subtype_map_of_mem fun _ hx ↦ F.property hx
  have hinj : Function.Injective g := by
    intro F G h
    apply Subtype.ext
    rw [← hg F, ← hg G, h]
  exact (mk_le_of_injective hinj).trans
    ((mk_le_of_surjective List.toFinset_surjective).trans
      ((mk_list_le_max S).trans (max_le hk hs)))

theorem Data.tight_lower (d : Data) (g : d.Space) : #(moved (d.act g)) ≤ tightness d.Space := by
  have hk := aleph0_le_tightness d.Space
  obtain ⟨B, hb, hc, hg⟩ := (tightness_le_iff hk).mp le_rfl _ _ (d.dense_finite g)
  refine (mk_le_mk_of_subset ?_).trans (small_union hk hc (fun f ↦ moved (d.act f))
    fun f hf ↦ (show (moved (d.act f)).Finite from hb hf).lt_aleph0.le.trans hk)
  intro x hx
  obtain ⟨f, hf, hf'⟩ := mem_closure_iff_nhds.mp hg _ (d.cyl_mem g {x})
  exact mem_iUnion₂.mpr ⟨f, hf', fun he ↦ hx ((hf x (by simp)).symm.trans he)⟩

end TopologyByExample.PointwisePerm
