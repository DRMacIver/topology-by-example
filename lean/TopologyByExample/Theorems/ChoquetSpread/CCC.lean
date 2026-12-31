/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetSpread.Blocks
import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact
import TopologyByExample.Theorems.OrdinalCardinalities
import Mathlib.Tactic.TypeStar

/-!
# The countable chain condition for simultaneous plays

For each block, intersect every reply with the alternatives of the next block.
These are nonempty open sets. Martin's axiom gives two sufficiently separated
blocks for which the intersections meet coordinatewise. This makes the later
condition compatible with the successor of the earlier condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ChoquetSpread

variable {X : Type*} [TopologicalSpace X]

open Cardinal

private theorem many [CountableSpread X] (hma : SetTheory.MartinsAxiomKappa ℵ₁)
    {k : ℕ} (W : OmegaOne → Fin k → Set X) (ho : ∀ i a, IsOpen (W i a))
    (hn : ∀ i a, (W i a).Nonempty) (F : Finset (Fin k)) :
    ∃ I : Set OmegaOne, ¬ I.Countable ∧ ∀ i ∈ I, ∀ j ∈ I, ∀ a ∈ F,
      (W i a ∩ W j a).Nonempty := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨univ, not_countable_univ, by simp⟩
  | insert a F _ ih =>
    obtain ⟨S, hs, hi⟩ := ih
    obtain ⟨e⟩ : Nonempty (OmegaOne ↪ S) := by
      rw [← Cardinal.le_def, OrdinalCardinalities.omegaOne, aleph_one_le_iff]
      exact not_le.mp fun h ↦ hs (le_aleph0_iff_set_countable.mp h)
    obtain ⟨T, ht, hf⟩ := CompactHausdorff.maAlephOne_ccc_caliber_omegaOne_univ
      hma ccc_of_countableSpread (fun i ↦ ho (e i) a) (fun i ↦ hn (e i) a)
    refine ⟨(fun i ↦ (e i).val) '' T, fun h ↦ ht ?_, ?_⟩
    · exact countable_of_injective_of_countable_image
        (Subtype.val_injective.comp e.injective).injOn h
    rintro _ ⟨i, hi', rfl⟩ _ ⟨j, hj', rfl⟩ b hb
    rcases Finset.mem_insert.mp hb with rfl | hb
    · obtain ⟨x, hx⟩ := hf {i, j} (by simp [insert_subset_iff, hi', hj'])
      exact ⟨x, mem_iInter₂.mp hx i (by simp), mem_iInter₂.mp hx j (by simp)⟩
    · exact hi _ (e i).property _ (e j).property b hb

/-- Under Martin's axiom, the poset of finite positions is ccc. -/
theorem ccc [CountableSpread X] (hma : SetTheory.MartinsAxiomKappa ℵ₁)
    {O : Set X} (P : Plan O) : SetTheory.CCC (Cond P) := by
  classical
  intro A ha
  by_contra hn
  obtain ⟨R, k, f, hf, hr, hk, he, hlt⟩ := blocks hn
  let t (i) := (f i).s \ R
  let e (i) : Fin k ≃ t i := (Finset.equivFinOfCardEq (hk i)).symm
  let W (i) (a : Fin k) := (f i).reply (e i a) ∩ guards P.c (t (Order.succ i))
  have ho (i a) : IsOpen (W i a) := ((P.c _).tree.isOpen _).inter (guards_open _ _)
  have hw (i a) : (W i a).Nonempty := by
    exact P.later _ _ _ ((hlt i _ (Order.lt_succ i)).2 _
      (Finset.mem_sdiff.mp (e i a).property).1)
  obtain ⟨I, hi, hm⟩ := many hma W ho hw Finset.univ
  obtain ⟨i, hi'⟩ : I.Nonempty := by
    by_contra h
    exact hi ((not_nonempty_iff_eq_empty.mp h).symm ▸ countable_empty)
  obtain ⟨j, hj, hj'⟩ := not_subset.mp
    (fun h ↦ hi ((OmegaOne.countable_Iic (Order.succ i)).mono h))
  have lt : Order.succ i < j := lt_of_not_ge hj'
  obtain ⟨ne, h⟩ := hlt _ _ lt
  apply ha _ (hf _) _ (hf _) ne
  refine Cond.compatible (hr _) (hr _) (he _ _) h ?_
  intro b hb
  obtain ⟨a, ha'⟩ := (e j).surjective ⟨b, hb⟩
  obtain ⟨x, ⟨_, hx⟩, hy, _⟩ := hm i hi' j hj a (Finset.mem_univ _)
  refine ⟨x, ?_, hx⟩
  rwa [ha'] at hy

end TopologyByExample.ChoquetSpread
