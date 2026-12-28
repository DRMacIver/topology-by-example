/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RemainderLevels
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.StarClosedSets
import TopologyByExample.Spaces.LevelRefinementRemainder

/-!
# Covering properties of the dense-level refinement

The first level has cardinality larger than the density of the space.
Point-countable families of open sets cannot separate all its points.
Disjoint open subsets of the compact space give a further obstruction to
countable star selections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ mk

namespace TopologyByExample.RemainderLevels

open StoneCechRemainder Space

/-- Choosing one point of each level in each nonempty old basic set suffices. -/
theorem density_le : Cardinals.density Space ≤ 𝔠 := by
  classical
  have pick (i : Set ℕ × ℕ) :
      ∃ x : Space, (basicSet i.1).Nonempty → x.val ∈ basicSet i.1 ∧ level x.val = i.2 := by
    by_cases h : (basicSet i.1).Nonempty
    · obtain ⟨y, hy, hd⟩ := (dense_level i.2).inter_open_nonempty _
        (isClopen_basicSet _).isOpen h
      exact ⟨mk y, fun _ ↦ ⟨hy, hd⟩⟩
    exact ⟨Classical.arbitrary _, fun hn ↦ False.elim (h hn)⟩
  choose f hf using pick
  refine (Cardinals.density_le_iff aleph0_le_continuum).mpr
    ⟨range f, dense_iff_inter_open.mpr ?_, mk_range_le.trans ?_⟩
  · rintro W ho ⟨x, hx⟩
    obtain ⟨U, hu, hm, hs⟩ := trace ho hx
    obtain ⟨_, ⟨A, rfl⟩, ha, hsub⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp (hu.mem_nhds hm)
    let i := (A, level x.val + 1)
    obtain ⟨hfi, he⟩ := hf i ⟨x.val, ha⟩
    refine ⟨f i, hs ⟨hsub hfi, ?_⟩, mem_range_self _⟩
    change level x.val < level (f i).val
    rw [he]
    exact Nat.lt_succ_self _
  simp only [mk_prod, mk_set, mk_nat, lift_id]
  exact mul_le_of_le aleph0_le_continuum le_rfl aleph0_le_continuum

private theorem too_many (U : layer 0 → Set Space) (ho : ∀ x, IsOpen (U x))
    (hm : ∀ x, x.val ∈ U x) (hc : ∀ y, {x | y ∈ U x}.Countable) : False := by
  obtain ⟨D, hd, hs⟩ := Cardinals.exists_dense_mk_le_density Space
  let V (d : D) := {x | d.val ∈ U x}
  have hsize := (mk_iUnion_le V).trans (mul_le_of_le aleph0_le_continuum
    (hs.trans density_le) (ciSup_le' fun d ↦ (hc d.val).le_aleph0.trans aleph0_le_continuum))
  have he : (⋃ d, V d) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy, hy'⟩ := hd.inter_open_nonempty _ (ho x) ⟨_, hm x⟩
    exact mem_iUnion.mpr ⟨⟨y, hy'⟩, hy⟩
  rw [he, mk_univ] at hsize
  exact large_first.not_ge hsize

/-- The first level cannot have a disjoint open expansion. -/
theorem not_collectionwiseHausdorff : ¬ CollectionwiseHausdorffSpace Space := by
  intro h
  obtain ⟨U, ho, hm, hp⟩ := h.expand _ closed_first (discrete_layer 0)
  refine too_many U ho hm fun y ↦ Set.Subsingleton.countable ?_
  exact fun _ hx _ hx' ↦ by_contra fun hne ↦ disjoint_left.mp (hp hne) hx hx'

/-- No point-countable refinement is possible for a cover isolating the first level. -/
theorem not_metaLindelof : ¬ MetaLindelofSpace Space := by
  intro h
  let U (x : Space) := insert x (tail (level x.val))
  obtain ⟨V, hv, hc⟩ := h.refineCover (range U) (forall_mem_range.mpr open_insert)
    (by rw [sUnion_range]; exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, .inl rfl⟩)
  choose W hw hm using fun d : layer 0 ↦ Refinements.member (hv 0).cover d.val
  have huniq (x : Space) (d : layer 0) (hd : d.val ∈ U x) : d.val = x := by
    rcases hd with he | he
    · exact he
    exact False.elim ((Nat.not_lt_zero _) ((show level d.val.val = 0 from d.property) ▸
      (show level x.val < level d.val.val from he)))
  have hi : Function.Injective W := by
    intro d e hde
    obtain ⟨_, ⟨x, rfl⟩, hs⟩ := (hv 0).refines _ (hw d)
    exact Subtype.ext ((huniq _ d (hs (hm d))).trans (huniq _ e (hs (hde.symm ▸ hm e))).symm)
  refine too_many W (fun d ↦ (hv 0).isOpen _ (hw d)) hm fun y ↦ ?_
  have hc' : {v ∈ V 0 | y ∈ v}.Countable := hc y
  apply (hc'.preimage hi).mono
  intro d hd
  exact And.intro (hw d) hd

/-- An uncountable disjoint family of old basic sets meets the first level. -/
theorem not_stronglyStarLindelof : ¬ StarCover.StronglyStarLindelof Space := by
  intro h
  let U (i : ℕ → Bool) := basicSet (range (StoneCechNaturals.branchCode i))
  have ho (i) : IsOpen (U i) := (isClopen_basicSet _).isOpen
  choose f hf hd using fun i ↦ (dense_level 0).inter_open_nonempty _ (ho i)
    ⟨branchPoint i, StoneCechNaturals.range_branchCode_mem i⟩
  have hi : Function.Injective (mk ∘ f) := by
    intro i j hij
    have hij' : f i = f j := congrArg val hij
    exact by_contra fun hne ↦ disjoint_left.mp (pairwise_disjoint_branch_basic hne)
      (hf i) (hij'.symm ▸ hf j)
  obtain ⟨A, ha, hit⟩ := StarCover.PointStar.hit_discrete (b := .countable) h
    closed_first (discrete_layer 0) hi hd (fun i ↦ val ⁻¹' U i)
    (fun i ↦ (ho i).preimage continuous_val) hf
  choose g hg hU using hit
  have hgi : Function.Injective g := by
    intro i j hij
    have hgj : (g i).val ∈ U j := by
      rw [hij]
      exact hU j
    exact by_contra fun hne ↦ disjoint_left.mp (pairwise_disjoint_branch_basic hne) (hU i) hgj
  have hcard := (mk_le_of_injective (f := fun i ↦ (⟨g i, hg i⟩ : A))
    (fun _ _ he ↦ hgi (congrArg Subtype.val he))).trans (show A.Countable from ha).le_aleph0
  exact aleph0_lt_continuum.not_ge (by simpa using hcard)

private theorem avoids_countable {U S : Set Y} (hu : IsOpen U) (hn : U.Nonempty)
    (hs : S.Countable) :
    ∃ V, IsClopen V ∧ V.Nonempty ∧ V ⊆ U ∩ Sᶜ := by
  have he : (U ∩ Sᶜ).Nonempty := by
    by_contra h
    exact LevelRefinement.Beta.uncountable_open hu hn
      (hs.mono fun x hx ↦ by_contra fun hx' ↦ h ⟨x, hx, hx'⟩)
  obtain ⟨x, hx⟩ := StoneCechRemainder.almostP _ (hu.isGδ.inter hs.isGδ_compl) he
  obtain ⟨_, ⟨A, rfl⟩, ha, hsub⟩ :=
    isTopologicalBasis_basic.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hx)
  exact ⟨_, isClopen_basicSet A, ⟨x, ha⟩, hsub⟩

/-- A Lindelöf neighbourhood at a point of the first level would contain
an uncountable closed discrete subset of the next level. -/
theorem not_locallyLindelof : ¬ LocallyLindelofSpace Space := by
  intro h
  obtain ⟨x, hx⟩ := (dense_level 0).nonempty
  obtain ⟨W, hw, hl⟩ := h.out (mk x)
  obtain ⟨U, hu, hm, hs⟩ := trace isOpen_interior (mem_interior_iff_mem_nhds.mpr hw)
  have hc := (hl.inter_right closed_first).countable_of_isDiscrete
    ((discrete_layer 0).mono inter_subset_right)
  obtain ⟨V, hv, hn, hsub⟩ := avoids_countable hu ⟨x, hm⟩ (hc.image val)
  let F := val ⁻¹' V ∩ (tail 1)ᶜ
  have hf : IsClosed F := (hv.isClosed.preimage continuous_val).inter
    (open_tail 1).isClosed_compl
  have hWF : W ∩ F ⊆ layer 1 := by
    rintro y ⟨hy, hyV, hyt⟩
    have hne : level y.val ≠ 0 := fun he ↦ (hsub hyV).2 ⟨y, ⟨hy, he⟩, rfl⟩
    change ¬ 1 < level y.val at hyt
    change level y.val = 1
    omega
  have hcnt := (hl.inter_right hf).countable_of_isDiscrete ((discrete_layer 1).mono hWF)
  obtain ⟨B, hb, hBn, hB⟩ := avoids_countable hv.isOpen hn (hcnt.image val)
  obtain ⟨y, hy, hd⟩ := (dense_level 1).inter_open_nonempty _ hb.isOpen hBn
  have ht : mk y ∈ tail (level (mk x).val) := by
    change level x < level y
    rw [show level x = 0 from hx, show level y = 1 from hd]
    exact Nat.zero_lt_one
  have hyW : mk y ∈ W := interior_subset (hs ⟨(hsub (hB hy).1).1, ht⟩)
  refine (hB hy).2 ⟨mk y, ⟨hyW, (hB hy).1, ?_⟩, rfl⟩
  change ¬ 1 < level y
  rw [show level y = 1 from hd]
  exact Nat.lt_irrefl _

end TopologyByExample.RemainderLevels
