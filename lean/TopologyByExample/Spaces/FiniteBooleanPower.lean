/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnRefinement
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Spaces.LeafBundle010
public import TopologyByExample.Spaces.LeafBundle012
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces

/-!
# Finite subsets in the Cantor cube

Two separated families of singleton supports in an uncountable cube have no disjoint
neighbourhoods. The points of support size two already obstruct separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal
open TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

namespace TopologyByExample.FiniteBooleanPower

variable {ι : Type}

instance : Nonempty (SigmaProduct ι) := ⟨⟨fun _ ↦ false, by
  change {i : ι | false = true}.Finite
  simp⟩⟩

/-- The subspace has a basis of clopen cylinders. -/
theorem zeroDimensional : ZeroDimensionalSpace (SigmaProduct ι) :=
  zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

/-- The set of finite supports of an infinite cardinal has that same size. -/
theorem cardinal [Infinite ι] : #(SigmaProduct ι) = #ι := by
  have hi : Function.Injective (supp (ι := ι)) := by
    intro x y he
    apply Subtype.ext
    funext i
    have hm : x.val i = true ↔ y.val i = true := by rw [← mem_supp, ← mem_supp, he]
    exact Bool.eq_iff_iff.mpr hm
  exact le_antisymm ((mk_le_of_injective hi).trans_eq (mk_finset_of_infinite _)) cardinal_le

/-- The finite subsets of the real line have cardinality continuum. -/
theorem cardinal_real : #(SigmaProduct ℝ) = 𝔠 := cardinal.trans mk_real

/-- The finite subsets of the double power set outnumber the subsets of the real line. -/
theorem cardinal_large : ¬ #(SigmaProduct (Set (Set ℝ))) ≤ 2 ^ 𝔠 := by
  rw [cardinal, mk_set, mk_set, mk_real]
  exact not_le_of_gt (cantor _)

private theorem cylinder {x : SigmaProduct ι} {U : Set (SigmaProduct ι)} (h : U ∈ 𝓝 x) :
    ∃ F : Finset ι, ∀ y : SigmaProduct ι, (∀ i ∈ F, y.val i = x.val i) → y ∈ U := by
  obtain ⟨V, hVU, ho, hx⟩ := mem_nhds_iff.mp h
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, _, ht, hW⟩ := isOpen_pi_iff.mp hw x.val hx
  exact ⟨F, fun y hy ↦ hVU (hW fun i hi ↦ (hy i hi).symm ▸ (ht i hi).2)⟩

private theorem outside [Uncountable ι] {A : Set ι} (h : A.Countable) : ∃ i, i ∉ A := by
  by_contra! hf
  exact not_countable (α := ι) (countable_univ_iff.mp (h.mono fun i _ ↦ hf i))

private theorem isOpen_eq (i : ι) (b : Bool) :
    IsOpen {x : SigmaProduct ι | x.val i = b} := by
  have hc : Continuous (fun x : SigmaProduct ι ↦ x.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  exact (isOpen_discrete ({b} : Set Bool)).preimage hc

/-- Countably many points together use only countably many coordinates. -/
theorem not_separable [Uncountable ι] : ¬SeparableSpace (SigmaProduct ι) := by
  classical
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (SigmaProduct ι)
  obtain ⟨i, hi⟩ := outside (hc.biUnion fun x _ ↦ x.property.countable)
  have ho : IsOpen {x : SigmaProduct ι | x.val i = true} :=
    isOpen_eq i true
  obtain ⟨x, hx, hxD⟩ := hd.inter_open_nonempty _ ho ⟨single i, by simp [single_apply]⟩
  exact hi (mem_biUnion hxD hx)

/-- A countable base at zero would restrict only countably many coordinates. -/
theorem not_firstCountable [Uncountable ι] : ¬FirstCountableTopology (SigmaProduct ι) := by
  classical
  intro h
  let z : SigmaProduct ι := ⟨fun _ ↦ false, by change {i : ι | false = true}.Finite; simp⟩
  obtain ⟨U, hb, -⟩ := (𝓝 z).exists_antitone_basis
  choose F hF using fun n ↦ cylinder (hb.mem_of_mem (show True from trivial) : U n ∈ 𝓝 z)
  obtain ⟨i, hi⟩ := outside (countable_iUnion fun n ↦ (F n).finite_toSet.countable)
  have ho : IsOpen {x : SigmaProduct ι | x.val i = false} :=
    isOpen_eq i false
  obtain ⟨n, -, hn⟩ := hb.mem_iff.mp (ho.mem_nhds (show z.val i = false from rfl))
  have he : (single i).val i = false := hn (hF n (single i) fun j hj ↦ by
    have hji : j ≠ i := fun h ↦ hi (mem_iUnion.mpr ⟨n, h ▸ hj⟩)
    simp [single_apply, hji, z])
  simp [single_apply] at he

/-- Bounded support sizes give a countable cover by closed nowhere dense sets. -/
theorem not_secondCategory [Infinite ι] :
    ¬ ¬ IsMeagre (univ : Set (SigmaProduct ι)) := by
  classical
  let K (n : ℕ) := {x : SigmaProduct ι | (supp x).card ≤ n}
  have he : (univ : Set (SigmaProduct ι)) = ⋃ n, K n :=
    eq_univ_of_forall (fun x ↦ mem_iUnion.mpr ⟨(supp x).card,
      show (supp x).card ≤ (supp x).card from le_rfl⟩) |>.symm
  rw [not_not, he]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  have hc : IsClosed (K n) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    refine ⟨⋂ i ∈ supp x, {y : SigmaProduct ι | y.val i = true}, ?_,
      isOpen_biInter_finset (fun i _ ↦ isOpen_eq i true),
      mem_iInter₂.mpr fun _ hi ↦ mem_supp.mp hi⟩
    intro y hy hyK
    exact hx ((Finset.card_le_card (show supp x ⊆ supp y from fun i hi ↦
      mem_supp.mpr (mem_iInter₂.mp hy i hi))).trans hyK)
  rw [IsNowhereDense, hc.closure_eq]
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨F, hF⟩ := cylinder (mem_interior_iff_mem_nhds.mp hx)
  obtain ⟨J, hJ, hj⟩ := (Set.infinite_univ.sdiff F.finite_toSet).exists_subset_card_eq (n + 1)
  let y : SigmaProduct ι := ⟨fun i ↦ if i ∈ J then true else x.val i, by
    refine (J.finite_toSet.union x.property).subset fun i hi ↦ ?_
    by_cases h : i ∈ J
    · exact Or.inl h
    exact Or.inr (by simpa [h] using hi)⟩
  have hy := hF y fun i hi ↦ by
    have h : i ∉ J := fun h ↦ (hJ h).2 hi
    simp [y, h]
  have hs : J ⊆ supp y := fun i hi ↦ mem_supp.mpr (by simp [y, hi])
  exact Nat.not_succ_le_self n (hj.ge.trans ((Finset.card_le_card hs).trans hy))

private theorem separate [DecidableEq ι] {A B : Set ι} (h : Disjoint A B) :
    Disjoint (single '' A) (closure (single '' B)) := by
  refine Set.disjoint_left.mpr ?_
  rintro _ ⟨i, hi, rfl⟩ hc
  obtain ⟨_, hx, j, hj, rfl⟩ := mem_closure_iff.mp hc _ (isOpen_eq i true)
    (by simp [single_apply])
  have he : i = j := by simpa [single_apply] using hx
  exact Set.disjoint_left.mp h hi (he.symm ▸ hj)

/-- The singleton supports on a countably infinite set and on its complement are
separated but have no disjoint neighbourhoods. -/
theorem not_completelyNormal [Uncountable ι] : ¬CompletelyNormalSpace (SigmaProduct ι) := by
  classical
  intro h
  let A := range (Infinite.natEmbedding ι)
  have hc : A.Countable := countable_range _
  have hi : A.Infinite := infinite_range_of_injective (Infinite.natEmbedding ι).injective
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := separatedNhds_iff_disjoint.mpr
    (completely_normal (separate (disjoint_compl_left (a := A))).symm
      (separate (disjoint_compl_right (a := A))))
  choose F hF using fun i : A ↦ cylinder (hu.mem_nhds (ha (mem_image_of_mem _ i.property)))
  have : Countable A := hc.to_subtype
  obtain ⟨j, hj⟩ := outside (hc.union (countable_iUnion fun i ↦ (F i).finite_toSet.countable))
  obtain ⟨G, hG⟩ := cylinder (hv.mem_nhds (hb (mem_image_of_mem _ (show j ∈ Aᶜ from
    fun h ↦ hj (Or.inl h)))))
  obtain ⟨i, hiA, hiG⟩ := hi.exists_notMem_finset G
  let z : SigmaProduct ι := ⟨fun k ↦ decide (k = i ∨ k = j), by
    exact (finite_singleton i |>.insert j).subset fun k hk ↦ by
      simp at hk
      simpa [or_comm] using hk⟩
  refine Set.disjoint_left.mp hd (show z ∈ U from ?_) (show z ∈ V from ?_)
  · apply hF ⟨i, hiA⟩
    intro k hk
    have hkj : k ≠ j := fun he ↦ hj (Or.inr (mem_iUnion.mpr ⟨⟨i, hiA⟩, he ▸ hk⟩))
    simp [z, hkj, single_apply]
  · apply hG
    intro k hk
    have hki : k ≠ i := fun he ↦ hiG (he ▸ hk)
    simp [z, hki, single_apply]

/-- In particular the finite subsets of the double power set of the reals
fail complete normality. -/
theorem not_completelyNormal_large : ¬CompletelyNormalSpace (SigmaProduct (Set (Set ℝ))) := by
  have : Uncountable (Set ℝ) := (Set.singleton_injective (α := ℝ)).uncountable
  have : Uncountable (Set (Set ℝ)) := (Set.singleton_injective (α := Set ℝ)).uncountable
  exact not_completelyNormal

end TopologyByExample.FiniteBooleanPower
