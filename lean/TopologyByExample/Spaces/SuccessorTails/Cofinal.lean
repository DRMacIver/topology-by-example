/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SuccessorTails.Properties
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.LocalCountability
import all TopologyByExample.Spaces.SuccessorTails.Properties

/-!
# Cofinal sets in the successor-tail topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OmegaOneEventualSuccessors

noncomputable section

/-- A countable intersection of dense opens contains a whole successor tail. -/
theorem baire : BaireSpace Space := by
  refine ⟨fun D ho hd ↦ dense_iff_inter_open.mpr fun W hw hn ↦ ?_⟩
  choose γ hγ using fun n ↦ contains_tail (hw.inter (ho n))
    (dense_iff_inter_open.mp (hd n) W hw hn)
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range γ)
  obtain ⟨x, hx⟩ := tail_nonempty β
  have h (n : ℕ) := hγ n (show x ∈ tail (γ n) from
    ⟨(hβ (mem_range_self n)).trans_lt hx.1, hx.2⟩)
  exact ⟨x, (h 0).1, mem_iInter.mpr fun n ↦ (h n).2⟩

/-- There are arbitrarily large countable limit ordinals. -/
theorem laterLimit (α : OmegaOne) : ∃ μ, α < μ ∧ ¬IsSuccPt μ := by
  have h : ¬BddAbove (Ioi α) := not_bddAbove_iff.mpr fun β ↦
    ⟨Order.succ (max α β), mem_Ioi.mpr ((le_max_left α β).trans_lt (Order.lt_succ _)),
      (le_max_right α β).trans_lt (Order.lt_succ _)⟩
  obtain ⟨μ, hμ, ht⟩ := OmegaOne.exists_isSuccLimit_of_not_bddAbove h h
  obtain ⟨b, hb, _, hb'⟩ := (ht ⊥ hμ.bot_lt).1
  exact ⟨μ, lt_trans hb hb', fun ⟨a, ha⟩ ↦ hμ.succ_ne a ha⟩

/-- The least nonsuccessor above each bound has an isolating interval
among the nonsuccessors. -/
theorem not_spread : ¬CountableSpread Space := by
  intro h
  let T (a : OmegaOne) := {b : OmegaOne | a < b ∧ ¬IsSuccPt b}
  let f (a : OmegaOne) := wellFounded_lt.min (T a) (laterLimit a)
  have hf (a : OmegaOne) : f a ∈ T a := wellFounded_lt.min_mem _ _
  let D := range (fun a ↦ ofO (f a))
  have hd : IsDiscrete D := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨a, rfl⟩
    let V := toO ⁻¹' ((Ioi a ∩ Iic (f a)) ∪ {b : OmegaOne | IsSuccPt b})
    have hv : IsOpen V :=
      ⟨(isOpen_Ioi.inter (OmegaOne.isOpen_Iic _)).union isOpenSucc,
        fun _ ↦ ⟨⊥, fun _ _ hs ↦ Or.inr hs⟩⟩
    refine ⟨V, hv, Subset.antisymm ?_ (singleton_subset_iff.mpr
      ⟨Or.inl ⟨(hf a).1, mem_Iic.mpr (le_refl (f a))⟩, mem_range_self a⟩)⟩
    rintro _ ⟨hh, b, rfl⟩
    rcases hh with ⟨hab, hba⟩ | hb
    · have hm : f a ≤ f b := WellFoundedLT.min_le (show f b ∈ T a from
        ⟨hab, (hf b).2⟩)
      exact congrArg ofO (le_antisymm hba hm)
    · exact ((hf b).2 hb).elim
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable ((h.out D hd).image toO)
  exact (hf a).1.not_ge (ha (mem_image_of_mem toO (mem_range_self a)))

/-- A set meeting every successor tail is a nondegenerate connected subset. -/
private theorem connected_cofinal (S : Set Space)
    (h : ∀ a, ∃ x ∈ S, x ∈ tail a) : IsPreconnected S ∧ ¬S.Subsingleton := by
  have hd : Dense S := dense_iff_inter_open.mpr fun W hw hn ↦ by
    obtain ⟨a, ha⟩ := contains_tail hw hn
    obtain ⟨x, hx, hx'⟩ := h a
    exact ⟨x, ha hx', hx⟩
  refine ⟨IsPreirreducible.isPreconnected (isPreirreducible_iff_closure.mp ?_), fun hs ↦ ?_⟩
  · rw [hd.closure_eq]
    exact hyperconnected.isPreirreducible_univ
  · obtain ⟨x, hx, _⟩ := h ⊥
    obtain ⟨y, hy, ht⟩ := h (toO x)
    exact ht.1.ne (congrArg toO (hs hx hy))

/-- Successors of successors and successors of nonsuccessors are disjoint
cofinal sets of successor points. -/
theorem not_biconnected : ¬BiconnectedSpace Space := by
  intro h
  let S := {x : Space | ∃ a, IsSuccPt a ∧ Order.succ a = toO x}
  obtain ⟨hs, hns⟩ := connected_cofinal S (fun a ↦
    ⟨ofO (Order.succ (Order.succ a)), ⟨_, ⟨a, rfl⟩, rfl⟩,
      (Order.lt_succ a).trans (Order.lt_succ _), _, rfl⟩)
  have ht (a : OmegaOne) : ∃ x ∈ Sᶜ, x ∈ tail a := by
    obtain ⟨μ, hμ, hn⟩ := laterLimit a
    refine ⟨ofO (Order.succ μ), ?_, hμ.trans (Order.lt_succ _), _, rfl⟩
    rintro ⟨b, hb, he⟩
    exact hn (Order.succ_injective he ▸ hb)
  obtain ⟨hc, hnc⟩ := connected_cofinal _ ht
  exact (BiconnectedSpace.subsingleton_or_subsingleton hs hc disjoint_compl_right).elim hns hnc

/-- Each nonempty open set misses only countably many successors. -/
theorem lindelof_successors : IsLindelof {x : Space | IsSuccPt (toO x)} := by
  let S := {x : Space | IsSuccPt (toO x)}
  refine isLindelof_iff_countable_subcover.mpr ?_
  intro ι U hu hs
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hs (show ofO (Order.succ ⊥) ∈ S from ⟨⊥, rfl⟩))
  obtain ⟨γ, hγ⟩ := contains_tail (hu i) ⟨_, hi⟩
  have hc : (S \ U i).Countable := by
    refine ((OmegaOne.countable_Iic γ).image ofO).mono fun x hx ↦ ?_
    exact ⟨toO x, mem_Iic.mpr (not_lt.mp fun h ↦ hx.2 (hγ ⟨h, hx.1⟩)), rfl⟩
  obtain ⟨t, ht, he⟩ := hc.isLindelof.elim_countable_subcover U hu (sdiff_subset.trans hs)
  refine ⟨insert i t, ht.insert _, fun x hx ↦ ?_⟩
  by_cases h : x ∈ U i
  · exact mem_biUnion (mem_insert _ _) h
  · obtain ⟨j, hj, hh⟩ := mem_iUnion₂.mp (he ⟨hx, h⟩)
    exact mem_biUnion (mem_insert_of_mem i hj) hh

theorem locally_lindelof : LocallyLindelofSpace Space := by
  refine ⟨fun x ↦ ?_⟩
  let A := toO ⁻¹' Iic (toO x)
  let S := {y : Space | IsSuccPt (toO y)}
  have hc : A.Countable := by
    refine ((OmegaOne.countable_Iic (toO x)).image ofO).mono ?_
    intro y hy
    exact ⟨toO y, hy, rfl⟩
  have ho : IsOpen (A ∪ S) :=
    ⟨(OmegaOne.isOpen_Iic _).union isOpenSucc, fun _ ↦ ⟨⊥, fun _ _ h ↦ Or.inr h⟩⟩
  exact ⟨_, ho.mem_nhds (Or.inl (mem_Iic.mpr (le_refl (toO x)))),
    hc.isLindelof.union lindelof_successors⟩

open Cardinal

theorem continuum_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) : #Space = 𝔠 := size.trans h.symm

/-- Under CH the space is not smaller than the continuum. -/
theorem not_less_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) : ¬ #Space < 𝔠 :=
  (continuum_of_ch h).not_lt

/-- Without CH the space is smaller than the continuum. -/
theorem less_of_not_ch (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) : #Space < 𝔠 :=
  size.trans_lt (lt_of_le_of_ne aleph_one_le_continuum h.symm)

/-- Without CH the space does not have size continuum. -/
theorem not_continuum (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) : #Space ≠ 𝔠 :=
  (less_of_not_ch h).ne

end

end TopologyByExample.OmegaOneEventualSuccessors
