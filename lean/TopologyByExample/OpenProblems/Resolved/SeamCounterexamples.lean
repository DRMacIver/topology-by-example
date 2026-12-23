/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import TopologyByExample.OpenProblems.Resolved.SeamCollapse
import TopologyByExample.OpenProblems.Resolved.SeamGrid
import TopologyByExample.OpenProblems.Resolved.SeamProperties
import TopologyByExample.OpenProblems.Resolved.SeamWitness
import TopologyByExample.OpenProblems.Resolved.TkachukCpVol4

/-!
# Two obstructions to preservation under linear equivalence

Tkachuk, *A Cp-Theory Problem Book*, volume 4, Problems 4.4.4, 4.3.4 and 4.2.15.

Choose a closed set A in a Tychonoff space X. Collapse it by evaluating the functions
vanishing on it. The resulting image Y replaces the double of X along A by the sum
of X and Y up to linear equivalence, after adjoining one isolated point to the double.

* In the Sorgenfrey plane one can choose A to be a closed set which is not a zero set.
  The collapsed point cannot be Gδ, whereas the double remains perfect.
* In the grid, A and a disjoint countable set C have no disjoint open neighbourhoods.
  The image of C cannot be closed, by regularity at the collapsed point. Every countable
  subset of the double is closed.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.Seam

open TkachukCpVol4

private theorem imperfect_pair :
    ∃ (Z W : Type) (_ : TopologicalSpace Z) (_ : TopologicalSpace W),
      T35Space Z ∧ T35Space W ∧ AreLEquivalent Z W ∧ IsPerfectSpace Z ∧ ¬ IsPerfectSpace W := by
  obtain ⟨X, _, _, hx, A, hc, hn, hb⟩ := SeamWitness.exists_space
  obtain ⟨Y, _, q, p, _, cq, sq, hA, lift⟩ := exists_collapse A hc hn
  obtain ⟨hz, hw⟩ := spaces q p
  refine ⟨_, _, _, _, hz, hw, equivalent q p cq sq lift, perfect q p cq hx, ?_⟩
  intro h
  have hg : IsGδ ({p} : Set Y) := by
    have hd := h ({Sum.inr p} : Set (X ⊕ Y)) isClosed_singleton
    rw [← Set.preimage_image_eq {p} (Sum.inr_injective (α := X)), image_singleton]
    exact hd.preimage continuous_inr
  obtain ⟨f, hf, hf0⟩ := singleton_zero p hg
  exact hb ⟨f ∘ q, hf.comp cq, fun x ↦ (hf0 (q x)).trans (hA x)⟩

/-- TBE-OP-2328. Perfectness can fail under linear equivalence. -/
theorem tbeOp2328 : ¬ LEquivPreservesPerfectSpace := by
  obtain ⟨Z, W, _, _, hz, hw, e, hp, hn⟩ := imperfect_pair
  exact fun h ↦ hn (h Z W hz hw e hp)

/-- TBE-OP-3219. The linear homeomorphism also gives a uniform homeomorphism. -/
theorem tbeOp3219 : ¬ UEquivPreservesPerfectSpace := by
  obtain ⟨Z, W, _, _, hz, hw, e, hp, hn⟩ := imperfect_pair
  exact fun h ↦ hn (h Z W hz hw (TbeOp3216.areUEquivalent_of_areLEquivalent e) hp)

private theorem image_not_closed {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T35Space Y] (q : X → Y) (p : Y) (cq : Continuous q) {A C : Set X}
    (hA : ∀ x, q x = p ↔ x ∈ A) (hd : Disjoint A C) (hs : ¬ SeparatedNhds A C) :
    ¬ IsClosed (q '' C) := by
  intro h
  have hp : p ∉ q '' C := by
    rintro ⟨x, hx, he⟩
    exact disjoint_left.mp hd ((hA x).mp he) hx
  have hsep : SeparatedNhds ({p} : Set Y) (q '' C) := by
    rw [separatedNhds_iff_disjoint, nhdsSet_singleton]
    exact (RegularSpace.regular h hp).symm
  obtain ⟨U, V, ho, hv, hU, hV, d⟩ := hsep
  apply hs
  exact ⟨q ⁻¹' U, q ⁻¹' V, ho.preimage cq, hv.preimage cq,
    fun x hx ↦ hU ((hA x).mpr hx), fun x hx ↦ hV (mem_image_of_mem q hx), d.preimage q⟩

/-- TBE-OP-3916. Closedness of all countable subsets can fail even for a linear witness. -/
theorem tbeOp3916 : ¬ TEquivPreservesCountableSubsetsClosed := by
  obtain ⟨X, _, _, hx, A, C, hc, hn, hC, hd, hs⟩ := SeamGrid.exists_grid
  obtain ⟨Y, _, q, p, _, cq, sq, hA, lift⟩ := exists_collapse A hc hn
  obtain ⟨hz, hw⟩ := spaces q p
  obtain ⟨e, -, -⟩ := equivalent q p cq sq lift
  intro h
  have hw' := h _ _ hz hw ⟨e⟩ (countable_closed q p cq hx)
  have hi := hw' (Sum.inr '' (q '' C)) ((hC.image q).image Sum.inr)
  apply image_not_closed q p cq hA hd hs
  rw [← Set.preimage_image_eq (q '' C) (Sum.inr_injective (α := X))]
  exact hi.preimage continuous_inr

end TopologyByExample.OpenProblems.Solutions.Seam
