/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Spread
import all TopologyByExample.OpenProblems.Resolved.CccIncidence.Spread
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Count
import all TopologyByExample.OpenProblems.Resolved.T5RadialModel.Count
import TopologyByExample.Theorems.SplittingCompactness

/-!
# Countable spread of the small projection

Separate every partition of a discrete family and approximate the open
side by a countable union of basis elements. The incidence of the closure
with the discrete family determines the original partition.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.CompactHausdorff.Radiality

open Set Filter Topology TopologicalSpace Function

open Cardinal Cardinals Cardinals.Standard

/-- In a completely normal ccc space of weight at most the first uncountable
cardinal, the power gap implies countable spread. -/
theorem spread {X : Type} [TopologicalSpace X] [CompletelyNormalSpace X]
    (h : (2 : Cardinal.{0}) ^ ℵ₁ ≠ 𝔠) (hw : weight X ≤ ℵ₁)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : CountableSpread X := by
  classical
  constructor
  intro D hd
  by_contra hu
  obtain ⟨e⟩ : Nonempty (OmegaOne ↪ D) := mk_omegaOne.le.trans (aleph_one_le_iff.mpr
    (aleph0_lt_mk_iff.mpr (not_countable_iff.mp (mt countable_coe_iff.mp hu))))
  obtain ⟨B, hb, hB⟩ := exists_basis_mk_le_weight X
  obtain ⟨ι⟩ : Nonempty (B ↪ OmegaOne) := (hB.trans hw).trans_eq mk_omegaOne.symm
  let p (i : OmegaOne) := (e i).val
  have hK : ∀ i, ∃ O : Set X, IsOpen O ∧ {p i} ⊆ O ∧ ∀ j, j ≠ i → Disjoint O {p j} := by
    intro i
    obtain ⟨O, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd _ (e i).property
    refine ⟨O, ho, fun _ hx ↦ (show _ ∈ O ∩ D from he.symm ▸ hx).1, fun j hn ↦
      disjoint_singleton_right.mpr fun hj ↦ hn (e.injective (Subtype.ext ?_))⟩
    exact mem_singleton_iff.mp (he ▸ (show p j ∈ O ∩ D from ⟨hj, (e j).property⟩))
  let code (b : B) := (ι b, (0 : ℕ))
  let dec (M : {s : Set (OmegaOne × ℕ) // s.Countable}) :=
    {i | ∀ V : Set X, IsOpen V → p i ∈ V →
      ∃ b : B, code b ∈ M.val ∧ (V ∩ b.val).Nonempty}
  have onto : Surjective dec := by
    intro J
    obtain ⟨U, ho, ha, hn⟩ := separate (fun i ↦ {p i}) hK J
    obtain ⟨C, hc, hs, hm⟩ := approximate_open hccc hb ho
    refine ⟨⟨code '' C, hc.image code⟩, Set.ext fun i ↦ ⟨fun hp ↦ ?_, fun hi V hv hx ↦ ?_⟩⟩
    · by_contra hi
      have hx : p i ∈ (closure U)ᶜ := disjoint_left.mp (hn i hi) (mem_singleton _)
      obtain ⟨b, ⟨a, hca, he⟩, x, hx', hxb⟩ := hp _ isClosed_closure.isOpen_compl hx
      obtain rfl := ι.injective (Prod.mk.inj he).1
      exact hx' (subset_closure (hs a hca hxb))
    obtain ⟨b, hcb, ht⟩ := hm V hv ⟨_, hx, ha i hi (mem_singleton _)⟩
    exact ⟨b, mem_image_of_mem _ hcb, ht⟩
  have he := (mk_le_of_surjective onto).trans count_codes
  rw [mk_set, mk_omegaOne] at he
  exact h (he.antisymm (two_power_aleph0.symm.le.trans
    (power_le_power_left two_ne_zero aleph0_lt_aleph_one.le)))

/-- The same weight bound ensures sequential compactness under the
splitting-number hypothesis. -/
theorem sequential {X : Type} [TopologicalSpace X] [CompactSpace X]
    (h : ℵ₁ < CardinalCharacteristics.splittingNumber) (hw : weight X ≤ ℵ₁) :
    SeqCompactSpace X := by
  obtain ⟨_, hb, hB⟩ := exists_basis_mk_le_weight X
  exact seqCompactSpace_of_basis_lt_splittingNumber hb ((hB.trans hw).trans_lt h)

end TopologyByExample.CompactHausdorff.Radiality
