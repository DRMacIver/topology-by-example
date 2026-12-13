/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgeThin

/-!
# Marked intersections and dispersion points of subspaces

Suppose disjoint marked traces force a common dispersion point.
If a nondegenerate connected subset has a dispersion point, choose
infinitely many connected arms meeting only at this point. Puncturing
it makes the marked trace of each arm a dispersion set. If no nondegenerate
connected subset has a dispersion point, finite punctures give the
stronger marked intersection condition for the word construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

open Conj5Restoration

private theorem exists_arms {X : Type} [TopologicalSpace X] [T1Space X]
    {C : Set X} (hC : IsPreconnected C) (hn : C.Nontrivial)
    {p : X} (hp : IsTotallyDisconnected (C \ {p})) :
    ∃ A : ℕ → Set X, (∀ i, A i ⊆ C ∧ IsPreconnected (A i) ∧ (A i).Nontrivial) ∧
      Pairwise fun i j ↦ Disjoint (A i \ {p}) (A j \ {p}) := by
  classical
  let S := {A : Set X // A ⊆ C ∧ IsPreconnected A ∧ A.Nontrivial}
  have split (R : S) :
      ∃ A B : S, A.val ⊆ R.val ∧ B.val ⊆ R.val ∧ A.val ∩ B.val = {p} := by
    obtain ⟨hRC, hRc, hRn⟩ := R.property
    have hRp : HasDispersionPoint R.val := (hasDispersionPoint_iff_exists hRc).mpr
      ⟨p, dispersionPoint_mem_of_nontrivial hp hRC hRc hRn,
        totallyDisconnected_mono hp (sdiff_subset_sdiff_left hRC)⟩
    obtain ⟨q, _, A, B, hA, hB, hAn, hBn, hAc, hBc, he⟩ :=
      exists_preconnected_pair_in_of_hasDispersionPoint hRc hRn hRp
    have hq : p = q := by
      apply mem_singleton_iff.mp
      rw [← he]
      exact ⟨dispersionPoint_mem_of_nontrivial hp (hA.trans hRC) hAc hAn,
        dispersionPoint_mem_of_nontrivial hp (hB.trans hRC) hBc hBn⟩
    exact ⟨⟨A, hA.trans hRC, hAc, hAn⟩, ⟨B, hB.trans hRC, hBc, hBn⟩, hA, hB, hq ▸ he⟩
  choose a b ha hb hab using split
  let tail (n : ℕ) : S := Nat.rec ⟨C, Subset.rfl, hC, hn⟩ (fun _ R ↦ b R) n
  have htail : Antitone (fun n ↦ (tail n).val) := antitone_nat_of_succ_le fun n ↦ hb (tail n)
  let arm (n : ℕ) := (a (tail n)).val
  have disj {i j : ℕ} (hij : i < j) : Disjoint (arm i \ {p}) (arm j \ {p}) := by
    refine disjoint_left.mpr fun x hxi hxj ↦ hxi.2 ?_
    have hx : x ∈ (a (tail i)).val ∩ (b (tail i)).val :=
      ⟨hxi.1, htail (Nat.succ_le_of_lt hij) (ha (tail j) hxj.1)⟩
    rwa [hab (tail i)] at hx
  refine ⟨arm, fun i ↦ (a (tail i)).property, ?_⟩
  intro i j hij
  rcases lt_or_gt_of_ne hij with h | h
  · exact disj h
  · exact (disj h).symm

private theorem connected_diff_singleton {X : Type} [TopologicalSpace X] [T1Space X]
    [BiconnectedSpace X] {C : Set X} (hc : IsPreconnected C) (hn : C.Nontrivial)
    (hd : ¬HasDispersionPoint C) (p : X) :
    IsPreconnected (C \ {p}) ∧ (C \ {p}).Nontrivial := by
  let : BiconnectedSpace C := biconnectedSpace_of_isPreconnected hc
  let : Nontrivial C := hn.coe_sort
  have hC := isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion
    hd ((finite_singleton p).preimage Subtype.val_injective.injOn)
  have he : Subtype.val '' (Subtype.val ⁻¹' {p} : Set C)ᶜ = C \ {p} := by
    rw [← preimage_compl, image_preimage_eq_inter_range, Subtype.range_coe, inter_comm, ← sdiff_eq]
  refine ⟨he ▸ hC.image Subtype.val continuous_subtypeVal.continuousOn, ?_⟩
  exact nontrivial_of_not_small fun hs ↦
    not_small_of_not_hasDispersionPoint hc hn hd
      ((small_diff_finite_iff (finite_singleton p)).mp hs)

/-- A marked set suffices for the countable construction if any two nondegenerate
connected sets with disjoint marked traces have a common dispersion point. -/
theorem infinite_of_marked {X : Type} [TopologicalSpace X] [PolishSpace X] [BiconnectedSpace X]
    {W T : Set X} (hg : Good W) (hc : T.Countable)
    (hm : ∀ A B : Set X, A ⊆ W → B ⊆ W → IsPreconnected A → IsPreconnected B →
      A.Nontrivial → B.Nontrivial → ¬(A ∩ B ∩ T).Nonempty →
      ∃ p : X, p ∈ A ∧ p ∈ B ∧ IsTotallyDisconnected (A \ {p}) ∧
        IsTotallyDisconnected (B \ {p})) :
    InfiniteDiscrete := by
  classical
  by_cases h : ∃ C : Set X, C ⊆ W ∧ IsPreconnected C ∧ C.Nontrivial ∧ HasDispersionPoint C
  · obtain ⟨C, hCW, hCc, hCn, hCd⟩ := h
    obtain ⟨p, _, hp⟩ := (hasDispersionPoint_iff_exists hCc).mp hCd
    obtain ⟨A, hA, hpair⟩ := exists_arms hCc hCn hp
    let Z := W \ {p}
    let D (i : ℕ) : Set X := (A i ∩ T) \ {p}
    have hD (i : ℕ) : D i ⊆ T := fun _ hx ↦ hx.1.2
    have hsub (i : ℕ) : D i ⊆ A i \ {p} := fun _ hx ↦ ⟨hx.1.1, hx.2⟩
    have hdis : Pairwise fun i j ↦ Disjoint (D i) (D j) :=
      fun i j hij ↦ (hpair hij).mono (hsub i) (hsub j)
    have ht (i : ℕ) : IsTotallyDisconnected (Z \ D i) := by
      intro B hB hBc
      apply Set.not_nontrivial_iff.mp
      intro hBn
      obtain ⟨hAi, hAic, hAin⟩ := hA i
      have hnot : ¬(A i ∩ B ∩ T).Nonempty := by
        rintro ⟨x, ⟨hxA, hxB⟩, hxT⟩
        exact (hB hxB).2 ⟨⟨hxA, hxT⟩, (hB hxB).1.2⟩
      obtain ⟨q, hqA, hqB, hq, _⟩ :=
        hm _ _ (hAi.trans hCW) (hB.trans (sdiff_subset.trans sdiff_subset)) hAic hBc hAin hBn hnot
      have hqp := dispersionPoint_unique_in hAic hAin hqA
        (dispersionPoint_mem_of_nontrivial hp hAi hAic hAin) hq
        (totallyDisconnected_mono hp (sdiff_subset_sdiff_left hAi))
      exact (hB hqB).1.2 (hqp ▸ mem_singleton p)
    exact infinite_of_dispersions (hg.diff_finite (finite_singleton p))
      D (fun i ↦ hc.mono (hD i)) hdis ht
  · have meet {A B : Set X} (ha : A ⊆ W) (hb : B ⊆ W)
        (hac : IsPreconnected A) (hbc : IsPreconnected B) (han : A.Nontrivial)
        (hbn : B.Nontrivial) : (A ∩ B ∩ T).Nonempty := by
      by_contra hnot
      obtain ⟨p, hpA, _, hp, _⟩ := hm _ _ ha hb hac hbc han hbn hnot
      exact h ⟨A, ha, hac, han, (hasDispersionPoint_iff_exists hac).mpr ⟨p, hpA, hp⟩⟩
    have marked {A B : Set X} (ha : A ⊆ W) (hb : B ⊆ W)
        (hac : IsPreconnected A) (hbc : IsPreconnected B) (han : A.Nontrivial)
        (hbn : B.Nontrivial) : (A ∩ B ∩ T).Nontrivial := by
      obtain ⟨x, hx⟩ := meet ha hb hac hbc han hbn
      obtain ⟨hA, hAn⟩ :=
        connected_diff_singleton hac han (fun hd ↦ h ⟨A, ha, hac, han, hd⟩) x
      obtain ⟨y, ⟨⟨hyA, hyx⟩, hyB⟩, hyT⟩ := meet (sdiff_subset.trans ha) hb hA hbc hAn hbn
      exact ⟨x, hx, y, ⟨⟨hyA, hyB⟩, hyT⟩, fun he ↦ hyx (he ▸ mem_singleton x)⟩
    obtain ⟨_, hWc, hWn, _⟩ := hg.profile
    have : Nontrivial W := hWn.coe_sort
    have : BiconnectedSpace W := biconnectedSpace_of_isPreconnected hWc.isPreconnected
    apply infinite_of_shared (hc.preimage (Subtype.val_injective : Function.Injective
      (Subtype.val : W → X)))
    intro A B hA hAn hB hBn
    have hAW : (Subtype.val : W → X) '' A ⊆ W :=
      image_subset_iff.mpr fun x _ ↦ x.property
    have hBW : (Subtype.val : W → X) '' B ⊆ W :=
      image_subset_iff.mpr fun x _ ↦ x.property
    have hM := marked hAW hBW
      (hA.image _ continuous_subtypeVal.continuousOn)
      (hB.image _ continuous_subtypeVal.continuousOn)
      (hAn.image Subtype.val_injective) (hBn.image Subtype.val_injective)
    rw [← image_inter Subtype.val_injective, ← image_inter_preimage] at hM
    obtain ⟨_, ⟨x, hx, rfl⟩, _, ⟨y, hy, rfl⟩, hxy⟩ := hM
    exact ⟨x, hx, y, hy, fun he ↦ hxy (congrArg Subtype.val he)⟩

end TopologyByExample.Conj5Bridge
