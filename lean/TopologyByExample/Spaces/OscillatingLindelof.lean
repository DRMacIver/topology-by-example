/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.Spaces.OscillatingPairs

/-!
# Hereditary Lindelöfness of the pairs of rows

This adapts the Δ-system argument for Moore's L-space in
`TopologyByExample.Spaces.MooreLSpace.Space`, by Lucas Wiman. The orbit only
needs to visit a patch for each required colour. Each ordinal labels two
rows, so any uncountable set of rows still has unbounded indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OscillatingPairs

/-- A uniform bound on the time needed to see a finite pattern of colours. -/
private theorem hit_pattern {k : ℕ} (a : Fin k → Ω) (ha : Function.Injective a)
    (s : Fin k → ℕ) :
    ∃ N : ℕ, ∀ u : Fin k → UnitAddCircle, ∃ m ≤ N,
      ∀ j, colour (u j + m • rotation (a j)) = s j := by
  choose V ho hn hv using fun j ↦ patch (s j)
  choose v h using hn
  obtain ⟨N, hN⟩ := uniformKronecker k _ (independent.comp _ ha) (Set.pi univ V)
    (isOpen_set_pi (toFinite _) (fun j _ ↦ ho j)) ⟨v, fun j _ ↦ h j⟩
  refine ⟨N, fun u ↦ ?_⟩
  obtain ⟨m, hm, hm'⟩ := hN u
  exact ⟨m, hm, fun j ↦ hv j _ (hm' j trivial)⟩

/-- Only countably many disjoint petals can meet a bounded initial segment. -/
private theorem small_petals {T : Set Ω} {G : Ω → Finset Ω} {R : Finset Ω}
    (hr : ∀ i ∈ T, ∀ j ∈ T, i ≠ j → G i ∩ G j = R) (γ : Ω) :
    (T ∩ {i | ∃ y ∈ G i \ R, y ≤ γ}).Countable := by
  have hone (y : Ω) : {i | i ∈ T ∧ y ∈ G i \ R}.Subsingleton := by
    intro i hi j hj
    by_contra hne
    have hmem := Finset.mem_inter.mpr
      ⟨(Finset.mem_sdiff.mp hi.2).1, (Finset.mem_sdiff.mp hj.2).1⟩
    rw [hr i hi.1 j hj.1 hne] at hmem
    exact (Finset.mem_sdiff.mp hi.2).2 hmem
  refine ((OmegaOne.countable_Iic γ).biUnion (fun y _ ↦ (hone y).countable)).mono ?_
  rintro i ⟨hi, y, hy, hyγ⟩
  exact mem_biUnion (x := y) hyγ ⟨hi, hy⟩

/-- Add one coordinate to each support so that hitting its petal forces
the point hitting the neighbourhood to be later in the sequence. -/
private theorem enlarged_supports (F : Ω → Finset Ω) (β : Ω → Ω) :
    ∃ G : Ω → Finset Ω, (∀ i, F i ⊆ G i) ∧
      ∃ T : Set Ω, ¬BddAbove T ∧ ∃ R : Finset Ω,
        (∀ i ∈ T, ∀ j ∈ T, i ≠ j → G i ∩ G j = R) ∧
        ∀ i ∈ T, ∃ b ∈ G i \ R, ∀ j ≤ i, β j ≤ b := by
  have hbound (i : Ω) : ∃ a, i ≤ a ∧ ∀ j ≤ i, β j ≤ a := by
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable ((OmegaOne.countable_Iic i).image β)
    exact ⟨max i a, le_max_left _ _, fun j hj ↦
      le_trans (ha (mem_image_of_mem β hj)) (le_max_right _ _)⟩
  choose bound hbi hbj using hbound
  let G (i : Ω) := insert (bound i) (F i)
  have hg : ¬(G '' univ).Countable := by
    intro hg
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
      (hg.biUnion (fun A _ ↦ A.finite_toSet.countable))
    obtain ⟨i, hi⟩ := exists_gt b
    exact hi.not_ge ((hbi i).trans (hb (mem_biUnion
      (show G i ∈ G '' univ from mem_image_of_mem G trivial)
      (Finset.mem_insert_self _ _))))
  obtain ⟨S, -, hS, hgi⟩ := exists_injOn_not_bddAbove G hg
  obtain ⟨T, -, hT, R, hr⟩ := exists_indexed_deltaSystem hS G hgi
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable R.finite_toSet.countable
  refine ⟨G, fun i ↦ Finset.subset_insert _ _, T \ Iic δ,
    not_bddAbove_diff hT (OmegaOne.countable_Iic δ), R, fun i hi j hj ↦ hr i hi.1 j hj.1,
    fun i hi ↦ ⟨bound i, ?_, hbj i⟩⟩
  exact Finset.mem_sdiff.mpr
    ⟨Finset.mem_insert_self _ _, fun h ↦ hi.2 ((hbi i).trans (hδ h))⟩

/-- One later row realizes a finite pattern at an earlier index. At each stage
the prescribed values above the stage index can be arbitrary. -/
theorem hit_row (x : Ω → Space) (p : Ω → Ω × Bool)
    (he : ∀ i, point (p i) = x i) (hsmall : ∀ a : Ω, {i | (p i).1 ≤ a}.Countable)
    (F : Ω → Finset Ω) (w : Ω → Ω → ℕ)
    (hw : ∀ i α, α ≤ i → w i α = (x i).val α) :
    ∃ i t, i < t ∧ ∀ α ∈ F i, (x t).val α = w i α := by
  classical
  let β (i : Ω) := (p i).1
  obtain ⟨G, hG, T, hT, R, hr, hbound⟩ := enlarged_supports F β
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable R.finite_toSet.countable
  let T' := T \ Iic δ
  have hT' : ¬BddAbove T' := not_bddAbove_diff hT (OmegaOne.countable_Iic δ)
  -- Fix the number of remaining coordinates and their common root values.
  obtain ⟨k, hk⟩ := exists_not_bddAbove_fiber hT' (fun i ↦ (G i \ R).card)
  obtain ⟨r, hA⟩ := exists_not_bddAbove_fiber hk (fun i (u : R) ↦ (x i).val u)
  let A := (T' ∩ (fun i ↦ (G i \ R).card) ⁻¹' {k}) ∩
    (fun i (u : R) ↦ (x i).val u) ⁻¹' {r}
  let a (i : Ω) (j : Fin k) :=
    if h : (G i \ R).card = k then (G i \ R).orderEmbOfFin h j else ⊥
  have ha (i) (hi : i ∈ A) :
      Function.Injective (a i) ∧ range (a i) = (↑(G i \ R) : Set Ω) := by
    have h : (G i \ R).card = k := hi.1.2
    have heq : a i = (G i \ R).orderEmbOfFin h := funext fun _ ↦ dite_eq_left h
    rw [heq]
    exact ⟨(G i \ R).orderEmbOfFin h |>.injective, Finset.range_orderEmbOfFin _ h⟩
  -- The time needed to hit a pattern can also be made constant.
  choose! N hN using fun i hi ↦ hit_pattern (a i) (ha i hi).1 (w i ∘ a i)
  obtain ⟨n, hB⟩ := exists_not_bddAbove_fiber hA N
  let B := A ∩ N ⁻¹' {n}
  have hu (γ : Ω) : ∃ t ∈ a '' B, ∀ j, γ < t j := by
    obtain ⟨i, hi, hi'⟩ := nonempty_of_not_bddAbove (not_bddAbove_diff hB (small_petals hr γ))
    refine ⟨a i, mem_image_of_mem a hi, fun j ↦ lt_of_not_ge fun hj ↦
      hi' ⟨hi.1.1.1.1, a i j, ?_, hj⟩⟩
    exact (Set.ext_iff.mp (ha i hi.1).2 _).mp (mem_range_self j)
  have hv (γ : Ω) : ∃ b ∈ β '' B, γ < b := by
    obtain ⟨i, hi, hi'⟩ := nonempty_of_not_bddAbove (not_bddAbove_diff hB (hsmall γ))
    exact ⟨β i, mem_image_of_mem β hi, lt_of_not_ge hi'⟩
  obtain ⟨_, ⟨i, hi, rfl⟩, b, hb, hab, hcb⟩ := oscillation k _ _ hu hv n
  obtain ⟨d, hd, hbig⟩ := hbound i hi.1.1.1.1
  obtain ⟨j, hj⟩ := (Set.ext_iff.mp (ha i hi.1).2 d).mpr hd
  obtain ⟨l, hl, hlv⟩ := hN i hi.1 (fun j ↦ count (a i j) (b 0) • rotation (a i j))
  have hn : N i = n := hi.2
  rw [hn] at hl
  let m : Fin (n+1) := ⟨l, Nat.lt_succ_of_le hl⟩
  obtain ⟨t, ht, htb⟩ := hb m
  have hit : i < t := by
    apply lt_of_not_ge
    intro h
    have hlt := hab j m
    rw [hj, ← htb] at hlt
    exact hlt.not_ge (hbig t h)
  refine ⟨i, t, hit, fun α hα ↦ ?_⟩
  by_cases hαr : α ∈ R
  · rw [hw i α ((hδ hαr).trans (lt_of_not_ge hi.1.1.1.2).le)]
    exact (congrFun ht.1.2 ⟨α, hαr⟩).trans (congrFun hi.1.2 ⟨α, hαr⟩).symm
  have hm : α ∈ G i \ R := Finset.mem_sdiff.mpr ⟨hG i hα, hαr⟩
  obtain ⟨u, rfl⟩ := (Set.ext_iff.mp (ha i hi.1).2 α).mpr hm
  have hlt : a i u < (p t).1 := by change _ < β t; rw [htb]; exact hab u m
  rw [← he t, point_val, row_before hlt]
  change colour (count _ (β t) • _) = _
  rw [htb, hcb u m, add_smul]
  exact hlv u

/-- In every uncountable right-separated sequence some later point hits
the assigned neighbourhood of an earlier point, a contradiction. -/
theorem hereditarilyLindelof : HereditarilyLindelofSpace Space := by
  by_contra hbad
  obtain ⟨x, U, hou, hxu, hsep⟩ := exists_rightSeparated_of_not_hereditarilyLindelofSpace' hbad
  choose p he using fun i ↦ surjective_point (x i)
  have hpi : Function.Injective p := fun i j hij ↦
    injective_of_rightSeparated hxu hsep ((he i).symm.trans ((congrArg point hij).trans (he j)))
  have hsmall (a : Ω) : {i | (p i).1 ≤ a}.Countable := by
    have hh : (p ⁻¹' (Iic a ×ˢ (univ : Set Bool))).Countable :=
      ((OmegaOne.countable_Iic a).prod countable_univ).preimage hpi
    refine Set.Countable.mono ?_ hh
    intro i hi
    exact And.intro hi trivial
  choose F hF using fun i ↦ cylinder (hou i) (hxu i)
  obtain ⟨i, t, hit, hm⟩ := hit_row x p he hsmall F (fun i ↦ (x i).val) fun _ _ _ ↦ rfl
  exact hsep i t hit (hF i _ hm)

end TopologyByExample.OscillatingPairs
